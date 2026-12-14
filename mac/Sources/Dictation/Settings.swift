import AppKit
import Combine
import DictationText

/// The key that starts dictation. Each is a single modifier key, which can be
/// held to talk without typing anything.
enum HotkeyChoice: String, CaseIterable, Identifiable {
    case rightOption, rightCommand, fn

    var id: String { rawValue }

    var label: String {
        switch self {
        case .rightOption: return "Right Option (⌥)"
        case .rightCommand: return "Right Command (⌘)"
        case .fn: return "Globe / Fn"
        }
    }

    var shortLabel: String {
        switch self {
        case .rightOption: return "Right Option"
        case .rightCommand: return "Right Command"
        case .fn: return "Fn"
        }
    }

    /// Virtual key code of the key itself, as flagsChanged events report it.
    var keyCode: UInt16 {
        switch self {
        case .rightOption: return 61
        case .rightCommand: return 54
        case .fn: return 63
        }
    }

    var flag: NSEvent.ModifierFlags {
        switch self {
        case .rightOption: return .option
        case .rightCommand: return .command
        case .fn: return .function
        }
    }

    /// Bit in the raw modifier flags for this exact key, so holding the left-hand
    /// twin (say Left Option) doesn't keep the right-hand key "down".
    var deviceMask: UInt {
        switch self {
        case .rightOption: return 0x40   // NX_DEVICERALTKEYMASK
        case .rightCommand: return 0x10  // NX_DEVICERCMDKEYMASK
        case .fn: return NSEvent.ModifierFlags.function.rawValue
        }
    }
}

/// Everything the user can change, saved in UserDefaults.
final class AppSettings: ObservableObject {
    static let shared = AppSettings()
    private let d = UserDefaults.standard

    @Published var hotkey: HotkeyChoice { didSet { d.set(hotkey.rawValue, forKey: "hotkey") } }
    /// Core Audio UID of the chosen microphone; empty means the system default.
    @Published var micUID: String { didSet { d.set(micUID, forKey: "micUID") } }
    @Published var voiceCommands: Bool { didSet { d.set(voiceCommands, forKey: "voiceCommands") } }
    @Published var cleanMode: Bool { didSet { d.set(cleanMode, forKey: "cleanMode") } }
    @Published var restoreClipboard: Bool { didSet { d.set(restoreClipboard, forKey: "restoreClipboard") } }
    @Published var smartSpacing: Bool { didSet { d.set(smartSpacing, forKey: "smartSpacing") } }
    @Published var playSounds: Bool { didSet { d.set(playSounds, forKey: "playSounds") } }
    /// Names and terms, separated by commas or new lines. "heard = written" fixes a word it keeps mishearing.
    @Published var words: String { didSet { d.set(words, forKey: "words") } }
    @Published var setupDone: Bool { didSet { d.set(setupDone, forKey: "setupDone") } }
    /// Run the trained text model after the rules, when it's downloaded.
    @Published var smartCleanup: Bool { didSet { d.set(smartCleanup, forKey: "smartCleanup") } }
    /// With text selected in another app, "make this friendlier" rewrites the selection.
    @Published var voiceEdits: Bool { didSet { d.set(voiceEdits, forKey: "voiceEdits") } }
    /// One "cue = text" per line; "\n" in the text is a line break. See Snippets.
    @Published var snippets: String { didSet { d.set(snippets, forKey: "snippets") } }
    /// Show words in the pill while talking (a quick pass over the last few seconds).
    @Published var liveText: Bool { didSet { d.set(liveText, forKey: "liveText") } }
    /// Hold one model at a time while dictating: speech while you talk, then
    /// the text model for the cleanup. Roughly halves the peak memory; the
    /// cleanup starts a moment later. On by default on Macs with 8 GB or less.
    @Published var oneModelAtATime: Bool {
        didSet {
            d.set(oneModelAtATime, forKey: "oneModelAtATime")
            ModelHost.shared.oneAtATime = oneModelAtATime
        }
    }

    private init() {
        d.register(defaults: [
            "hotkey": HotkeyChoice.rightOption.rawValue,
            "micUID": "",
            "voiceCommands": true,
            "cleanMode": true,
            "restoreClipboard": true,
            "smartSpacing": true,
            "playSounds": true,
            "words": "",
            "setupDone": false,
            "smartCleanup": true,
            "voiceEdits": true,
            "snippets": "",
            "liveText": true,
            "oneModelAtATime": ProcessInfo.processInfo.physicalMemory <= 9_000_000_000,
        ])
        hotkey = HotkeyChoice(rawValue: d.string(forKey: "hotkey") ?? "") ?? .rightOption
        micUID = d.string(forKey: "micUID") ?? ""
        voiceCommands = d.bool(forKey: "voiceCommands")
        cleanMode = d.bool(forKey: "cleanMode")
        restoreClipboard = d.bool(forKey: "restoreClipboard")
        smartSpacing = d.bool(forKey: "smartSpacing")
        playSounds = d.bool(forKey: "playSounds")
        words = d.string(forKey: "words") ?? ""
        setupDone = d.bool(forKey: "setupDone")
        smartCleanup = d.bool(forKey: "smartCleanup")
        voiceEdits = d.bool(forKey: "voiceEdits")
        snippets = d.string(forKey: "snippets") ?? ""
        liveText = d.bool(forKey: "liveText")
        oneModelAtATime = d.bool(forKey: "oneModelAtATime")
        ModelHost.shared.oneAtATime = oneModelAtATime
    }

    /// The word list as the formatter and the engine need it.
    var wordList: WordList { WordList.parse(words) }

    /// What to add to "Your words" after the user corrected a transcript in the
    /// Dictation window (original is what we wrote, edited is their version).
    /// Show these as suggestions; add only the ones the user picks.
    func wordSuggestions(original: String, edited: String) -> [WordLearner.Suggestion] {
        let list = wordList
        let known = Set(list.hotwords.map { $0.lowercased() })
        return WordLearner.suggestions(original: original, edited: edited, known: known)
    }

    /// Adds picked suggestions to "Your words", one per line, skipping repeats.
    func addWords(_ picked: [WordLearner.Suggestion]) {
        let have = Set(words.split(whereSeparator: { $0 == "," || $0 == "\n" })
            .map { $0.trimmingCharacters(in: .whitespaces).lowercased() })
        let new = picked.map(\.entry).filter { !have.contains($0.lowercased()) }
        guard !new.isEmpty else { return }
        let base = words.trimmingCharacters(in: .whitespacesAndNewlines)
        words = base.isEmpty ? new.joined(separator: "\n") : base + "\n" + new.joined(separator: "\n")
    }
}

/// Parsed "Your words": hotwords nudge the model, replacements fix the text after.
struct WordList {
    var hotwords: [String] = []
    var replacements: [String: String] = [:]

    static func parse(_ raw: String) -> WordList {
        var out = WordList()
        let entries = raw
            .split(whereSeparator: { $0 == "," || $0 == "\n" })
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
        for e in entries {
            if let eq = e.firstIndex(of: "=") {
                let heard = e[..<eq].trimmingCharacters(in: .whitespaces)
                let written = e[e.index(after: eq)...].trimmingCharacters(in: .whitespaces)
                guard !heard.isEmpty, !written.isEmpty else { continue }
                out.replacements[heard.lowercased()] = written
                out.hotwords.append(written)
            } else {
                // "Avicenna" also fixes "avicenna" written in lower case.
                out.replacements[e.lowercased()] = e
                out.hotwords.append(e)
            }
        }
        return out
    }
}
