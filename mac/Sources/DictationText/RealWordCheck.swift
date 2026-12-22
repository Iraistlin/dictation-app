import Foundation

/// The stricter word check, run after `CleanupGuard.check` passes: every run of
/// words the text model took out must be filler ("um", "you know"), a repeat
/// ("the the"), a restart after a pause ("can you, can we"), an opening that
/// trails off ("My plan was..."), a phrase dropped part-way and started over
/// ("I was thinking we could, let's ...", "res-, reschedule"), or a spoken
/// correction ("Saturday, no wait, Sunday"). Any other run of words goes back in, so the model can tidy a
/// sentence but can't drop real words like "We could" or "like the old one".
///
/// A port of tools/cleanup-train/strict_guard.py, the reference; the phone's
/// RealWordCheck.kt is the same. testdata/strict-guard-cases.txt holds the
/// shared cases all three must pass.
public enum RealWordCheck {

    static let fill1: Set<String> = [
        "um", "umm", "uh", "uhh", "uhm", "er", "erm", "hmm", "mm", "mhm", "ah", "oh", "so", "well",
        "basically", "literally", "actually", "okay", "ok", "anyway", "yeah", "right", "just",
    ]
    static let fill2: Set<[String]> = [["you", "know"], ["i", "mean"], ["kind", "of"], ["sort", "of"], ["you", "see"]]
    static let cues1: Set<String> = ["no", "wait", "sorry", "actually", "oops", "rather", "nope"]
    static let cues2: Set<[String]> = [["i", "mean"], ["scratch", "that"], ["make", "that"], ["i", "meant"], ["no", "wait"]]
    static let likeNext: Set<String> = [
        "so", "a", "an", "half", "totally", "really", "just", "maybe", "about", "literally", "all",
        "super", "way", "seriously", "almost", "every", "everyone", "everything", "forever",
        "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve",
        "fifteen", "twenty", "thirty", "forty", "fifty", "sixty", "seventy", "eighty", "ninety", "hundred",
        "thousand", "million", "couple", "few", "several", "dozen", "once", "twice",
    ]

    // Small words come back in any sentence, so they don't show a restart.
    static let small: Set<String> = ["to", "the", "a", "an", "of", "and", "or", "in", "on", "at", "for", "with"]

