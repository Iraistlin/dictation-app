import Foundation

/// A quick look at a rewrite before it replaces the user's text: numbers that
/// were in the dictation but are gone from the rewrite. Shown as "check these",
/// never fixed silently, since a summary may drop a number on purpose.
public enum RewriteCheck {
    /// Numbers in `source` (digits, with any , . : % $ inside) that `output` lacks,
    /// in the order they first appear. "4:30" and "4.30" count as the same number.
    public static func missingNumbers(source: String, output: String) -> [String] {
        let have = Set(numbers(in: output).map(key))
        var seen = Set<String>()
        var out: [String] = []
        for n in numbers(in: source) where !have.contains(key(n)) && seen.insert(key(n)).inserted {
            out.append(n)
        }
        return out
    }

    /// What's wrong with a rewrite that a second try could fix: the wrong
    /// length or shape for its task, or a number from the dictation that's
    /// gone (a summary may leave numbers out). Nil when it looks right.
    /// tools/cleanup-train/rewrite_eval.py has the same check, so the scores
    /// it reports with --retry are what the app does.
    public static func problem(task: String, source: String, output: String) -> String? {
        let sw = words(source), ow = words(output)
        if ow == 0 { return "empty" }
        switch task {
        case "keypoints":
            let lines = output.split(separator: "\n").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
            if lines.count < 2 || !lines.allSatisfy({ $0.hasPrefix("- ") || $0.hasPrefix("• ") || $0.hasPrefix("* ") }) {
                return "not a list"
            }
        case "summary":
            if sentences(output) > 2 || Double(ow) > max(25, 0.6 * Double(sw)) { return "too long" }
        case "short":
            if Double(ow) > 0.8 * Double(sw) { return "not shorter" }
        case "long":
            if Double(ow) < 1.1 * Double(sw) { return "not longer" }
        case "formal", "rephrase", "friendly", "casual":
            if Double(ow) < 0.5 * Double(sw) || Double(ow) > 1.8 * Double(sw) { return "length off" }
        default:
            break
        }
        if task != "summary", !missingNumbers(source: source, output: output).isEmpty { return "lost numbers" }
        return nil
    }

    /// The request for the one retry (run as an "Ask for an edit" on the
    /// original text), from tools/cleanup-train/retry.json.
    public static func retryRequest(task: String, source: String, output: String) -> String? {
        guard let base = retry[task] else { return nil }
        let missing = missingNumbers(source: source, output: output)
        return missing.isEmpty ? base : "\(base) \(retry["keep"]!) \(missing.joined(separator: ", "))."
    }

    /// Words that are capitalized for reasons other than being a name, as in
    /// tools/cleanup-train/facts.py.
    static let commonCaps: Set<String> = [
        "i", "i'm", "i'll", "i'd", "i've", "the", "a", "an", "we", "you", "he", "she", "they", "it",
        "this", "that", "please", "thanks", "thank", "hi", "hello", "hey", "dear", "also", "and", "but",
        "so", "if", "my", "our", "your", "next", "in", "on", "at", "for", "to", "with", "as", "after",
        "before", "once", "when", "otherwise", "best", "regards", "sincerely", "key", "points", "summary",
        "could", "can", "would", "will", "let", "let's", "there", "here", "what", "how", "is", "are",
        "do", "did", "please,", "kind", "warm", "unfortunately", "additionally", "however", "first",
        "second", "third", "finally", "then", "note", "action", "items", "decision", "decisions",
        "am", "pm", "a.m", "p.m", "ok", "okay", "dr", "mr", "ms", "mrs", "aunt", "uncle",
    ]

    /// Names in `text`, lowercased: capitalized words that don't just start a
    /// sentence or line (facts.names).
    public static func names(_ text: String) -> Set<String> {
        var out = Set<String>()
        for line in text.components(separatedBy: "\n") {
            var start = true
            var prev = ""
            for t in matches(#"[A-Za-z][A-Za-z'-]*|[.!?:]|\d+(?:\.\d+)?"#, in: line) {
                if [".", "!", "?", ":"].contains(t) {
                    if !(t == "." && ["dr", "mr", "ms", "mrs", "st", "jr"].contains(prev.lowercased())) { start = true }
                    prev = t
                    continue
                }
                prev = t
                guard let first = t.first else { continue }
                if first.isNumber {
                    start = false
                    continue
                }
                if first.isUppercase, !start, t.count > 1, !commonCaps.contains(t.lowercased()) {
                    out.insert(dropPossessive(t.lowercased()))
                }
                start = false
            }
        }
        return out
    }

