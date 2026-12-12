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

    static func numbers(in s: String) -> [String] {
        guard let re = try? NSRegularExpression(pattern: "\\$?\\d+(?:[.,:]\\d+)*%?") else { return [] }
        let ns = s as NSString
        return re.matches(in: s, range: NSRange(location: 0, length: ns.length)).map { ns.substring(with: $0.range) }
    }

    private static func key(_ n: String) -> String {
        n.filter(\.isNumber)
    }
}
