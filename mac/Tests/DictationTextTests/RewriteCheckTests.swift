import XCTest
@testable import DictationText

final class RewriteCheckTests: XCTestCase {
    func testFindsDroppedNumbers() {
        let src = "Ship 14 boxes by March 3 for $245.50, about 12% over."
        let out = "Ship the boxes by March 3, about 12% over budget."
        XCTAssertEqual(RewriteCheck.missingNumbers(source: src, output: out), ["14", "$245.50"])
    }

    func testSameNumberWrittenDifferently() {
        XCTAssertEqual(RewriteCheck.missingNumbers(source: "meet at 4:30", output: "Let's meet at 4.30."), [])
        XCTAssertEqual(RewriteCheck.missingNumbers(source: "costs $1,200", output: "It costs 1200 dollars."), [])
    }

    func testNothingMissing() {
        XCTAssertEqual(RewriteCheck.missingNumbers(source: "no numbers here", output: "None here either."), [])
    }

    func testShapeProblems() {
        let src = "So I talked to Dana about the launch and we agreed to push it to March 3 because the vendor needs two more weeks and the budget is still $4,000 so nothing changes there."
        XCTAssertEqual(RewriteCheck.problem(task: "short", source: src, output: src), "not shorter")
        XCTAssertNil(RewriteCheck.problem(task: "short", source: src, output: "Launch moves to March 3; the vendor needs two more weeks. Budget stays $4,000."))
        XCTAssertEqual(RewriteCheck.problem(task: "short", source: src, output: "Launch moves to March 3. Budget unchanged."), "lost numbers")
        XCTAssertEqual(RewriteCheck.problem(task: "long", source: src, output: "Launch moves to March 3."), "not longer")
        XCTAssertEqual(RewriteCheck.problem(task: "keypoints", source: src, output: "Launch moves to March 3, budget $4,000."), "not a list")
        XCTAssertNil(RewriteCheck.problem(task: "summary", source: src, output: "The launch moves to March 3 for the vendor."))
        XCTAssertEqual(RewriteCheck.problem(task: "summary", source: src, output: "One. Two. Three."), "too long")
        XCTAssertNil(RewriteCheck.problem(task: "summary", source: src, output: "Meet Dr. Lee at 4 p.m. today."))
    }

    func testRetryRequestNamesMissingNumbers() {
        let r = RewriteCheck.retryRequest(task: "short", source: "Pay $200 by 4:30", output: "Pay soon.")
        XCTAssertEqual(r, "Make this much shorter, about half as long. Keep these exactly: $200, 4:30.")
    }

    /// The app's retry requests must match what the eval scores.
    func testRetryMatchesEval() throws {
        let url = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
            .appendingPathComponent("../../../tools/cleanup-train/retry.json").standardizedFileURL
        let json = try JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: String]
        XCTAssertEqual(json, RewriteCheck.retry)
    }
}