    // Words a finished phrase can't end on: a phrase that stops on one of them and is
    // followed by a pause was dropped part-way ("I was thinking we could, let's ...").
    static let dangle: Set<String> = [
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "its", "this", "that", "some",
        "to", "of", "for", "with", "from", "about", "into", "at", "on", "in", "by", "and", "or", "but",
        "if", "whether", "because", "so", "when", "where", "what", "how", "why", "who", "which",
        "i", "we", "he", "she", "they", "is", "are", "was", "were", "be", "am",
        "can", "could", "should", "would", "will", "might", "must", "do", "does", "did",
        "have", "has", "had", "gonna", "wanna", "gotta", "there's", "it's", "i'm", "we're", "you're",
        "let's", "probably", "need", "needs", "want", "wants", "wanted", "going", "trying", "just", "maybe", "other",
    ]
    // Words a new phrase starts with: the restart after a dropped opening begins with one.
    static let starters: Set<String> = Set([
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "this", "that", "these", "those",
        "i", "we", "he", "she", "they", "is", "are", "was", "were", "can", "could", "should",
        "would", "will", "do", "does", "did", "have", "has", "let's", "lets", "what", "why", "how", "when",
        "where", "who", "which", "there", "there's", "it's", "i'm", "we're", "you're", "they're", "i'll",
        "we'll", "i've", "we've", "i'd", "maybe", "so", "and", "but", "then",
        // a request started over: "Can we, let's ask ..."
        "tell", "ask", "remind", "grab", "send", "call", "put", "take", "bring", "pick", "check",
        "make", "get", "go", "give", "text", "email",
    ]).union(verbs)
    // A request's verb said, dropped and replaced: "Tell, uh, ask Priya ...".
    static let verbs: Set<String> = [
        "tell", "ask", "remind", "grab", "send", "call", "put", "take", "bring", "pick", "check", "make", "get",
        "give", "text", "email", "forward", "buy", "order", "book", "move", "set", "pay", "show", "find", "leave",
    ]
    // A bare verb after one of these goes on with the phrase ("we should, leave" is one phrase).
    static let leadsToVerb: Set<String> = [
        "can", "could", "should", "would", "will", "might", "must", "to", "gonna", "wanna", "gotta", "need",
        "needs", "want", "wants", "wanted", "going", "trying", "let's", "do", "does", "did", "just", "maybe", "probably",
    ]
    static let starterStems: Set<String> = starters.union(starters.map { String($0.prefix { $0 != "'" }) })
    // "The thing is, ..." opens a real sentence: never a false start.
    static let openers: Set<String> = [
        "thing", "problem", "point", "truth", "issue", "question", "idea", "reason", "fact", "catch",
        "plan", "deal", "news", "trick", "goal", "worry", "hope", "answer", "difference", "good", "bad",
    ]
    static let dets: Set<String> = [
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "its", "this", "that", "these", "those", "some",
    ]
    static let preps: Set<String> = [
        "to", "of", "for", "with", "from", "about", "into", "at", "on", "in", "by", "under", "over", "behind", "near",
        "inside", "outside", "beside", "above", "below", "between", "through", "around", "onto", "toward", "towards",
    ]
    static func kind(_ w: String) -> String? { dets.contains(w) ? "det" : preps.contains(w) ? "prep" : nil }
    static let pause: Set<String> = ["uh", "um", "umm", "uhm", "er", "okay", "ok", "wait", "so"]
    static let hesitate: Set<String> = ["uh", "um", "umm", "uhm", "er"]
    static let subjects: Set<String> = ["i", "we", "he", "she", "they", "you"]
    static let questionOpeners: Set<String> = [
        "do", "does", "did", "have", "has", "can", "could", "would", "should", "will", "is", "are", "was",
        "were", "what", "how", "why", "where", "when", "who", "which",
    ]

    /// "i'll" -> "i", "we're" -> "we", so a restart matches its own subject.
    static func stem(_ w: String) -> String {
        String(w.prefix { $0 != "'" && $0 != "\u{2019}" })
    }

    struct Tok {
        let w: String
        let s: Int, e: Int          // UTF-16 offsets
        let comma: Bool, trail: Bool, start: Bool
        /// a comma, trail-off or dash right after the word; it ends in "-" (a cut-off word); it has a capital
        let commaAfter: Bool, cut: Bool, cap: Bool
    }

    static let tokRe = try? NSRegularExpression(pattern: "[A-Za-z0-9']+")

    static func sub(_ ns: NSString, _ from: Int, _ to: Int) -> String {
        let a = max(0, min(from, ns.length)), b = max(a, min(to, ns.length))
        return ns.substring(with: NSRange(location: a, length: b - a))
    }

    static func toks(_ s: String) -> [Tok] {
        let ns = s as NSString
        guard let tokRe else { return [] }
        return tokRe.matches(in: s, range: NSRange(location: 0, length: ns.length)).compactMap { m in
            let w = ns.substring(with: m.range).lowercased().trimmingCharacters(in: CharacterSet(charactersIn: "'"))
            if w.isEmpty { return nil }
            let st = m.range.location, en = st + m.range.length
            let after = sub(ns, en, en + 2), before = sub(ns, st - 2, st)
            var lead = sub(ns, 0, st)
            while let c = lead.last, c == " " || c == "\t" { lead.removeLast() }
            let dash = [" - ", " \u{2013} ", " \u{2014} "].contains(sub(ns, en, en + 3))
            let afterDash = sub(ns, en + 1, en + 2)
            let word = ns.substring(with: m.range)
            return Tok(w: w, s: st, e: en,
                       comma: after.contains(",") || before.contains(",") || sub(ns, en, en + 4).contains("..."),
                       trail: sub(ns, en, en + 3) == "..." || sub(ns, en, en + 1) == "\u{2026}",
                       start: lead.isEmpty || ".!?\n".contains(lead.last!),
                       commaAfter: after.contains(",") || sub(ns, en, en + 4).contains("...") || dash,
                       cut: sub(ns, en, en + 1) == "-" && !(afterDash.first.map { $0.isLetter || $0.isNumber } ?? false),
                       cap: word.first?.isUppercase ?? false)
        }
    }

