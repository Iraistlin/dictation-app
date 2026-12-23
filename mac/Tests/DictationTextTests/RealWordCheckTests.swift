import XCTest
@testable import DictationText

/// Runs every case in testdata/strict-guard-cases.txt, made from
/// tools/cleanup-train/strict_guard.py. The phone's Kotlin tests run the same
/// file. Add new cases to that file, not here.
final class RealWordCheckTests: XCTestCase {

    private static let casesURL = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()          // DictationTextTests
        .deletingLastPathComponent()          // Tests
        .deletingLastPathComponent()          // mac
        .deletingLastPathComponent()          // repo root
        .appendingPathComponent("testdata/strict-guard-cases.txt")

    func testSharedCases() throws {
        let text = try String(contentsOf: Self.casesURL, encoding: .utf8)
        var failed = 0, total = 0
        for block in text.components(separatedBy: "\n\n") {
            var f: [String: String] = [:]
            for line in block.split(separator: "\n") where !line.hasPrefix("#") {
                guard let r = line.range(of: ": ") else { continue }
                f[String(line[..<r.lowerBound])] = String(line[r.upperBound...]).replacingOccurrences(of: "\\n", with: "\n")
            }
            guard let s = f["source"], let r = f["reply"], let w = f["want"] else { continue }
            total += 1
            let got = RealWordCheck.apply(source: s, reply: r)
            if got != w {
                failed += 1
                print("FAIL\n  source: \(s)\n  reply:  \(r)\n  want:   \(w)\n  got:    \(got)")
            }
        }
        XCTAssertGreaterThan(total, 100)
        XCTAssertEqual(failed, 0, "\(failed) of \(total) shared word-check cases failed")
        if failed == 0 { print("All \(total) shared word-check cases passed") }
    }

    func testThroughChoose() {
        XCTAssertEqual(CleanupGuard.choose(source: "We could, you know, just order pizza tonight.",
                                           reply: "Just order pizza tonight.").text,
                       "We could just order pizza tonight.")
        XCTAssertEqual(CleanupGuard.choose(source: "Um, call me.", reply: " Call me. ").text, "Call me.")
    }
}
