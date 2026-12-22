import Foundation

/// Turns raw speech-recognizer output into finished dictation text.
///
/// A line-for-line port of `textcore/.../DictationFormatter.kt`, the phone
/// app's rules. It runs after the model (Cohere Transcribe 2 Nano, clean mode)
/// and handles spoken commands ("new line", "period", "scratch that"), a safety
/// net for filler words and stutters, capitalization after breaks, and the
/// user's own word list. Keep the two in step: a change to one needs the same
/// change, and the same test case, in the other.
public struct DictationFormatter {

    public struct Config: Equatable {
        public var voiceCommands: Bool
        public var removeFillers: Bool
        public var removeStutters: Bool
        public var autoCapitalize: Bool
        /// The user's word list: spoken form (any case) to written form, e.g. "avicenna" to "Avicenna".
        public var replacements: [String: String]
        /// With word timings, a pause at least this long after "scratch that" confirms the command.
        public var commandPauseMs: Int64
        /// Names and terms from the word list; near-miss spellings are fixed (see NameFixer).
        public var names: [String]

        public init(
            voiceCommands: Bool = true,
            removeFillers: Bool = true,
            removeStutters: Bool = true,
            autoCapitalize: Bool = true,
            replacements: [String: String] = [:],
            commandPauseMs: Int64 = 300,
            names: [String] = []
        ) {
            self.voiceCommands = voiceCommands
            self.removeFillers = removeFillers
            self.removeStutters = removeStutters
            self.autoCapitalize = autoCapitalize
            self.replacements = replacements
            self.commandPauseMs = commandPauseMs
            self.names = names
        }
    }

    /// One recognized word, optionally with timings from the model's word-level timestamps.
    public struct Word: Equatable {
        public var text: String
        public var startMs: Int64?
        public var endMs: Int64?
        public init(_ text: String, _ startMs: Int64? = nil, _ endMs: Int64? = nil) {
            self.text = text
            self.startMs = startMs
            self.endMs = endMs
        }
    }

    public let config: Config

    public init(config: Config = Config()) {
        self.config = config
    }

    public func format(_ text: String) -> String {
        let text = config.names.isEmpty ? text : NameFixer.fix(text, terms: config.names)
        let words = text
            .split(whereSeparator: { $0.isWhitespace })
            .map { Word(String($0)) }
        return format(words: words)
    }

    public func format(words: [Word]) -> String {
        let tokens = words.map(Token.parse)
        let withWords = applyReplacements(tokens)
        let pieces = buildPieces(withWords)
        return render(pieces)
    }

    // MARK: - Tokens

    struct Token {
        var prefix: String
        var core: String
        var suffix: String
        var startMs: Int64?
        var endMs: Int64?

        var key: String {
            core.lowercased().trimmingCharacters(in: CharacterSet(charactersIn: "'’"))
        }

        static let prefixChars: Set<Character> = Set("\"“‘([¿¡")
        static let suffixChars: Set<Character> = Set(".,?!:;\"”’)]…")

        static func parse(_ w: Word) -> Token {
            let t = Array(w.text)
            var a = 0
            var b = t.count
            while a < b && prefixChars.contains(t[a]) { a += 1 }
            while b > a && suffixChars.contains(t[b - 1]) { b -= 1 }
            return Token(
                prefix: String(t[0..<a]),
                core: String(t[a..<b]),
                suffix: String(t[b...]),
                startMs: w.startMs,
                endMs: w.endMs
            )
        }
    }

    private func applyReplacements(_ tokens: [Token]) -> [Token] {
        if config.replacements.isEmpty { return tokens }
        // Longest phrase first; ties keep a stable order so results don't vary run to run.
        let rules: [([String], String)] = config.replacements
            .map { (k, v) in (k.lowercased().split(whereSeparator: { $0.isWhitespace }).map(String.init), v) }
            .sorted { ($0.0.count, $1.0.joined(separator: " ")) > ($1.0.count, $0.0.joined(separator: " ")) }
        var out: [Token] = []
        var i = 0
        while i < tokens.count {
            guard let hit = rules.first(where: { matches(tokens, i, $0.0) }) else {
                out.append(tokens[i]); i += 1; continue
            }
            let (phrase, written) = hit
            let first = tokens[i]
            let last = tokens[i + phrase.count - 1]
            out.append(Token(prefix: first.prefix, core: written, suffix: last.suffix,
                             startMs: first.startMs, endMs: last.endMs))
            i += phrase.count
        }
        return out
    }