    /// Kept source indices for each reply word, matching from the end or the start; nil if not a subsequence.
    static func align(_ src: [Tok], _ out: [Tok], fromEnd: Bool) -> [Int]? {
        if fromEnd {
            guard let r = align(Array(src.reversed()), Array(out.reversed()), fromEnd: false) else { return nil }
            return r.reversed().map { src.count - 1 - $0 }
        }
        var kept: [Int] = [], i = 0
        for t in out {
            while i < src.count && src[i].w != t.w { i += 1 }
            if i == src.count { return nil }
            kept.append(i); i += 1
        }
        return kept
    }

    static func allFiller(_ ws: [String], _ span: [Tok], next: String?, atStart: Bool) -> Bool {
        var i = 0
        while i < ws.count {
            if i + 1 < ws.count, fill2.contains([ws[i], ws[i + 1]]), !(atStart && i == 0) || span[i + 1].comma {
                i += 2; continue
            }
            let w = ws[i]
            if fill1.contains(w) || (w.count == 1 && w != "a" && w != "i") { i += 1; continue }
            if w == "like" {
                let nxt = i + 1 < ws.count ? ws[i + 1] : next
                if span[i].comma || (atStart && i == 0)
                    || (nxt.map { likeNext.contains($0) || $0.allSatisfy { c in c.isASCII && c.isNumber } } ?? false) {
                    i += 1; continue
                }
            }
            return false
        }
        return true
    }

    /// May the words src[a..<b] be taken out?
    static func spanOk(_ src: [Tok], _ a: Int, _ b: Int) -> Bool {
        let span = Array(src[a..<b])
        let ws = span.map(\.w)
        let next: String? = b < src.count ? src[b].w : nil
        if allFiller(ws, span, next: next, atStart: a == 0) { return true }
        let n = ws.count
        let before = src[max(0, a - n)..<a].map(\.w)
        let after = src[b..<min(src.count, b + n)].map(\.w)
        if ws == before || ws == after { return true }
        // A restart after a pause ("can you, can we", "I'll, I can", "when does, what time does"):
        // the span's first or last word comes back in the next few words.
        if b < src.count, n <= 4, src[b - 1].comma {
            let ahead = Set(src[b..<min(src.count, b + 4)].map { stem($0.w) }).subtracting(small)
            if ahead.contains(stem(ws[0])) || ahead.contains(stem(ws[n - 1])) { return true }
        }
        if src[a].start && src[b - 1].trail && n <= 5 { return true }
        if falseStart(src, a, b, ws) { return true }
        let hasCue = ws.contains { cues1.contains($0) } || zip(ws, ws.dropFirst()).contains { cues2.contains([$0, $1]) }
        if hasCue { return !(src[a].start && ws.allSatisfy { cues1.contains($0) }) }
        return false
    }

    /// A pause after src[b - 1]: a comma, a trail-off, or a filler word next.
    static func paused(_ src: [Tok], _ b: Int) -> Bool {
        if src[b - 1].commaAfter || src[b - 1].trail { return true }
        return b < src.count && (hesitate.contains(src[b].w) || pause.contains(src[b].w) && src[b].commaAfter)
    }

