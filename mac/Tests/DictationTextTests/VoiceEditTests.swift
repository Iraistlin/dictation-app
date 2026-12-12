import XCTest
@testable import DictationText

final class VoiceEditTests: XCTestCase {
    func testEditRequests() {
        for s in ["Make this friendlier.", "Make it more professional.", "Rewrite this for a client.",
                  "Can you translate it into Spanish?", "Shorten it.", "Summarize this.",
                  "More formal.", "Less wordy please.", "Fix the grammar.", "Turn this into a list.",
                  "Clean up this paragraph.", "Um, could you make it shorter?", "Add a greeting to it.",
                  "Put these in bullet points.", "Rephrase.", "Okay, now make the tone warmer."] {
            XCTAssertTrue(VoiceEdit.isRequest(s), s)
        }
    }

    func testDictationOverASelectionIsNotARequest() {
        for s in ["Make sure to bring the documents.", "Thursday at 3 PM.", "Turn left at the light.",
                  "Change of plans, we are meeting at noon.", "Add Mike to the meeting.",
                  "Fix dinner around 7.", "Use the blue folder.", "Write soon.", "More or less what we expected, and the team agreed to keep going.",
                  "Okafor", ""] {
            XCTAssertFalse(VoiceEdit.isRequest(s), s)
        }
    }

    func testLongSpeechIsNotARequest() {
        let s = "Rewrite " + String(repeating: "word ", count: 30)
        XCTAssertFalse(VoiceEdit.isRequest(s))
    }

    func testTokenBudget() {
        XCTAssertEqual(VoiceEdit.tokenBudget(for: "hi"), 200)
        XCTAssertEqual(VoiceEdit.tokenBudget(for: String(repeating: "a", count: 10_000)), 1500)
    }
}
