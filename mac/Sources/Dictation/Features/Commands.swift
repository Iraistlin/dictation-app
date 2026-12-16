import AppKit

/// Things you can say with the dictation key instead of typing: "next song",
/// "open Obsidian", "start a 25 minute focus". A command runs only when all you
/// said is the command; anything else is typed as usual. No model beyond the
/// one that already heard you, so it costs nothing.
enum NookCommand: Equatable {
    case music(NowPlaying.Command, String)
    case open(URL, String)
    case focus(Int?)
    case timer(Int)
    case stopTimer

    /// The note shown beside the notch when it runs.
    var notice: (icon: String, text: String) {
        switch self {
        case .music(_, let word): return ("music.note", word)
        case .open(_, let name): return ("arrow.up.forward.app", name)
        case .focus: return ("brain.head.profile", "Focus")
        case .timer(let m): return ("timer", "\(m) min")
        case .stopTimer: return ("stop.circle", "Stopped")
        }
    }

    func run() {
        switch self {
        case .music(let c, _): NowPlaying.shared.send(c)
        case .open(let url, _): NSWorkspace.shared.openApplication(at: url, configuration: .init())
        case .focus(let m):
            NookTimer.shared.start(minutes: Double(m ?? NotchSettings.shared.focusLength.work), kind: .focus)
        case .timer(let m): NookTimer.shared.start(minutes: Double(m))
        case .stopTimer: NookTimer.shared.stop()
        }
        let n = notice
        NotchActions.flash?(.notice(icon: n.icon, text: n.text), 2)
    }

    /// The command in what was said, if all of it is one.
    static func match(_ said: String) -> NookCommand? {
        let words = said.lowercased()
            .replacingOccurrences(of: "-", with: " ")
            .replacingOccurrences(of: "twenty five", with: "twentyfive")
            .replacingOccurrences(of: "forty five", with: "fortyfive")
            // Keep the dot so "1.5" stays one and a half; dots that end a word go.
            .components(separatedBy: CharacterSet.alphanumerics.union(.whitespaces).union(CharacterSet(charactersIn: ".")).inverted)
            .joined()
            .split(separator: " ").map { $0.trimmingCharacters(in: CharacterSet(charactersIn: ".")) }
            .filter { !$0.isEmpty && !["please", "the", "a", "an", "nook", "hey"].contains($0) }
        guard !words.isEmpty, words.count <= 9 else { return nil }
        let line = words.joined(separator: " ")

        let music: [String: (NowPlaying.Command, String)] = [
            "next song": (.next, "Next"), "next track": (.next, "Next"), "skip song": (.next, "Next"),
            "skip this song": (.next, "Next"),
            "previous song": (.previous, "Back"), "previous track": (.previous, "Back"), "last song": (.previous, "Back"),
            "go back a song": (.previous, "Back"),
            "pause music": (.pause, "Paused"), "pause song": (.pause, "Paused"), "stop music": (.pause, "Paused"),
            "play music": (.play, "Playing"), "resume music": (.play, "Playing"), "play song": (.play, "Playing"),
        ]
        if let m = music[line] { return .music(m.0, m.1) }

        if ["stop timer", "cancel timer", "stop focus", "end focus", "cancel focus"].contains(line) { return .stopTimer }

        if ["open", "launch", "start"].contains(words[0]), words.count >= 2, words.count <= 4,
           !words.contains(where: { ["focus", "timer", "pomodoro"].contains($0) }),
           let app = Apps.find(words.dropFirst().joined(separator: " "), exactOnly: words[0] == "start") {
            return .open(app.url, app.name)
        }

        // Focus and timers: every word has to be part of the command, so a sentence
        // like "focus on the next chapter" is typed, not run.
        let minutes = Self.minutes(in: words)
        let lengthWords: Set<String> = ["for", "minute", "minutes", "min", "mins", "hour", "hours", "half", "and", "point"]
        func onlyCommand(_ allowed: Set<String>) -> Bool {
            words.allSatisfy { allowed.contains($0) || lengthWords.contains($0) || Self.number($0) != nil }
        }
        if words.contains("focus") || words.contains("pomodoro") {
            guard words.count >= 2,
                  onlyCommand(["start", "begin", "focus", "pomodoro", "session", "round", "mode", "timer"])
            else { return nil }
            return .focus(minutes.map { min(180, max(1, $0)) })
        }
        if words.contains("timer"), let m = minutes, onlyCommand(["start", "set", "timer", "begin"]) {
            return .timer(min(600, max(1, m)))
        }
        return nil
    }

