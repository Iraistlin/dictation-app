import Foundation

/// The stricter word check, run after `CleanupGuard.check` passes: every run of
/// words the text model took out must be filler ("um", "you know"), a repeat
/// ("the the"), a restart after a pause ("can you, can we"), an opening that
/// trails off ("My plan was..."), or a spoken correction ("Saturday, no wait,
/// Sunday"). Any other run of words goes back in, so the model can tidy a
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

    /// "i'll" -> "i", "we're" -> "we", so a restart matches its own subject.
    static func stem(_ w: String) -> String {
        String(w.prefix { $0 != "'" && $0 != "\u{2019}" })
    }

    struct Tok {
        let w: String
        let s: Int, e: Int          // UTF-16 offsets
        let comma: Bool, trail: Bool, start: Bool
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
            return Tok(w: w, s: st, e: en,
                       comma: after.contains(",") || before.contains(",") || sub(ns, en, en + 4).contains("..."),
                       trail: sub(ns, en, en + 3) == "..." || sub(ns, en, en + 1) == "\u{2026}",
                       start: lead.isEmpty || ".!?\n".contains(lead.last!))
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
        let hasCue = ws.contains { cues1.contains($0) } || zip(ws, ws.dropFirst()).contains { cues2.contains([$0, $1]) }
        if hasCue { return !(src[a].start && ws.allSatisfy { cues1.contains($0) }) }
        return false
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
