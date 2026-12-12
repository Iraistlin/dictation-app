import Foundation

/// Snippets: say a short cue, get saved text ("my address" -> the full address).
///
/// Stored one per line as "cue = text"; "\n" in the text is a line break.
/// A snippet fires when the whole dictation is the cue, or when the cue follows
/// "insert" or "paste" anywhere ("thanks, insert my signature").
public struct Snippets: Equatable {
    public struct Entry: Equatable {
        public var cue: String
        public var text: String
    }
    public private(set) var entries: [Entry] = []

    public init(entries: [Entry] = []) { self.entries = entries }

    public static func parse(_ raw: String) -> Snippets {
        var out: [Entry] = []
        for line in raw.split(separator: "\n") {
            guard let eq = line.firstIndex(of: "=") else { continue }
            let cue = line[..<eq].trimmingCharacters(in: .whitespaces)
            let text = line[line.index(after: eq)...].trimmingCharacters(in: .whitespaces)
                .replacingOccurrences(of: "\\n", with: "\n")
            guard !key(cue).isEmpty, !text.isEmpty else { continue }
            out.append(Entry(cue: cue, text: text))
        }
        return Snippets(entries: out)
    }

    /// The dictation with snippets put in, or nil when no snippet was said.
    public func expand(_ dictated: String) -> String? {
        guard !entries.isEmpty else { return nil }
        let whole = Self.key(dictated)
        // Longest cue first, so "my work address" wins over "my address".
        let sorted = entries.sorted { Self.key($0.cue).count > Self.key($1.cue).count }
        if let e = sorted.first(where: { Self.key($0.cue) == whole }) { return e.text }

        var text = dictated
        var hit = false
        for e in sorted {
            let words = Self.key(e.cue).split(separator: " ").map { NSRegularExpression.escapedPattern(for: String($0)) }
            let cue = words.joined(separator: "[\\s,.]+")
            // "insert my signature" or "paste my signature", with the punctuation around it.
            let pattern = "(?i)(^|[\\s,.;:!?])(?:insert|paste)[\\s,]+\(cue)\\b[.!?,]?"
            guard let re = try? NSRegularExpression(pattern: pattern) else { continue }
            let ns = text as NSString
            let matches = re.matches(in: text, range: NSRange(location: 0, length: ns.length))
            guard !matches.isEmpty else { continue }
            var result = ""
            var last = 0
            for m in matches {
                let lead = m.range(at: 1)
                result += ns.substring(with: NSRange(location: last, length: lead.location + lead.length - last))
                result += e.text
                last = m.range.location + m.range.length
            }
            result += ns.substring(from: last)
            text = result
            hit = true
        }
        return hit ? text : nil
    }

    /// Lower case words only, for matching what was said against a cue.
    static func key(_ s: String) -> String {
        s.lowercased()
            .replacingOccurrences(of: "\u{2019}", with: "'")
            .split(whereSeparator: { !($0.isLetter || $0.isNumber || $0 == "'") })
            .joined(separator: " ")
    }
}
