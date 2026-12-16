import AppKit
import Combine
import Foundation

/// Runs focus as rounds (work, break, work, break...), turns Do Not Disturb on
/// for each work part and off for each break, and records each work part in
/// the focus log.
final class FocusRounds: ObservableObject {
    static let shared = FocusRounds()
    /// The work part now going, counted from 1, while a session runs.
    @Published private(set) var round = 0
    private var bag = Set<AnyCancellable>()
    private let timer = NookTimer.shared

    var inSession: Bool { round > 0 }

    func start() {
        guard bag.isEmpty else { return }
        timer.$finished.compactMap { $0 }.sink { [weak self] f in
            DispatchQueue.main.async { self?.ended(f.kind, length: f.length) }
        }.store(in: &bag)
        timer.$endsAt.combineLatest(timer.$pausedLeft, timer.$kind).sink { [weak self] _ in
            DispatchQueue.main.async { self?.check() }
        }.store(in: &bag)
    }

    private func check() {
        if timer.isActive, timer.kind == .focus, round == 0 {
            round = 1
            FocusDND.set(true)
        } else if !timer.isActive, round > 0 {
            // A part that just ran out is handled in `ended`, which knows whether another round follows.
            if let f = timer.finished, Date().timeIntervalSince(f.at) < 1 { return }
            // Stopped by hand.
            round = 0
            FocusDND.set(false)
        }
    }

    private func ended(_ kind: NookTimer.Kind, length: TimeInterval) {
        guard round > 0 else { return }
        let s = Features.settings
        switch kind {
        case .focus:
            FocusDND.set(false)
            // The run's own length: by now the break has started and `timer.length` is the break's.
            FocusLog.shared.finished(minutes: Int((length / 60).rounded()))
        case .rest:
            if round < max(1, s.focusRounds) {
                round += 1
                timer.start(minutes: Double(NotchSettings.shared.focusLength.work), kind: .focus)
                FocusDND.set(true)
            } else {
                round = 0
                FocusDND.set(false)
            }
        case .timer:
            break
        }
    }
}

/// Do Not Disturb through two shortcuts, because macOS gives apps no direct way
/// to set a Focus. Nook makes both shortcuts for you; Shortcuts asks you to add each.
enum FocusDND {
    static let onName = "Nook Focus On"
    static let offName = "Nook Focus Off"
    private static var current: Bool?

    static func set(_ on: Bool) {
        guard Features.settings.focusDND, current != on else { return }
        current = on
        run(["run", on ? onName : offName])
    }

    /// Whether both shortcuts are in the Shortcuts app.
    static func installed(_ done: @escaping (Bool) -> Void) {
        DispatchQueue.global(qos: .utility).async {
            let out = output(["list"]) ?? ""
            let names = Set(out.split(separator: "\n").map { String($0).trimmingCharacters(in: .whitespaces) })
            DispatchQueue.main.async { done(names.contains(onName) && names.contains(offName)) }
        }
    }

    /// Writes the two shortcuts, signs them so Shortcuts will open them, and
    /// opens each, so adding them is a click each. `done` gets nil or what went wrong.
    static func install(_ done: @escaping (String?) -> Void) {
        DispatchQueue.global(qos: .userInitiated).async {
            let dir = FileManager.default.temporaryDirectory.appendingPathComponent("nook-shortcuts", isDirectory: true)
            try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
            var signed: [URL] = []
            for (name, enabled) in [(onName, true), (offName, false)] {
                let raw = dir.appendingPathComponent("\(name) raw.shortcut")
                let out = dir.appendingPathComponent("\(name).shortcut")
                try? FileManager.default.removeItem(at: out)
                guard let data = try? PropertyListSerialization.data(fromPropertyList: plist(enabled: enabled),
                                                                     format: .binary, options: 0),
                      (try? data.write(to: raw)) != nil,
                      output(["sign", "--mode", "anyone", "--input", raw.path, "--output", out.path]) != nil,
                      FileManager.default.fileExists(atPath: out.path) else {
                    DispatchQueue.main.async { done("Shortcuts couldn't prepare them. You can make them by hand.") }
                    return
                }
                signed.append(out)
            }
            DispatchQueue.main.async {
                for (i, u) in signed.enumerated() {
                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 1.5) { NSWorkspace.shared.open(u) }
                }
                done(nil)
            }
        }
    }

    private static func plist(enabled: Bool) -> [String: Any] {
        let action: [String: Any] = [
            "WFWorkflowActionIdentifier": "is.workflow.actions.dnd.set",
            "WFWorkflowActionParameters": [
                "Enabled": enabled ? 1 : 0,
                "FocusModes": ["Identifier": "com.apple.donotdisturb.mode.default", "DisplayString": "Do Not Disturb"],
            ] as [String: Any],
        ]
        return [
            "WFWorkflowActions": [action],
            "WFWorkflowClientVersion": "2302.0.4",
            "WFWorkflowMinimumClientVersion": 900,
            "WFWorkflowIcon": ["WFWorkflowIconStartColor": 4_282_601_983, "WFWorkflowIconGlyphNumber": 59_446],
            "WFWorkflowImportQuestions": [Any](),
            "WFWorkflowTypes": [Any](),
            "WFWorkflowInputContentItemClasses": [Any](),
        ]
    }

    private static func run(_ args: [String]) {
        DispatchQueue.global(qos: .utility).async { _ = output(args) }
    }

    /// Runs the shortcuts tool. Nil when it fails.
    @discardableResult
    private static func output(_ args: [String]) -> String? {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/shortcuts")
        p.arguments = args
        let pipe = Pipe()
        p.standardOutput = pipe
        p.standardError = FileHandle.nullDevice
        do { try p.run() } catch { return nil }
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        p.waitUntilExit()
        return p.terminationStatus == 0 ? String(decoding: data, as: UTF8.self) : nil
    }
}

