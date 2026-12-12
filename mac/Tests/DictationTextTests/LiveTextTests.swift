import XCTest
@testable import DictationText

final class LiveTextTests: XCTestCase {
    func testTail() {
        XCTAssertEqual(LiveText.tail("", words: 3), "")
        XCTAssertEqual(LiveText.tail("Hi there", words: 3), "Hi there")
        XCTAssertEqual(LiveText.tail("one two\nthree four five", words: 3), "\u{2026}three four five")
    }
}