    /// A phrase dropped part-way and started over.
    static func falseStart(_ src: [Tok], _ a: Int, _ b0: Int, _ ws0: [String]) -> Bool {
        var b = b0, ws = ws0
        if b >= src.count { return false }
        let start = src[a].start
        var lead = 0
        while lead < ws.count - 1 && (pause.contains(ws[lead]) || ["and", "but", "then"].contains(ws[lead])) {
            lead += 1   // "Um, my brother's, ..."
        }
        // "was, okay, the budget": the pause words go with the dropped phrase
        while ws.count > lead + 1 && (pause.contains(ws[ws.count - 1]) || ["mean", "know"].contains(ws[ws.count - 1])) {
            let two = ["mean", "know"].contains(ws[ws.count - 1]) && ws.count > lead + 2
                && ["i", "you"].contains(ws[ws.count - 2])
            let k = two ? 2 : 1
            if !src[b - 1 - k].commaAfter { break }
            ws.removeLast(k)
            b -= k
        }
        ws = Array(ws[lead...])
        let n = ws.count
        var j = b   // past the pause words to where the new phrase starts
        while j < src.count - 1 {
            if pause.contains(src[j].w) {
                j += 1
            } else if j + 2 < src.count, [["you", "know"], ["i", "mean"]].contains([src[j].w, src[j + 1].w]) {
                j += 2
            } else {
                break
            }
        }
        let nxt = src[j].w
        if src[j..<min(src.count, j + n)].map(\.w) == ws { return true }   // "The deadline, uh, so the deadline moved"
        // a cut-off word: "res-, reschedule", "the stap- the stapler"
        if n <= 2 && src[b - 1].cut && src[b..<min(src.count, b + 3)].contains(where: { $0.w.hasPrefix(ws[n - 1]) }) {
            return true
        }
        if start && n == 1 && verbs.contains(ws[0]) && verbs.contains(nxt) && nxt != ws[0] && paused(src, b) {
            return true   // "Tell, uh, ask Priya if she still has the projector"
        }
        if !paused(src, b) {
            // no pause: an opening that stops on a linking verb and whose subject comes back later
            // ("The kids are my sister is picking up the kids today")
            let content = ws.filter { !dangle.contains($0) && $0.count > 2 }
            let later = Set(src[b...].map(\.w))
            if start && n >= 2 && n <= 4 && ["is", "are", "was", "were"].contains(ws[n - 1]) && !content.isEmpty
                && content.allSatisfy({ later.contains($0) }) {
                return true
            }
            // no pause: only a sentence opening that the next word starts over ("I was gonna I'll ...")
            return start && n <= 4 && subjects.contains(stem(ws[0])) && stem(ws[0]) == stem(nxt)
                && dangle.contains(ws[n - 1]) && nxt != ws[n - 1]
        }
        if verbs.contains(nxt) && leadsToVerb.contains(ws[n - 1]) { return false }   // "We should, you know, leave ..."
        let newPhrase = starterStems.contains(stem(nxt)) || (src[j].cap && nxt != "i")
        if start && n <= 3 && questionOpeners.contains(ws[0]) && newPhrase { return true }   // "Can you water, we ..."
        if !dangle.contains(ws[n - 1]) && !(ws[n - 1].hasSuffix("'s") && kind(nxt) == "det") { return false }
        if n >= 2 && ["is", "was"].contains(ws[n - 1]) && openers.contains(ws[n - 2]) { return false }
        if start { return n <= 10 && newPhrase }   // "Do you know if, is the garage open"
        // mid-sentence: the restart begins with the same word or one of its kind ("to the, to their", "the, my")
        return n <= 3 && (ws[0] == nxt || (kind(nxt) != nil && (kind(nxt) == kind(ws[0]) || kind(nxt) == kind(ws[n - 1]))))
    }