    private func matches(_ tokens: [Token], _ at: Int, _ phrase: [String]) -> Bool {
        if phrase.isEmpty || at + phrase.count > tokens.count { return false }
        for k in phrase.indices {
            if tokens[at + k].key != phrase[k] { return false }
            // A phrase can't run across punctuation the model put inside it.
            if k < phrase.count - 1 && !tokens[at + k].suffix.isEmpty { return false }
        }
        return true
    }

    // MARK: - Pieces

    enum Piece: Equatable {
        case word(String)
        case mark(String, spoken: Bool) // attaches to the word before
        case open(String)               // attaches to the word after
        case lineBreak(Int)
        case join(String)               // no space on either side ("well-known", "and/or")
        case dash(String)               // "40–45" between numbers, "now – later" between words
    }

    /// join glues both sides, dash glues only between numbers, paren is a bare "parenthesis" that opens or closes.
    enum Kind { case newline, paragraph, mark, open, scratch, join, dash, paren }

    struct Command {
        let phrase: [String]
        let kind: Kind
        let mark: String
        /// Only a command when a later command writes this mark ("quote ... unquote").
        let needsCloser: String?
        init(_ phrase: [String], _ kind: Kind, _ mark: String = "", needsCloser: String? = nil) {
            self.phrase = phrase; self.kind = kind; self.mark = mark; self.needsCloser = needsCloser
        }
    }

    static let parens: [[String]] = ["paren", "parens", "parenthesis", "parentheses"].map { [$0] }
    static let brackets: [[String]] = ["bracket", "brackets"].flatMap { [[$0], ["square", $0]] }
    static let braces: [[String]] = ["brace", "braces"].flatMap { [[$0], ["curly", $0]] }
    static let quotes: [[String]] = ["quote", "quotes"].map { [$0] }

    /// "open paren" / "close paren" and the like, for every name of the mark.
    static func pair(_ openers: [String], _ closers: [String], _ names: [[String]], _ open: String, _ close: String) -> [Command] {
        names.flatMap { n in openers.map { Command([$0] + n, .open, open) } + closers.map { Command([$0] + n, .mark, close) } }
    }

    /// Closing marks keep a sentence end the model put after them ("close paren.").
    static let closers: Set<String> = [")", "]", "}", "”"]

    // Same order as the Kotlin list, then a stable sort by phrase length (longest first).
    static let commands: [Command] = {
        let list: [Command] = [
            Command(["new", "paragraph"], .paragraph),
            Command(["next", "paragraph"], .paragraph),
            Command(["new", "line"], .newline),
            Command(["newline"], .newline),
            Command(["next", "line"], .newline),
            Command(["scratch", "that"], .scratch),
            Command(["delete", "that"], .scratch),
            Command(["full", "stop"], .mark, "."),
            Command(["period"], .mark, "."),
            Command(["comma"], .mark, ","),
            Command(["question", "mark"], .mark, "?"),
            Command(["exclamation", "point"], .mark, "!"),
            Command(["exclamation", "mark"], .mark, "!"),
            Command(["colon"], .mark, ":"),
            Command(["semicolon"], .mark, ";"),
            Command(["semi", "colon"], .mark, ";"),
            Command(["unquote"], .mark, "”"),
            Command(["quote"], .open, "“", needsCloser: "”"),
            Command(["dash"], .dash, "–"),
            Command(["en", "dash"], .join, "–"),
            Command(["em", "dash"], .join, "—"),
            Command(["hyphen"], .join, "-"),
            Command(["slash"], .join, "/"),
            Command(["forward", "slash"], .join, "/"),
            Command(["backslash"], .join, "\\"),
            Command(["back", "slash"], .join, "\\"),
        ]
            + DictationFormatter.pair(["open", "left", "begin", "start"], ["close", "right", "end"], DictationFormatter.parens, "(", ")")
            + DictationFormatter.pair(["open", "left"], ["close", "right"], DictationFormatter.brackets, "[", "]")
            + DictationFormatter.pair(["open", "left"], ["close", "right"], DictationFormatter.braces, "{", "}")
            + DictationFormatter.pair(["open", "begin", "start"], ["close", "end"], DictationFormatter.quotes, "“", "”")
            + DictationFormatter.parens.map { Command($0, .paren) }
        return list.enumerated()
            .sorted { a, b in
                a.element.phrase.count != b.element.phrase.count
                    ? a.element.phrase.count > b.element.phrase.count
                    : a.offset < b.offset
            }
            .map { $0.element }
    }()

