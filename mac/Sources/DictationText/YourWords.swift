import Foundation

/// The user's own words ("Your words"): names and terms the speech model often
/// gets nearly right. Exact "heard = written" pairs are handled by the
/// formatter's replacements; this file adds the two things a plain list can't:
///
/// - `NameFixer` corrects near-miss spellings of a listed word ("Okafore",
///   "Oka for" -> "Okafor") without touching ordinary words.
/// - `WordLearner` reads a correction the user made to a transcript and
///   suggests what to add to the list, so the list grows from use.
public enum NameFixer {
    /// Fixes near-miss spellings of `terms` in `text`. Only single-word terms of
    /// five letters or more take part, and only capitalized words in the text
    /// are changed, so "grand" never turns into "Grant". A capitalized word at
    /// the start of a sentence is left alone when it is a common English word.
    public static func fix(_ text: String, terms: [String]) -> String {
        let names = terms
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { $0.count >= 5 && !$0.contains(" ") && $0.allSatisfy { $0.isLetter || $0 == "-" || $0 == "'" } }
        if names.isEmpty { return text }
        let pieces = split(text)
        var out = ""
        var i = 0
        while i < pieces.count {
            let p = pieces[i]
            guard p.isWord else { out += p.text; i += 1; continue }
            // Two words the model split apart ("Mc Donald", "Oka for").
            if i + 2 < pieces.count, pieces[i + 1].text == " ", pieces[i + 2].isWord,
               let hit = match(p.text + pieces[i + 2].text, names: names, sentenceStart: p.sentenceStart, joined: true) {
                out += hit
                i += 3
                continue
            }
            out += match(p.text, names: names, sentenceStart: p.sentenceStart, joined: false) ?? p.text
            i += 1
        }
        return out
    }

    /// The listed name this word is a near miss of, or nil.
    static func match(_ word: String, names: [String], sentenceStart: Bool, joined: Bool) -> String? {
        guard let first = word.first, first.isUppercase else { return nil }
        var core = word
        var tail = ""
        for s in ["'s", "\u{2019}s"] where core.hasSuffix(s) && core.count > s.count + 3 {
            core = String(core.dropLast(s.count)); tail = s
        }
        let lw = core.lowercased()
        // A short word is too often a different real name ("Mike" is not "Mikel").
        guard lw.count >= (joined ? 4 : 5) else { return nil }
        if !joined && sentenceStart && CommonWords.set.contains(lw) { return nil }
        var best: (String, Int)? = nil
        for n in names {
            let ln = n.lowercased()
            if ln == lw { return joined ? n + tail : nil }
            guard ln.first == lw.first else { continue }
            let allowed = ln.count >= 8 ? 2 : 1
            guard abs(ln.count - lw.count) <= allowed else { continue }
            let d = distance(lw, ln)
            if d <= allowed, best == nil || d < best!.1 { best = (n, d) }
        }
        guard let b = best else { return nil }
        // A common word stays itself even capitalized ("Grand Canyon").
        if !joined && CommonWords.set.contains(lw) { return nil }
        return b.0 + tail
    }

    struct Piece { var text: String; var isWord: Bool; var sentenceStart: Bool }

    static func split(_ text: String) -> [Piece] {
        var out: [Piece] = []
        var cur = ""
        var inWord = false
        var start = true
        func flush() {
            guard !cur.isEmpty else { return }
            out.append(Piece(text: cur, isWord: inWord, sentenceStart: inWord && start))
            if inWord { start = false } else if cur.contains(where: { ".!?\n".contains($0) }) { start = true }
            cur = ""
        }
        for ch in text {
            let w = ch.isLetter || ((ch == "'" || ch == "\u{2019}" || ch == "-") && inWord)
            if w != inWord { flush(); inWord = w }
            cur.append(ch)
        }
        flush()
        return out
    }

    /// Edit distance between two short strings, counting a swap of two
    /// neighbouring letters as one edit ("Siobahn" is one off "Siobhan").
    static func distance(_ a: String, _ b: String) -> Int {
        let x = Array(a), y = Array(b)
        if x.isEmpty { return y.count }
        if y.isEmpty { return x.count }
        var d = [[Int]](repeating: [Int](repeating: 0, count: y.count + 1), count: x.count + 1)
        for i in 0...x.count { d[i][0] = i }
        for j in 0...y.count { d[0][j] = j }
        for i in 1...x.count {
            for j in 1...y.count {
                var v = min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + (x[i - 1] == y[j - 1] ? 0 : 1))
                if i > 1, j > 1, x[i - 1] == y[j - 2], x[i - 2] == y[j - 1] { v = min(v, d[i - 2][j - 2] + 1) }
                d[i][j] = v
            }
        }
        return d[x.count][y.count]
    }
}

public enum WordLearner {
    public struct Suggestion: Equatable {
        public var heard: String
        public var written: String
        public init(heard: String, written: String) { self.heard = heard; self.written = written }
        /// As a "Your words" line: "heard = written", or just the word when only
        /// its spelling or capitals changed.
        public var entry: String {
            heard.lowercased() == written.lowercased() ? written : "\(heard) = \(written)"
        }
    }