    private static let spelled: [String: Int] = [
        "one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6, "seven": 7, "eight": 8, "nine": 9,
        "ten": 10, "twelve": 12, "fifteen": 15, "twenty": 20,
        "twentyfive": 25, "thirty": 30, "forty": 40, "fortyfive": 45, "fifty": 50, "sixty": 60, "ninety": 90,
    ]

    private static func number(_ w: String) -> Double? {
        if let d = Double(w), d.isFinite, d >= 0 { return d }
        return spelled[w].map(Double.init)
    }

    /// How long, in minutes: "an hour and a half" is 90, "one hour thirty minutes" is 90,
    /// "1.5 hours" is 90, "half an hour" is 30, a bare "20" is 20 minutes.
    static func minutes(in words: [String]) -> Int? {
        var total = 0.0
        var pending: Double?
        var unit: Double?      // the last unit heard, 60 for hours and 1 for minutes
        var afterPoint = false
        var found = false
        for w in words {
            if let n = number(w) {
                if afterPoint, let p = pending {
                    pending = p + n / pow(10, Double(String(Int(n)).count))
                } else {
                    pending = (pending ?? 0) + n
                }
                afterPoint = false
                found = true
                continue
            }
            switch w {
            case "point": afterPoint = pending != nil
            case "half":
                found = true
                if let p = pending { pending = p + 0.5 } else if let u = unit { total += 0.5 * u } else { pending = 0.5 }
            case "hour", "hours":
                found = true
                total += (pending ?? 1) * 60
                pending = nil
                unit = 60
            case "minute", "minutes", "min", "mins":
                found = true
                total += pending ?? 1
                pending = nil
                unit = 1
            default: break
            }
        }
        // A number left over counts as minutes ("one hour thirty", "timer for 20").
        total += pending ?? 0
        guard found, total > 0 else { return nil }
        return Int(total.rounded())
    }
}

/// Installed apps by name, read when a command asks, never kept in memory.
enum Apps {
    /// The app called `spoken`. A close match counts only when what was said is most of
    /// the name (so "no" doesn't open Nook); `exactOnly` takes the whole name or nothing.
    static func find(_ spoken: String, exactOnly: Bool = false) -> (url: URL, name: String)? {
        let target = squash(spoken)
        guard target.count >= 2 else { return nil }
        let fm = FileManager.default
        let dirs = ["/Applications", "/Applications/Utilities", "/System/Applications", "/System/Applications/Utilities",
                    fm.homeDirectoryForCurrentUser.appendingPathComponent("Applications").path]
        var loose: (URL, String)?
        for dir in dirs {
            for name in (try? fm.contentsOfDirectory(atPath: dir)) ?? [] where name.hasSuffix(".app") {
                let plain = String(name.dropLast(4))
                let key = squash(plain)
                let url = URL(fileURLWithPath: dir).appendingPathComponent(name)
                if key == target { return (url, plain) }
                guard !exactOnly, loose == nil, target.count >= 4, plain != "Nook" else { continue }
                if key.hasPrefix(target), target.count * 10 >= key.count * 6 { loose = (url, plain) }
                if target.hasPrefix(key), key.count >= 4, key.count * 10 >= target.count * 6 { loose = (url, plain) }
            }
        }
        return loose
    }

    private static func squash(_ s: String) -> String {
        s.lowercased().filter { $0.isLetter || $0.isNumber }
    }
}