    /// Words that, said just before a command word, mean it is an ordinary word ("the period", "a new line").
    static let literalBefore: Set<String> = [
        "a", "an", "the", "this", "that", "these", "those", "each", "every", "one", "any", "no",
        "my", "your", "his", "her", "its", "our", "their", "grace", "trial", "waiting", "free",
        "per", "same", "first", "last", "short", "long", "sigmoid", "ascending", "descending",
    ]

    /// Words that, said just after a single command word, mean it is an ordinary word ("period of time").
    static let literalAfter: Set<String> = ["of", "in", "for", "when", "where", "is", "was", "to", "that", "and", "has", "had"]

    /// "The medieval period", "a trial period": said after these, "period" is the word.
    static let periodBefore: Set<String> = [
        "medieval", "modern", "early", "late", "later", "renaissance", "colonial", "victorian", "classical", "ancient",
        "historical", "hellenistic", "romantic", "enlightenment", "baroque", "postwar", "prewar", "interwar", "time",
        "transition", "transitional", "cooling", "probation", "probationary", "billing", "reporting", "study", "given",
        "brief", "extended", "certain", "specific", "rest", "holiday", "critical", "incubation", "initial", "final",
        "entire", "whole", "introductory", "notice", "sample", "review", "testing", "comment", "payment", "contract",
        "school", "class", "fiscal", "accounting", "election", "vacation", "two-week", "six-month", "lunch",
    ]

    /// "Period of time", "the period when": said before these, "period" is the word.
    static let periodAfter: Set<String> = [
        "of", "in", "for", "when", "where", "during", "between", "from", "was", "is", "which", "lasted", "ended",
    ]

    static let abbreviations: Set<String> = ["a.m", "p.m", "mr", "mrs", "ms", "dr", "st", "jr", "sr", "vs", "e.g", "i.e", "etc", "approx"]
    static let fillers: Set<String> = ["um", "umm", "uh", "uhh", "uhm", "er", "erm", "hmm", "mm", "mhm"]

    /// Doubled words people say on purpose ("had had", "very very"); never collapsed.
    static let keepDoubled: Set<String> = ["that", "had", "very", "really", "so", "no", "bye", "ha", "is", "do", "knock", "well"]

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

