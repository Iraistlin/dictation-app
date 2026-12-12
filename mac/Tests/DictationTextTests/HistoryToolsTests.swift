import XCTest
@testable import DictationText

final class HistoryToolsTests: XCTestCase {
    private var cal: Calendar {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "America/Chicago")!
        return c
    }
    private func day(_ d: Int, _ h: Int = 10) -> Date {
        cal.date(from: DateComponents(year: 2026, month: 12, day: d, hour: h))!
    }

    func testSearch() {
        let i = HistoryTools.Item(date: day(10), text: "Meet at the Café on Friday", appName: "Mail", audioSeconds: 3)
        XCTAssertTrue(HistoryTools.matches(i, query: "cafe friday"))
        XCTAssertTrue(HistoryTools.matches(i, query: "mail"))
        XCTAssertTrue(HistoryTools.matches(i, query: ""))
        XCTAssertFalse(HistoryTools.matches(i, query: "cafe monday"))
    }

    func testStats() {
        let items = [
            HistoryTools.Item(date: day(12, 9), text: "one two three four five six seven eight nine ten", appName: "Mail", audioSeconds: 6),
            HistoryTools.Item(date: day(11), text: "one two three four five six seven eight nine ten", appName: "Slack", audioSeconds: 6),
            HistoryTools.Item(date: day(10), text: "one two three four five six seven eight nine ten", appName: "Mail", audioSeconds: 6),
            HistoryTools.Item(date: day(1), text: "a b c d e f g h i j", appName: nil, audioSeconds: 6),
        ]
        let s = HistoryTools.stats(items, now: day(12, 18), calendar: cal)
        XCTAssertEqual(s.dictations, 4)
        XCTAssertEqual(s.words, 40)
        XCTAssertEqual(s.wordsPerMinute, 100)
        XCTAssertEqual(s.wordsThisWeek, 30)
        XCTAssertEqual(s.streakDays, 3)
        XCTAssertEqual(s.topApps, ["Mail", "Slack"])
        XCTAssertEqual(s.minutesSaved, 1)
    }

    func testStreakCountsFromYesterday() {
        let items = [HistoryTools.Item(date: day(11), text: "hi", audioSeconds: 1)]
        XCTAssertEqual(HistoryTools.stats(items, now: day(12, 8), calendar: cal).streakDays, 1)
        XCTAssertEqual(HistoryTools.stats(items, now: day(14, 8), calendar: cal).streakDays, 0)
    }

    func testCountWords() {
        XCTAssertEqual(HistoryTools.countWords("Hi, Sam!\n- one\n- two"), 4)
    }
}