/// Each finished work part, with what you did. Kept for two weeks in Nook's
/// folder for the widget, and written to a daily note in Obsidian if you like.
final class FocusLog: ObservableObject {
    static let shared = FocusLog()

    struct Entry: Codable, Identifiable, Equatable {
        var id = UUID()
        var end: Date
        var minutes: Int
        var text: String?
    }

    @Published private(set) var entries: [Entry]
    /// The work part waiting for "what did you get done?".
    @Published private(set) var pending: Entry?
    private let file = "focuslog.json"

    init() {
        let cutoff = Date().addingTimeInterval(-14 * 86_400)
        entries = (NookData.load([Entry].self, from: "focuslog.json") ?? []).filter { $0.end > cutoff }
    }

    var today: [Entry] { entries.filter { Calendar.current.isDateInToday($0.end) } }
    var todayMinutes: Int { today.reduce(0) { $0 + $1.minutes } }

    func finished(minutes: Int) {
        if let old = pending { write(old) }
        let e = Entry(end: Date(), minutes: max(1, minutes))
        entries.append(e)
        save()
        guard Features.settings.focusLog else { return }
        pending = e
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { NotchActions.openHome?() }
    }

    /// Saves what you did for the waiting work part. Empty text just records the time.
    func answer(_ text: String) {
        guard var e = pending else { return }
        let t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        e.text = t.isEmpty ? nil : t
        if let i = entries.firstIndex(where: { $0.id == e.id }) { entries[i] = e }
        pending = nil
        save()
        write(e)
    }

    func skip() { answer("") }

    /// Where the daily notes go: the folder picked for the log, or the Quick capture vault.
    static var folder: String? { Features.settings.focusLogFolder ?? WidgetSettings.shared.obsidianFolder }

    static func chooseFolder() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.prompt = "Use this folder"
        panel.message = "Choose where the focus log goes, such as your vault's daily notes folder."
        NSApp.activate(ignoringOtherApps: true)
        if panel.runModal() == .OK, let url = panel.url { Features.settings.focusLogFolder = url.path }
    }

    private func write(_ e: Entry) {
        guard Features.settings.focusLog, let folder = Self.folder else { return }
        let day = DateFormatter()
        day.dateFormat = "yyyy-MM-dd"
        let url = URL(fileURLWithPath: folder).appendingPathComponent("\(day.string(from: e.end)).md")
        let time = DateFormatter.localizedString(from: e.end, dateStyle: .none, timeStyle: .short)
        let what = e.text.map { ": \($0.replacingOccurrences(of: "\n", with: " "))" } ?? ""
        let line = "- \(time), \(e.minutes) min focus\(what)\n"
        if let h = try? FileHandle(forWritingTo: url) {
            defer { try? h.close() }
            _ = try? h.seekToEnd()
            try? h.write(contentsOf: Data(line.utf8))
        } else {
            try? Data(line.utf8).write(to: url, options: .atomic)
        }
    }

    private func save() { NookData.save(entries, to: file) }

    /// For pictures of the app.
    func preview() {
        let now = Date()
        entries = [
            Entry(end: now.addingTimeInterval(-7_200), minutes: 25, text: "Outlined chapter 3"),
            Entry(end: now.addingTimeInterval(-5_400), minutes: 25, text: "Answered the review notes"),
            Entry(end: now.addingTimeInterval(-60), minutes: 25),
        ]
        pending = entries.last
    }
}