    private func buildPieces(_ tokens0: [Token]) -> [Piece] {
        let tokens = config.removeStutters ? Self.dropRestarts(tokens0) : tokens0
        var out: [Piece] = []
        var i = 0
        while i < tokens.count {
            let t = tokens[i]

            // "literal period" writes the word itself.
            if config.voiceCommands && t.key == "literal", let literal = commandAt(tokens, i + 1) {
                for k in literal.phrase.indices { emitWord(&out, tokens[i + 1 + k]) }
                i += 1 + literal.phrase.count
                continue
            }

            if config.voiceCommands, let found = commandAt(tokens, i) {
                // A bare "parenthesis" closes one that is open, or opens one that a later word closes.
                let cmd = found.kind != .paren ? found
                    : openParens(out) > 0 ? Command(found.phrase, .mark, ")")
                    : Command(found.phrase, .open, "(", needsCloser: ")")
                if isCommand(tokens, i, cmd) {
                    applyCommand(&out, cmd)
                    let end = String(tokens[i + cmd.phrase.count - 1].suffix.filter { ".?!".contains($0) })
                    if cmd.kind == .mark && Self.closers.contains(cmd.mark) && !end.isEmpty {
                        out.append(.mark(end, spoken: false))
                    }
                    i += cmd.phrase.count
                    continue
                }
            }

            if config.removeFillers && Self.fillers.contains(t.key) {
                // Keep sentence-ending punctuation the model hung on the filler ("and then um.").
                let end = String(t.suffix.filter { ".?!".contains($0) })
                if !end.isEmpty, case .word? = out.last { out.append(.mark(end, spoken: false)) }
                // "we should, um, go": the commas belonged to the filler.
                if end.isEmpty && t.suffix.contains(","), case .mark(",", spoken: false)? = out.last {
                    out.removeLast()
                }
                i += 1
                continue
            }

            if config.removeStutters && i + 1 < tokens.count {
                let n = tokens[i + 1]
                if t.suffix.isEmpty && n.prefix.isEmpty && !t.key.isEmpty &&
                    t.key == n.key && !Self.keepDoubled.contains(t.key) && commandAt(tokens, i + 1) == nil {
                    i += 1 // keep the second copy, which carries any punctuation
                    continue
                }
            }

            emitWord(&out, t)
            i += 1
        }
        return out
    }

    private func commandAt(_ tokens: [Token], _ at: Int) -> Command? {
        Self.commands.first { matches(tokens, at, $0.phrase) }
    }

    private func openParens(_ out: [Piece]) -> Int {
        var n = 0
        for p in out {
            if case .open("(") = p { n += 1 }
            if case .mark(let m, _) = p { n -= m.filter { $0 == ")" }.count }
        }
        return n
    }

    /// Whether a command after `from` writes `mark` (a bare "parenthesis" counts as a closing one).
    private func closedLater(_ tokens: [Token], _ from: Int, _ mark: String) -> Bool {
        (from..<max(from, tokens.count)).contains { j in
            guard let c = commandAt(tokens, j) else { return false }
            return (c.kind == .mark && c.mark == mark) || (mark == ")" && c.kind == .paren)
        }
    }

    private func isCommand(_ tokens: [Token], _ at: Int, _ cmd: Command) -> Bool {
        let before: Token? = at > 0 ? tokens[at - 1] : nil
        let afterIndex = at + cmd.phrase.count
        let after: Token? = afterIndex < tokens.count ? tokens[afterIndex] : nil
        let last = tokens[afterIndex - 1]

        if cmd.kind == .scratch {
            // "scratch that itch" is not a command; "scratch that." / end of input / new sentence / a pause is.
            guard let after = after else { return true }
            if !last.suffix.isEmpty { return true }
            if after.core.first?.isUppercase == true { return true }
            if let s = after.startMs, let e = last.endMs { return s - e >= config.commandPauseMs }
            return false
        }

        if let closer = cmd.needsCloser, !closedLater(tokens, afterIndex, closer) { return false }

        // A command word that ends the dictation is almost always meant as a command.
        guard let after = after else { return true }
        if let before = before, before.suffix.isEmpty,
           Self.literalBefore.contains(before.key) || (cmd.phrase == ["period"] && Self.periodBefore.contains(before.key)) {
            return false
        }
        if cmd.phrase.count == 1 && last.suffix.isEmpty {
            // The model starting a new sentence right after the word means it was said as a command.
            if after.core.first?.isUppercase == true && after.key != "i" { return true }
            let words: Set<String> = cmd.phrase == ["period"] ? Self.periodAfter
                : (cmd.mark == "," || Self.closers.contains(cmd.mark)) ? [] // "comma and", "unquote to": always commands
                : Self.literalAfter
            if words.contains(after.key) { return false }
        }
        return true
    }