    /// What to add to the summary instruction for a second try, or nil: the
    /// names and dates the summary left out, and a reminder to keep it short
    /// when it ran long. The same as hint() in tools/cleanup-train/rewrite_eval.py.
    public static func summaryHint(source: String, output: String) -> String? {
        var asks: [String] = []
        let lost = Set(names(source).filter { !mentions($0, in: output) })
        if !lost.isEmpty {
            var shown: [String] = []
            for run in matches(#"[A-Z][\w'-]*(?: [A-Z][\w'-]*)*"#, in: source) {
                var words = run.split(separator: " ").map { dropPossessive(String($0)) }
                while let w = words.first, !lost.contains(w.lowercased()) { words.removeFirst() }
                while let w = words.last, !lost.contains(w.lowercased()) { words.removeLast() }
                let name = words.joined(separator: " ")
                if !name.isEmpty, !shown.contains(name) { shown.append(name) }
            }
            asks.append("Be sure to mention \(shown.joined(separator: ", ")).")
        }
        if problem(task: "summary", source: source, output: output) != nil { asks.append("Use one or two short sentences.") }
        return asks.isEmpty ? nil : asks.joined(separator: " ")
    }

    /// How many things are wrong with a summary, to pick the better of two
    /// tries: a new number or name, most of the names gone, or too long
    /// (facts.check and facts.shape).
    public static func summaryFaults(source: String, output: String) -> Int {
        let sn = Set(numbers(in: source).map(key))
        let sa = names(source)
        var n = 0
        if numbers(in: output).contains(where: { !sn.contains(key($0)) }) { n += 1 }
        if names(output).contains(where: { !sa.contains($0) && !mentions($0, in: source) }) { n += 1 }
        if sa.count >= 2, Double(sa.filter { !mentions($0, in: output) }.count) > Double(sa.count) / 2 { n += 1 }
        if problem(task: "summary", source: source, output: output) != nil { n += 1 }
        return n
    }

    static func mentions(_ name: String, in text: String) -> Bool {
        let pattern = "\\b" + NSRegularExpression.escapedPattern(for: name) + "\\b"
        guard let re = try? NSRegularExpression(pattern: pattern) else { return false }
        let t = text.lowercased()
        return re.firstMatch(in: t, range: NSRange(location: 0, length: (t as NSString).length)) != nil
    }

    static func dropPossessive(_ w: String) -> String {
        w.hasSuffix("'s") ? String(w.dropLast(2)) : w
    }

    static func matches(_ pattern: String, in s: String) -> [String] {
        guard let re = try? NSRegularExpression(pattern: pattern) else { return [] }
        let ns = s as NSString
        return re.matches(in: s, range: NSRange(location: 0, length: ns.length)).map { ns.substring(with: $0.range) }
    }

    public static let retry: [String: String] = [
        "summary": "Summarize this in one or two short sentences.",
        "keypoints": "Turn this into a short list of key points, one point per line, each line starting with \"- \".",
        "short": "Make this much shorter, about half as long.",
        "long": "Make this longer and fuller, in complete sentences, without adding new facts.",
        "formal": "Rewrite this in a formal, professional tone, about the same length.",
        "rephrase": "Rewrite this so it reads clearly and naturally, about the same length.",
        "friendly": "Rewrite this in a warmer, friendlier tone, about the same length.",
        "casual": "Rewrite this in a relaxed, casual tone, about the same length.",
        "keep": "Keep these exactly:",
    ]

    static func words(_ s: String) -> Int {
        s.split(whereSeparator: { $0.isWhitespace }).count
    }

    /// Sentence ends, not counting the dots in a.m., Dr. and the like.
    static func sentences(_ s: String) -> Int {
        var t = s.trimmingCharacters(in: .whitespacesAndNewlines)
        if let re = try? NSRegularExpression(pattern: "\\b(a\\.m|p\\.m|dr|mr|ms|mrs|st|jr|e\\.g|i\\.e|etc)\\.", options: .caseInsensitive) {
            t = re.stringByReplacingMatches(in: t, range: NSRange(location: 0, length: (t as NSString).length), withTemplate: "x")
        }
        guard let end = try? NSRegularExpression(pattern: "[.!?](\\s|$)") else { return 0 }
        return end.numberOfMatches(in: t, range: NSRange(location: 0, length: (t as NSString).length))
    }

    static func numbers(in s: String) -> [String] {
        guard let re = try? NSRegularExpression(pattern: "\\$?\\d+(?:[.,:]\\d+)*%?") else { return [] }
        let ns = s as NSString
        return re.matches(in: s, range: NSRange(location: 0, length: ns.length)).map { ns.substring(with: $0.range) }
    }

    private static func key(_ n: String) -> String {
        n.filter(\.isNumber)
    }
}
