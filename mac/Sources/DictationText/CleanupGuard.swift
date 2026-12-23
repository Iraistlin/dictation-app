import Foundation

/// Checks a cleanup written by the language model before it is used.
///
/// Cleanup may only take words out and fix punctuation, capitals and how
/// numbers are written. If the model changed or added a word, cut too much, or
/// lost a line break, the rules' text is used instead. This is a port of
/// `guarded()` in tools/cleanup-train/cleanup_eval.py, the check the model was
/// scored with; keep the two the same. A passing reply then goes through
/// `RealWordCheck` (strict_guard.py).
public enum CleanupGuard {

    public enum Rejection: String, Equatable {
        case empty = "empty"
        case changedWords = "changed words"
        case cutTooMuch = "cut too much"
        case droppedLineBreak = "dropped a line break"
        case droppedSymbol = "dropped a symbol"
    }

    /// Nil when `reply` is a safe cleanup of `source`, otherwise why it isn't.
    public static func check(source: String, reply: String) -> Rejection? {
        if reply.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty { return .empty }
        let src = words(source), out = words(reply)
        if !onlyDeletions(source, src, out) { return .changedWords }
        // a cut the word check reads as false starts ("So I was, the thing we, we need ...") may go as low too
        let trimmed = reply.trimmingCharacters(in: .whitespacesAndNewlines)
        let floor = hasCorrectionCue(source) || RealWordCheck.accepts(source: source, reply: trimmed) ? 0.3 : 0.5
        if Double(out.count) < floor * Double(src.count) { return .cutTooMuch }
        if count("\n", in: reply) < count("\n", in: source) { return .droppedLineBreak }
        if keptSymbols.contains(where: { g in reply.filter { g.contains($0) }.count < source.filter { g.contains($0) }.count }) {
            return .droppedSymbol
        }
        return nil
    }

    /// Marks people say out loud ("open paren", "slash"); the model may not take them out or turn them into words.
    static let keptSymbols = ["(", ")", "[", "]", "{", "}", "/", "\"“”"]

    /// The model's reply if it passes, otherwise the source. A passing reply then
    /// goes through `RealWordCheck`, which puts back any real words it dropped.
    public static func choose(source: String, reply: String) -> (text: String, rejection: Rejection?) {
        if let why = check(source: source, reply: reply) { return (source, why) }
        return (RealWordCheck.apply(source: source, reply: reply.trimmingCharacters(in: .whitespacesAndNewlines)), nil)
    }

    // MARK: Words for comparing

    static let numberWords: [String: Int] = {
        var d: [String: Int] = [:]
        let ones = "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen"
            .split(separator: " ").map(String.init)
        for (i, w) in ones.enumerated() { d[w] = i }
        let tens = "twenty thirty forty fifty sixty seventy eighty ninety".split(separator: " ").map(String.init)
        for (i, w) in tens.enumerated() { d[w] = 10 * (i + 2) }
        return d
    }()

    static let ordinals: [String: Int] = [
        "first": 1, "second": 2, "third": 3, "fourth": 4, "fifth": 5, "sixth": 6, "seventh": 7, "eighth": 8,
        "ninth": 9, "tenth": 10, "eleventh": 11, "twelfth": 12, "twentieth": 20, "thirtieth": 30,
    ]

    static let scales: [String: Int] = ["hundred": 100, "thousand": 1000, "million": 1_000_000]