    private func applyCommand(_ out: inout [Piece], _ cmd: Command) {
        switch cmd.kind {
        case .mark:
            // A spoken mark replaces whatever punctuation the model guessed at that spot.
            while case .mark(_, spoken: false)? = out.last { out.removeLast() }
            out.append(.mark(cmd.mark, spoken: true))
        case .open:
            out.append(.open(cmd.mark))
        case .join, .dash:
            while case .mark(_, spoken: false)? = out.last { out.removeLast() }
            out.append(cmd.kind == .join ? .join(cmd.mark) : .dash(cmd.mark))
        case .paren:
            break // resolved to .open or .mark in buildPieces
        case .newline, .paragraph:
            // Drop a comma or semicolon the model guessed before the break; keep real sentence ends.
            while case .mark(let m, spoken: false)? = out.last, !m.contains(where: { ".?!".contains($0) }) {
                out.removeLast()
            }
            while case .lineBreak? = out.last { out.removeLast() }
            out.append(.lineBreak(cmd.kind == .paragraph ? 2 : 1))
        case .scratch:
            scratch(&out)
        }
    }

    /// Deletes the sentence or line being dictated (or, if it just ended, the last one).
    private func scratch(_ out: inout [Piece]) {
        var j = out.count - 1
        if j >= 0 && isSentenceEnd(out[j]) { j -= 1 }
        while j >= 0 && !isSentenceEnd(out[j]) && !isBreak(out[j]) { j -= 1 }
        out.removeSubrange((j + 1)..<out.count)
    }

    private func isSentenceEnd(_ p: Piece) -> Bool {
        if case .mark(let m, _) = p { return m.contains(where: { ".?!".contains($0) }) }
        return false
    }

    private func isBreak(_ p: Piece) -> Bool {
        if case .lineBreak = p { return true }
        return false
    }

    private func emitWord(_ out: inout [Piece], _ t: Token) {
        for c in t.prefix { out.append(.open(String(c))) }
        if !t.core.isEmpty { out.append(.word(t.core)) }
        if !t.suffix.isEmpty { out.append(.mark(t.suffix, spoken: false)) }
    }

    // MARK: - Render

    private func render(_ pieces: [Piece]) -> String {
        var sb = ""
        var capNext = config.autoCapitalize
        var glueNext = true // no space before the very first word
        var lastWord = ""
        for (n, p) in pieces.enumerated() {
            switch p {
            case .word(let text):
                lastWord = text.lowercased()
                if !glueNext { sb.append(" ") }
                var w = text
                if config.autoCapitalize && w == "i" { w = "I" }
                if capNext, let f = w.first { w = String(f).uppercased() + w.dropFirst() }
                sb.append(w)
                capNext = false
                glueNext = false
            case .mark(let m, _):
                sb.append(m)
                // "4 p.m. at the cafe": a period after an abbreviation doesn't end the sentence.
                let afterAbbreviation = m == "." && Self.abbreviations.contains(lastWord)
                if config.autoCapitalize && !afterAbbreviation && m.contains(where: { ".?!".contains($0) }) { capNext = true }
                glueNext = false
            case .open(let m):
                if !glueNext { sb.append(" ") }
                sb.append(m)
                glueNext = true
            case .join(let m):
                sb.append(m)
                glueNext = true
            case .dash(let m):
                var between = false
                if n + 1 < pieces.count, case .word(let next) = pieces[n + 1] {
                    between = sb.last?.isNumber == true && next.first?.isNumber == true
                }
                if !between && !sb.isEmpty { sb.append(" ") }
                sb.append(m)
                glueNext = between
            case .lineBreak(let lines):
                while sb.last == " " { sb.removeLast() }
                sb.append(String(repeating: "\n", count: lines))
                glueNext = true
                if config.autoCapitalize { capNext = true }
            }
        }
        while sb.last == " " { sb.removeLast() }
        return sb
    }
}
