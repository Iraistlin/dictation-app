import XCTest
@testable import DictationText

/// Same answers as guarded() and words() in tools/cleanup-train/cleanup_eval.py.
final class CleanupGuardTests: XCTestCase {
    private func check(_ s: String, _ r: String) -> String? { CleanupGuard.check(source: s, reply: r)?.rawValue }

    func testFillersOut() {
        XCTAssertNil(check("Um, so I was, like, thinking we could push the launch to Friday.",
                           "So I was thinking we could push the launch to Friday."))
    }

    func testNumbersWrittenAsDigits() {
        XCTAssertNil(check("The tickets were twenty five dollars each.", "The tickets were $25 each."))
        XCTAssertNil(check("Let's meet at three thirty pm.", "Let's meet at 3:30 PM."))
        XCTAssertNil(check("The house sold for four hundred fifty thousand dollars.", "The house sold for $450,000."))
        XCTAssertNil(check("The deadline is December fifth.", "The deadline is December 5th."))
        XCTAssertNil(check("Sales went up twelve percent last quarter.", "Sales went up 12% last quarter."))
        XCTAssertNil(check("I\u{2019}ll call you at nine am", "I'll call you at 9 AM."))
    }

    func testCorrectionMayCutMoreThanHalf() {
        XCTAssertNil(check("Turn left on Main, wait, turn right on Main.", "Turn right on Main."))
        XCTAssertEqual(check("We should get pizza for the whole team tonight.", "Pizza."), "cut too much")
    }

    func testFalseStartsMayCutMoreThanHalf() {
        XCTAssertNil(check("So I was, the thing we, we need more folding chairs.", "We need more folding chairs."))
        XCTAssertEqual(check("The thing is, you know, nobody read the email.", "Nobody read the email."), "cut too much")
    }

    func testCorrectedWordsMayMoveUp() {
        XCTAssertNil(check("We need two dozen eggs, wait, make that three dozen.", "We need 3 dozen eggs."))
        XCTAssertEqual(check("Send it to Ann.", "Ann to send it."), "changed words")
    }

    func testAndAfterNumbers() {
        XCTAssertNil(check("um so the plumber is coming tomorrow at ten and he said it'll be like two hours",
                           "So the plumber is coming tomorrow at 10 and he said it'll be like 2 hours."))
        XCTAssertNil(check("It cost one hundred and five dollars.", "It cost $105."))
        XCTAssertEqual(check("The repair was like four hundred dollars.", "The repair was $4,000."), "changed words")
    }

    func testRejections() {
        XCTAssertEqual(check("Send it to Mark.", "Send it to Mike."), "changed words")
        XCTAssertEqual(check("Dear Sam\nThanks for the update.", "Dear Sam, thanks for the update."), "dropped a line break")
        XCTAssertEqual(check("I need the report by Friday.", "   "), "empty")
        XCTAssertEqual(check("As he argues (Rasmussen 2019, 40).", "As he argues Rasmussen 2019, 40."), "dropped a symbol")
        XCTAssertNil(check("Um, see (Rasmussen 2019).", "See (Rasmussen 2019)."))
    }

    func testWords() {
        XCTAssertEqual(CleanupGuard.words("The house sold for $450,000."), ["the", "house", "sold", "for", "450000", "dollars"])
        XCTAssertEqual(CleanupGuard.words("Let's meet at 3:30 PM."), ["let's", "meet", "at", "3", "30", "pm"])
        XCTAssertEqual(CleanupGuard.words("I'll call you at 9 AM."), ["i'll", "call", "you", "at", "9", "am"])
    }

    func testChooseFallsBackToRules() {
        XCTAssertEqual(CleanupGuard.choose(source: "Send it to Mark.", reply: "Send it to Mike.").text, "Send it to Mark.")
        XCTAssertEqual(CleanupGuard.choose(source: "Um, call me.", reply: " Call me. ").text, "Call me.")
    }
}
