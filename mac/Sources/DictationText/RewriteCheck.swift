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
