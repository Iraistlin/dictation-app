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
    static let restartPoss: Set<String> = ["my", "your", "his", "her", "our", "their"]
    /// Verbs that start a request ("Tell, uh, ask Priya"). Leaves out words that are also calls to
    /// attention ("stop", "wait", "look", "come", "go", "see", "listen").
    static let restartVerbs: Set<String> = [
        "tell", "ask", "send", "forward", "call", "text", "email", "bring", "take", "get", "grab", "put",
        "move", "set", "check", "buy", "pick", "give", "show", "add", "book", "cancel", "find", "make",
        "remind", "write", "read", "open", "close", "turn", "pay", "order", "invite", "schedule", "drop",
    ]
    static let restartWh: Set<String> = ["what", "where", "when", "who", "why", "how", "which"]
    static let restartAux: Set<String> = [
        "did", "do", "does", "is", "are", "was", "were", "can", "could", "will", "would", "should", "has", "have",
    ]

    /// Drops the plainest false starts before anything else runs: a cut-off word said again in full
    /// ("res-, reschedule", "the stap- the stapler") and a little word swapped for another of its kind
    /// ("a, the cake", "the, my charger", "on the, under the mat"), and the swaps in `swapped`. The same as `restarts` in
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
            let skip = swapped(tokens, i, okAfter)
            if skip > 0 {
                i += skip
                continue
            }
            out.append(t)
            i += 1
        }
        return out
    }

    /// How many words to drop at `i` for a request verb, an owner or a question word swapped for
    /// another ("Tell, uh, ask Priya", "my brother's, my cousin", "Where did, when did you"), or 0.
    static func swapped(_ tokens: [Token], _ i: Int, _ okAfter: (Int) -> Bool) -> Int {
        let t = tokens[i]
        let starts = i == 0 || tokens[i - 1].suffix.contains(where: { ".?!".contains($0) })
        var nxt = i + 1
        while nxt < tokens.count && fillers.contains(tokens[nxt].key) { nxt += 1 }
        if starts, t.suffix == ",", restartVerbs.contains(t.key), nxt < tokens.count,
           restartVerbs.contains(tokens[nxt].key), tokens[nxt].key != t.key, okAfter(nxt) {
            return 1
        }
        let owner = i + 1 < tokens.count ? tokens[i + 1] : nil
        if i + 3 < tokens.count, let owner, !t.suffix.contains(","),
           restartPoss.contains(t.key) || restartFirst.contains(t.key),
           owner.suffix == ",", owner.key.hasSuffix("'s") || owner.key.hasSuffix("’s"),
           restartPoss.contains(tokens[i + 2].key), okAfter(i + 3) {
            return 2
        }
        guard starts, restartWh.contains(t.key), !t.suffix.contains(",") else { return 0 }
        var j = i + 1
        while j < min(tokens.count, i + 3) && !tokens[j].suffix.contains(",") { j += 1 }
        guard j < min(tokens.count, i + 3), j + 1 < tokens.count,
              tokens[(i + 1)...j].allSatisfy({ restartAux.contains($0.key) }),
              restartWh.contains(tokens[j + 1].key), tokens[j + 1].key != t.key else { return 0 }
        return j + 1 - i
    }
}