    /// What to add to "Your words" after the user changed `original` into
    /// `edited`: each changed span of up to three words whose new form has a
    /// name-like word (capitalized past the sentence start, or not a common
    /// word). Ordinary rewording suggests nothing. Words already in `known`
    /// (lower case) are skipped.
    public static func suggestions(original: String, edited: String, known: Set<String> = []) -> [Suggestion] {
        let a = words(original), b = words(edited)
        var out: [Suggestion] = []
        for (ra, rb) in changes(a.map { $0.lowercased() }, b.map { $0.lowercased() }) {
            let heard = a[ra], written = b[rb]
            guard !heard.isEmpty, !written.isEmpty, heard.count <= 3, written.count <= 3 else { continue }
            let w = written.joined(separator: " ")
            let h = heard.joined(separator: " ")
            guard !known.contains(w.lowercased()) else { continue }
            let nameLike = written.contains { word in
                let l = word.lowercased()
                let capitalized = word.first?.isUppercase ?? false
                return !CommonWords.set.contains(l) && (capitalized || (l.count >= 4 && word.contains(where: { $0.isUppercase })))
            }
            guard nameLike else { continue }
            let s = Suggestion(heard: h, written: w)
            if !out.contains(s) { out.append(s) }
        }
        // Only the capitals changed ("okafor" -> "Okafor"): the diff sees no change
        // in lower case, so look for those word by word.
        if a.count == b.count {
            for (x, y) in zip(a, b) where x != y && x.lowercased() == y.lowercased()
                && (y.first?.isUppercase ?? false) && !CommonWords.set.contains(y.lowercased())
                && !known.contains(y.lowercased()) {
                let s = Suggestion(heard: x, written: y)
                if !out.contains(s) { out.append(s) }
            }
        }
        return out
    }

    static func words(_ text: String) -> [String] {
        NameFixer.split(text).filter(\.isWord).map { w -> String in
            var t = w.text
            while let l = t.last, l == "'" || l == "\u{2019}" || l == "-" { t.removeLast() }
            return t
        }.filter { !$0.isEmpty }
    }

    /// Changed spans between two word lists, from their longest common subsequence.
    static func changes(_ a: [String], _ b: [String]) -> [(Range<Int>, Range<Int>)] {
        let n = a.count, m = b.count
        var lcs = [[Int]](repeating: [Int](repeating: 0, count: m + 1), count: n + 1)
        if n > 0 && m > 0 {
            for i in stride(from: n - 1, through: 0, by: -1) {
                for j in stride(from: m - 1, through: 0, by: -1) {
                    lcs[i][j] = a[i] == b[j] ? lcs[i + 1][j + 1] + 1 : max(lcs[i + 1][j], lcs[i][j + 1])
                }
            }
        }
        var out: [(Range<Int>, Range<Int>)] = []
        var i = 0, j = 0, si = 0, sj = 0
        while i < n || j < m {
            if i < n && j < m && a[i] == b[j] {
                if si < i || sj < j { out.append((si..<i, sj..<j)) }
                i += 1; j += 1; si = i; sj = j
            } else if j < m && (i == n || lcs[i][j + 1] >= lcs[i + 1][j]) {
                j += 1
            } else {
                i += 1
            }
        }
        if si < n || sj < m { out.append((si..<n, sj..<m)) }
        return out
    }
}

/// Common English words that look like names when capitalized. Kept short: it
/// only has to stop near-miss fixes and suggestions on everyday words.
enum CommonWords {
    static let set: Set<String> = Set("""
    about above after again against also always among another answer around asked away back because become \
    been before began begin being below best better between big black both bring brought build built call \
    came can't care carry case cause certain change check city clear close cold come coming could country \
    course dark days didn't different does doesn't doing done don't down during each early earth east easy \
    either else end enough even ever every eyes face fact family far father feel feet field find fine fire \
    first five food form found four free friday friend from front full game gave general give given going gone \
    good got grand grant great green ground group grow half hand hard have having head hear heard heart heavy \
    help here high hold home hope horse hour house however hundred idea important inside instead just keep kept \
    kind king knew know land large last later learn least leave left less letter life light like line list \
    little live long look made main make many mark matter maybe mean might mind miss monday money month more \
    morning most mother move much music must name near need never next night nothing notice number often once \
    only open order other over own page paper part pass past people perhaps person place plan play point power \
    press pretty probably problem program pull put question quick quite rain rather read ready real really \
    reason red remember rest right river road rock room round rule run said same saturday saw say school sea \
    second see seem seen self send sense sent set seven several shall short should show side since sing six \
    small snow some something sometimes soon sound south space speak spring stand start state still stop story \
    street strong study such summer sun sunday sure table take talk tell than thank thanks that their them \
    then there these they thing things think thirty this those though thought three through thursday time today \
    together told took town tree true try tuesday turn twenty under until upon used very voice walk want warm \
    was watch water ways wednesday week well went were west what when where which while white whole whose why \
    will wind winter with within without woman women wonder word words work world would write year yes yet \
    young your april august december february january july june march november october september may will \
    hello dear sorry please okay great happy hope love sweet honey baby buddy brother sister mom dad grandma \
    grandpa uncle aunt doctor sir madam team boss guys everyone anyone someone nobody
    """.split(whereSeparator: { $0.isWhitespace }).map(String.init))
}