    /// The patterns below, built once: building one costs more than running it,
    /// and these run on every cleanup.
    enum Re {
        static let dollars = make(#"\$(\d[\d,]*)"#)
        static let thousands = make(#"(\d),(\d{3})"#)
        static let percent = make(#"(\d)%"#)
        static let ordinalSuffix = make(#"(\d)(st|nd|rd|th)\b"#)
        static let dottedTime = make(#"\b([ap])\.?m\.?(?=\W|$)"#)
        static let joinedTime = make(#"(\d)(am|pm)\b"#)
        static let word = make(#"[a-z']+|\d+"#)
        static let correctionCue = make(#"\b(wait|no|sorry|actually|i mean|scratch that|rather|make that|i meant)\b"#,
                                        options: [.caseInsensitive])

        // The patterns are fixed, so a failure here is a typo caught by the tests.
        static func make(_ pattern: String, options: NSRegularExpression.Options = []) -> NSRegularExpression {
            // swiftlint:disable:next force_try
            try! NSRegularExpression(pattern: pattern, options: options)
        }
    }

    /// Lower case, no punctuation, spoken and written numbers as digits.
    public static func words(_ text: String) -> [String] {
        var s = text.replacingOccurrences(of: "\u{2019}", with: "'").lowercased()
        s = replace(s, Re.dollars) { m in m[1].replacingOccurrences(of: ",", with: "") + " dollars" }
        s = replace(s, Re.thousands) { m in m[1] + m[2] }
        s = replace(s, Re.percent) { m in m[1] + " percent" }
        s = replace(s, Re.ordinalSuffix) { m in m[1] }
        s = replace(s, Re.dottedTime) { m in m[1] + "m" }
        s = replace(s, Re.joinedTime) { m in m[1] + " " + m[2] }
        var ws: [String] = []
        let ns = s as NSString
        for m in Re.word.matches(in: s, range: NSRange(location: 0, length: ns.length)) {
            let w = ns.substring(with: m.range).trimmingCharacters(in: CharacterSet(charactersIn: "'"))
            if !w.isEmpty { ws.append(w) }
        }
        return normalizeNumbers(ws)
    }

    static func normalizeNumbers(_ ws: [String]) -> [String] {
        var out: [String] = []
        var cur = 0, have = false
        var lastSmall: Int? = nil
        func flush() {
            if have { out.append(String(cur)) }
            cur = 0; have = false; lastSmall = nil
        }
        for (i, w) in ws.enumerated() {
            if let v = numberWords[w] {
                if have, let last = lastSmall, v >= 10 || last < 10 || last % 10 != 0 { flush() }
                cur += v; have = true; lastSmall = v
            } else if let scale = scales[w], have {
                cur *= scale
                lastSmall = nil
            } else if let v = ordinals[w] {
                flush(); out.append(String(v))
            } else if w == "and" && have && i + 1 < ws.count && numberWords[ws[i + 1]] != nil {
                continue  // "one hundred and five", but not "at ten and he"
            } else {
                flush(); out.append(w)
            }
        }
        flush()
        return out
    }

    /// Words that start a spoken correction, after `words` has run.
    static let cueWords: Set<String> = ["wait", "no", "sorry", "actually", "mean", "scratch", "rather", "make", "meant"]

    /// The reply only takes words out. After a correction cue, the corrected words may also
    /// move up to where the mistake was ("two dozen eggs, wait, make that three dozen" to
    /// "three dozen eggs").
    static func onlyDeletions(_ source: String, _ src: [String], _ out: [String]) -> Bool {
        if isSubsequence(out, of: src) { return true }
        guard let cue = src.firstIndex(where: { cueWords.contains($0) }), src.count <= 40, hasCorrectionCue(source) else {
            return false
        }
        for a in (cue + 1)..<max(cue + 1, src.count) {
            for b in (a + 1)...src.count {
                let block = Array(src[a..<b])
                let rest = Array(src[..<a]) + Array(src[b...])
                for p in 0..<a where isSubsequence(out, of: Array(rest[..<p]) + block + Array(rest[p...])) {
                    return true
                }
            }
        }
        return false
    }

    static func isSubsequence(_ small: [String], of big: [String]) -> Bool {
        var i = big.startIndex
        for w in small {
            guard let j = big[i...].firstIndex(of: w) else { return false }
            i = big.index(after: j)
        }
        return true
    }

    /// A spoken correction ("left, wait, right") can rightly remove half the words.
    static func hasCorrectionCue(_ text: String) -> Bool {
        return Re.correctionCue.firstMatch(in: text, range: NSRange(location: 0, length: (text as NSString).length)) != nil
    }

    static func count(_ needle: Character, in s: String) -> Int { s.filter { $0 == needle }.count }

    /// Regex replace where the template is a closure over the capture groups.
    static func replace(_ s: String, _ re: NSRegularExpression, _ make: ([String]) -> String) -> String {
        let ns = s as NSString
        var result = ""
        var last = 0
        for m in re.matches(in: s, range: NSRange(location: 0, length: ns.length)) {
            result += ns.substring(with: NSRange(location: last, length: m.range.location - last))
            let groups = (0..<m.numberOfRanges).map { i -> String in
                let r = m.range(at: i)
                return r.location == NSNotFound ? "" : ns.substring(with: r)
            }
            result += make(groups)
            last = m.range.location + m.range.length
        }
        result += ns.substring(from: last)
        return result
    }
}