    static func badSpans(_ src: [Tok], _ kept: [Int]) -> [(Int, Int)] {
        let ks = Set(kept)
        var bad: [(Int, Int)] = [], i = 0
        while i < src.count {
            if ks.contains(i) { i += 1; continue }
            var j = i
            while j < src.count && !ks.contains(j) { j += 1 }
            if !spanOk(src, i, j) { bad.append((i, j)) }
            i = j
        }
        return bad
    }

    static let fillerInPiece = try? NSRegularExpression(pattern: #",?\s*\b(you know|um|uh|uhm|er)\b,?"#, options: [.caseInsensitive])
    static let loneI = try? NSRegularExpression(pattern: #"\bi\b"#)
    static let endPunct = try? NSRegularExpression(pattern: #"[.!?]*\s*$"#)

    /// True when every cut `reply` makes from `source` is one this check allows.
    public static func accepts(source: String, reply: String) -> Bool {
        let src = toks(source), out = toks(reply)
        var kept: [[Int]] = []
        for fromEnd in [true, false] {
            guard let k = align(src, out, fromEnd: fromEnd) else { return false }
            kept.append(k)
        }
        return kept.contains { badSpans(src, $0).isEmpty }
    }

    /// `reply` with any wrongly taken-out words put back; unchanged when every cut is allowed.
    public static func apply(source: String, reply: String) -> String {
        let src = toks(source), out = toks(reply)
        guard let fillerInPiece, let loneI, let endPunct else { return reply }
        var best: ([Int], [(Int, Int)])?
        for fromEnd in [true, false] {
            guard let kept = align(src, out, fromEnd: fromEnd) else { return reply }
            let bad = badSpans(src, kept)
            if best == nil || bad.count < best!.1.count { best = (kept, bad) }
        }
        let (kept, bad) = best!
        if bad.isEmpty { return reply }
        var pos: [Int: Int] = [:]
        for (o, k) in kept.enumerated() { pos[k] = o }
        let sns = source as NSString
        var res = reply as NSString
        for (a, b) in bad.sorted(by: { $0.0 > $1.0 }) {
            let end = src[b - 1].e
            let comma = end < sns.length && ",;:".contains(sub(sns, end, end + 1))
            let whole = sub(sns, src[a].s, end + (comma ? 1 : 0))
            var piece = fillerInPiece.stringByReplacingMatches(
                in: whole, range: NSRange(location: 0, length: (whole as NSString).length), withTemplate: "")
                .trimmingCharacters(in: CharacterSet(charactersIn: " "))
            if piece.isEmpty { piece = whole }
            if piece.hasPrefix(",") { piece = String(piece.dropFirst()).trimmingCharacters(in: .whitespacesAndNewlines) }
            let pieceRange = NSRange(location: 0, length: (piece as NSString).length)
            piece = loneI.stringByReplacingMatches(in: piece, range: pieceRange, withTemplate: "I")
            if b < src.count, let o = pos[b] {
                let t = out[o]
                var nxt = sub(res, t.s, t.e)
                let srcNext = sub(sns, src[b].s, src[b].e)
                var prev = sub(res, 0, t.s)
                while let c = prev.last, c == " " || c == "\t" { prev.removeLast() }
                if prev.isEmpty || ".!?\n".contains(prev.last!) {
                    piece = piece.prefix(1).uppercased() + piece.dropFirst()
                    if srcNext.first?.isLowercase == true, nxt.first?.isUppercase == true, nxt.lowercased() != "i" {
                        nxt = nxt.prefix(1).lowercased() + nxt.dropFirst()
                    }
                }
                res = (sub(res, 0, t.s) + piece + " " + nxt + sub(res, t.e, res.length)) as NSString
            } else {
                let m = endPunct.firstMatch(in: res as String, range: NSRange(location: 0, length: res.length))
                let at = m?.range.location ?? res.length
                res = (sub(res, 0, at) + " " + piece + sub(res, at, res.length)) as NSString
            }
        }
        return res as String
    }
}
