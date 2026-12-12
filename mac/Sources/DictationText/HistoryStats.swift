import Foundation

/// Search and totals for past dictations. Pure, so it can be tested; the app's
/// History store feeds it.
public enum HistoryTools {
    public struct Item {
        public var date: Date
        public var text: String
        public var appName: String?
        public var audioSeconds: Double
        public init(date: Date, text: String, appName: String? = nil, audioSeconds: Double) {
            self.date = date; self.text = text; self.appName = appName; self.audioSeconds = audioSeconds
        }
    }

    public struct Stats: Equatable {
        public var dictations = 0
        public var words = 0
        public var minutesSpoken = 0.0
        /// Words per minute while talking.
        public var wordsPerMinute = 0
        /// Typing the same words at 40 words a minute, minus the time spent talking.
        public var minutesSaved = 0
        public var wordsThisWeek = 0
        /// Days in a row, ending today or yesterday, with at least one dictation.
        public var streakDays = 0
        /// The apps dictated into most, most first (up to three).
        public var topApps: [String] = []
    }

    static let typingWordsPerMinute = 40.0

    /// True when every word of `query` is in the text or the app name, ignoring
    /// case and accents ("cafe" finds "Café").
    public static func matches(_ item: Item, query: String) -> Bool {
        let fold: (String) -> String = { $0.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: nil) }
        let hay = fold(item.text + " " + (item.appName ?? ""))
        let terms = fold(query).split(whereSeparator: { $0.isWhitespace })
        return terms.allSatisfy { hay.contains($0) }
    }

    public static func countWords(_ s: String) -> Int {
        s.split(whereSeparator: { $0.isWhitespace || $0 == "\n" }).filter { w in w.contains(where: { $0.isLetter || $0.isNumber }) }.count
    }

    public static func stats(_ items: [Item], now: Date = Date(), calendar: Calendar = .current) -> Stats {
        var s = Stats()
        s.dictations = items.count
        var apps: [String: Int] = [:]
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: now) ?? now
        var days = Set<Date>()
        for i in items {
            let w = countWords(i.text)
            s.words += w
            s.minutesSpoken += i.audioSeconds / 60
            if i.date > weekAgo && i.date <= now { s.wordsThisWeek += w }
            if let a = i.appName, !a.isEmpty { apps[a, default: 0] += 1 }
            days.insert(calendar.startOfDay(for: i.date))
        }
        if s.minutesSpoken > 0 { s.wordsPerMinute = Int((Double(s.words) / s.minutesSpoken).rounded()) }
        s.minutesSaved = max(0, Int((Double(s.words) / typingWordsPerMinute - s.minutesSpoken).rounded()))
        s.topApps = apps.sorted { $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key }.prefix(3).map(\.key)
        var day = calendar.startOfDay(for: now)
        if !days.contains(day), let y = calendar.date(byAdding: .day, value: -1, to: day) { day = y }
        while days.contains(day) {
            s.streakDays += 1
            guard let prev = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = prev
        }
        return s
    }
}
