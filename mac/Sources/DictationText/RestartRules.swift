import Foundation

extension DictationFormatter {
    static let restartFirst: Set<String> = ["the", "a", "an", "my", "your", "our", "their", "some"]
    static let restartDets: Set<String> = [
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "this", "that", "these", "those", "some",
    ]
    static let restartPreps: Set<String> = [
        "to", "of", "for", "with", "from", "about", "into", "at", "on", "in", "by", "under", "over",
        "behind", "near", "inside", "outside", "beside", "above", "below", "between", "through", "around",
    ]
    static let cutOff = try? NSRegularExpression(pattern: "^[A-Za-z]{2,8}-$")

    /// Drops the plainest false starts before anything else runs: a cut-off word said again in full
    /// ("res-, reschedule", "the stap- the stapler") and a little word swapped for another of its kind
    /// ("a, the cake", "the, my charger", "on the, under the mat"). The same as `restarts` in
    /// tools/cleanup-train/cleanup_eval.py and DictationFormatter.kt.
    static func dropRestarts(_ tokens: [Token]) -> [Token] {
        var out: [Token] = []
        var i = 0
        // the swapped-in word isn't the start of a list ("this, that, and the other")
        func okAfter(_ j: Int) -> Bool {
            j + 1 >= tokens.count || (!tokens[j].suffix.contains(",") && !["and", "or"].contains(tokens[j + 1].key))
        }
        while i < tokens.count {
            let t = tokens[i]
            let core = t.core as NSString
            if t.prefix.isEmpty, let cutOff,
               cutOff.firstMatch(in: t.core, range: NSRange(location: 0, length: core.length)) != nil {
                let frag = String(t.key.dropLast())
                let ahead = tokens[(i + 1)..<min(tokens.count, i + 3)].map(\.key)
                if ahead.contains(where: { $0.hasPrefix(frag) && $0.count > frag.count }) {
                    i += 1
                    continue
                }
            }
            if t.suffix == ",", restartFirst.contains(t.key), i + 1 < tokens.count,
               restartDets.contains(tokens[i + 1].key), tokens[i + 1].key != t.key, okAfter(i + 1) {
                i += 1
                continue
            }
            if i + 3 < tokens.count, t.suffix.isEmpty, restartPreps.contains(t.key),
               tokens[i + 1].suffix == ",", restartDets.contains(tokens[i + 1].key),
               restartPreps.contains(tokens[i + 2].key), restartDets.contains(tokens[i + 3].key), okAfter(i + 3) {
                i += 2
                continue
            }
            out.append(t)
            i += 1
        }
        return out
    }
}
