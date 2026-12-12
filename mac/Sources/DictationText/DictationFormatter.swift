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
    }

    enum Kind { case newline, paragraph, mark, open, scratch }

    struct Command {
        let phrase: [String]
        let kind: Kind
        let mark: String
        init(_ phrase: [String], _ kind: Kind, _ mark: String = "") {
            self.phrase = phrase; self.kind = kind; self.mark = mark
        }
    }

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
            Command(["open", "quote"], .open, "“"),
            Command(["close", "quote"], .mark, "”"),
            Command(["end", "quote"], .mark, "”"),
            Command(["unquote"], .mark, "”"),
            Command(["open", "paren"], .open, "("),
            Command(["open", "parenthesis"], .open, "("),
            Command(["close", "paren"], .mark, ")"),
            Command(["close", "parenthesis"], .mark, ")"),
        ]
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

    static let abbreviations: Set<String> = ["a.m", "p.m", "mr", "mrs", "ms", "dr", "st", "jr", "sr", "vs", "e.g", "i.e", "etc", "approx"]
    static let fillers: Set<String> = ["um", "umm", "uh", "uhh", "uhm", "er", "erm", "hmm", "mm", "mhm"]

    /// Doubled words people say on purpose ("had had", "very very"); never collapsed.
    static let keepDoubled: Set<String> = ["that", "had", "very", "really", "so", "no", "bye", "ha", "is", "do", "knock", "well"]

    private func buildPieces(_ tokens: [Token]) -> [Piece] {
        var out: [Piece] = []
        var i = 0
        while i < tokens.count {
            let t = tokens[i]

            // "literal period" writes the word itself.
            if config.voiceCommands && t.key == "literal" && i + 1 < tokens.count,
               let cmd = commandAt(tokens, i + 1) {
                for k in 0..<cmd.phrase.count { emitWord(&out, tokens[i + 1 + k]) }
                i += 1 + cmd.phrase.count
                continue
            }

            if config.voiceCommands, let cmd = commandAt(tokens, i), isCommand(tokens, i, cmd) {
                applyCommand(&out, cmd)
                i += cmd.phrase.count
                continue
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

    private func isCommand(_ tokens: [Token], _ at: Int, _ cmd: Command) -> Bool {
        let before: Token? = at - 1 >= 0 ? tokens[at - 1] : nil
        let afterIndex = at + cmd.phrase.count
        let after: Token? = afterIndex < tokens.count ? tokens[afterIndex] : nil
        let last = tokens[at + cmd.phrase.count - 1]
        let prevIsPlainWord = before != nil && before!.suffix.isEmpty

        if cmd.kind == .scratch {
            // "scratch that itch" is not a command; "scratch that." / end of input / new sentence / a pause is.
            guard let after = after else { return true }
            if !last.suffix.isEmpty { return true }
            if after.core.first?.isUppercase == true { return true }
            if let s = after.startMs, let e = last.endMs { return s - e >= config.commandPauseMs }
            return false
        }

        // A command word that ends the dictation is almost always meant as a command.
        guard let after = after else { return true }
        if prevIsPlainWord && Self.literalBefore.contains(before!.key) { return false }
        if cmd.phrase.count == 1 && last.suffix.isEmpty && Self.literalAfter.contains(after.key) { return false }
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
        for p in pieces {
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
