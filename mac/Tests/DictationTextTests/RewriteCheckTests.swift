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
}
