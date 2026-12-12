import XCTest
@testable import DictationText

/// Runs every case in testdata/formatter-cases.txt. The phone's Kotlin tests
/// (textcore) run the same file, so the phone and the Mac clean up text the
/// same way. Add new cases to that file, not here.
final class DictationFormatterTests: XCTestCase {
    typealias Config = DictationFormatter.Config
    typealias Word = DictationFormatter.Word

    private struct Case {
        let name: String
        let text: String?
        let words: [Word]?
        let expected: String
        let config: Config
    }

    private struct ParseError: Error, CustomStringConvertible {
        let description: String
    }

    /// testdata/ sits at the repo root: three folders up from this file's folder.
    private static let casesURL = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()          // DictationTextTests
        .deletingLastPathComponent()          // Tests
        .deletingLastPathComponent()          // mac
        .deletingLastPathComponent()          // repo root
        .appendingPathComponent("testdata/formatter-cases.txt")

    private func unescape(_ s: String) -> String {
        s.replacingOccurrences(of: "\\n", with: "\n").replacingOccurrences(of: "\\t", with: "\t")
    }

    private func parse(_ contents: String) throws -> [Case] {
        var cases: [Case] = []
        var fields: [String: String] = [:]
        var replacements: [String: String] = [:]

        func flush() throws {
            if fields.isEmpty { return }
            guard let name = fields["name"] else { throw ParseError(description: "A case has no name: \(fields)") }
            guard let out = fields["out"] else { throw ParseError(description: "Case '\(name)' has no out:") }
            var words: [Word]?
            if let w = fields["words"] {
                words = try w.split(separator: "|").map { part in
                    let bits = part.split(whereSeparator: { $0 == " " || $0 == "\t" })
                    guard bits.count == 3, let a = Int64(bits[1]), let b = Int64(bits[2]) else {
                        throw ParseError(description: "Case '\(name)': bad word '\(part)'")
                    }
                    return Word(String(bits[0]), a, b)
                }
            }
            let text = fields["in"]
            if (text == nil) == (words == nil) {
                throw ParseError(description: "Case '\(name)' needs exactly one of in: or words:")
            }
            var voiceCommands = true
            if let v = fields["voiceCommands"] {
                guard v == "true" || v == "false" else { throw ParseError(description: "Case '\(name)': voiceCommands must be true or false") }
                voiceCommands = v == "true"
            }
            cases.append(Case(name: name, text: text.map(unescape), words: words, expected: unescape(out),
                              config: Config(voiceCommands: voiceCommands, replacements: replacements)))
            fields = [:]
            replacements = [:]
        }

        for raw in contents.components(separatedBy: "\n") {
            var line = raw
            while let last = line.last, last.isWhitespace { line.removeLast() }
            if line.isEmpty { try flush(); continue }
            if line.hasPrefix("#") { continue }
            guard let colon = line.firstIndex(of: ":"), colon != line.startIndex else {
                throw ParseError(description: "Bad line: \(line)")
            }
            let key = line[..<colon].trimmingCharacters(in: .whitespaces)
            var value = String(line[line.index(after: colon)...])
            if value.hasPrefix(" ") { value.removeFirst() }
            if key == "replace" {
                guard let eq = value.firstIndex(of: "="), eq != value.startIndex else {
                    throw ParseError(description: "Bad replace line: \(line)")
                }
                replacements[value[..<eq].trimmingCharacters(in: .whitespaces)] =
                    value[value.index(after: eq)...].trimmingCharacters(in: .whitespaces)
            } else {
                guard fields[key] == nil else { throw ParseError(description: "Case has '\(key)' twice: \(line)") }
                fields[key] = value
            }
        }
        try flush()
        return cases
    }

    private func show(_ s: String) -> String {
        "\"" + s.replacingOccurrences(of: "\n", with: "\\n").replacingOccurrences(of: "\t", with: "\\t") + "\""
    }

    func testSharedCases() throws {
        let contents = try String(contentsOf: Self.casesURL, encoding: .utf8)
        let cases = try parse(contents)
        XCTAssertGreaterThanOrEqual(cases.count, 23, "Expected at least 23 cases, found \(cases.count)")
        XCTAssertEqual(Set(cases.map(\.name)).count, cases.count, "Two cases share a name")

        var failures: [String] = []
        for c in cases {
            let f = DictationFormatter(config: c.config)
            let got = c.words.map { f.format(words: $0) } ?? f.format(c.text!)
            if got != c.expected {
                failures.append("\(c.name)\n  expected: \(show(c.expected))\n  got:      \(show(got))")
            }
        }
        if !failures.isEmpty {
            XCTFail("\(failures.count) of \(cases.count) cases failed:\n" + failures.joined(separator: "\n"))
        } else {
            print("All \(cases.count) shared cases passed")
        }
    }
}
