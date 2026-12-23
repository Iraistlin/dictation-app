package app.dictation.text

/**
 * Turns raw speech-recognizer output into finished dictation text.
 *
 * It runs after the model (Cohere Transcribe 2 Nano, clean mode) and does the
 * things the model cannot: spoken commands ("new line", "period", "scratch that"),
 * a safety net for filler words and stutters, capitalization after breaks, and
 * the user's own word list (the model has no custom-vocabulary input).
 *
 * Pure Kotlin with no Android dependencies, so it runs in JVM unit tests and
 * drops straight into the app.
 */
class DictationFormatter(private val config: Config = Config()) {

    data class Config(
        val voiceCommands: Boolean = true,
        val removeFillers: Boolean = true,
        val removeStutters: Boolean = true,
        val autoCapitalize: Boolean = true,
        /** The user's word list: spoken form (any case) to written form, e.g. "avicenna" to "Avicenna". */
        val replacements: Map<String, String> = emptyMap(),
        /** With word timings, a pause at least this long after "scratch that" confirms the command. */
        val commandPauseMs: Long = 300,
        /** Names and terms from the word list; near-miss spellings are fixed (see [NameFixer]). */
        val names: List<String> = emptyList(),
    )

    /** One recognized word, optionally with timings from the model's word-level timestamps. */
    data class Word(val text: String, val startMs: Long? = null, val endMs: Long? = null)

    fun format(text: String): String {
        val fixed = if (config.names.isEmpty()) text else NameFixer.fix(text, config.names)
        return format(fixed.trim().split(Regex("\\s+")).filter { it.isNotEmpty() }.map { Word(it) })
    }

    fun format(words: List<Word>): String {
        val tokens = words.map { Token.parse(it) }
        val withWords = applyReplacements(tokens)
        val pieces = buildPieces(if (config.removeStutters) dropRestarts(withWords) else withWords)
        return render(pieces)
    }

    // ---------- tokens ----------

    private data class Token(
        val prefix: String,
        val core: String,
        val suffix: String,
        val startMs: Long?,
        val endMs: Long?,
    ) {
        val key: String get() = core.lowercase().trim('\'', '’')

        companion object {
            private const val PREFIX = "\"“‘([¿¡"
            private const val SUFFIX = ".,?!:;\"”’)]…"

            fun parse(w: Word): Token {
                val t = w.text
                var a = 0
                var b = t.length
                while (a < b && t[a] in PREFIX) a++
                while (b > a && t[b - 1] in SUFFIX) b--
                return Token(t.substring(0, a), t.substring(a, b), t.substring(b), w.startMs, w.endMs)
            }
        }
    }

    private fun applyReplacements(tokens: List<Token>): List<Token> {
        if (config.replacements.isEmpty()) return tokens
        val rules = config.replacements.entries
            .map { (k, v) -> k.lowercase().split(Regex("\\s+")) to v }
            .sortedByDescending { it.first.size }
        val out = ArrayList<Token>()
        var i = 0
        while (i < tokens.size) {
            val hit = rules.firstOrNull { (phrase, _) -> matches(tokens, i, phrase) }
            if (hit == null) {
                out += tokens[i]; i++; continue
            }
            val (phrase, written) = hit
            val first = tokens[i]
            val last = tokens[i + phrase.size - 1]
            out += Token(first.prefix, written, last.suffix, first.startMs, last.endMs)
            i += phrase.size
        }
        return out
    }

    private fun matches(tokens: List<Token>, at: Int, phrase: List<String>): Boolean {
        if (at + phrase.size > tokens.size) return false
        for (k in phrase.indices) {
            if (tokens[at + k].key != phrase[k]) return false
            // A phrase can't run across punctuation the model put inside it.
            if (k < phrase.size - 1 && tokens[at + k].suffix.isNotEmpty()) return false
        }
        return true
    }

    // ---------- pieces ----------

    private sealed interface Piece
    private data class WordP(val text: String) : Piece
    private data class Mark(val mark: String, val spoken: Boolean) : Piece   // attaches to the word before
    private data class Open(val mark: String) : Piece                       // attaches to the word after
    private data class Break(val lines: Int) : Piece
    private data class Join(val mark: String) : Piece                       // no space on either side ("well-known", "and/or")
    private data class Dash(val mark: String) : Piece                       // "40–45" between numbers, "now – later" between words

    /** JOIN glues both sides, DASH glues only between numbers, PAREN is a bare "parenthesis" that opens or closes. */
    private enum class Kind { NEWLINE, PARAGRAPH, MARK, OPEN, SCRATCH, JOIN, DASH, PAREN }

    /** [needsCloser]: only a command when a later command writes this mark ("quote ... unquote"). */
    private data class Command(val phrase: List<String>, val kind: Kind, val mark: String = "", val needsCloser: String? = null)

    private val commands: List<Command> = listOf(
        Command(listOf("new", "paragraph"), Kind.PARAGRAPH),
        Command(listOf("next", "paragraph"), Kind.PARAGRAPH),
        Command(listOf("new", "line"), Kind.NEWLINE),
        Command(listOf("newline"), Kind.NEWLINE),
        Command(listOf("next", "line"), Kind.NEWLINE),
        Command(listOf("scratch", "that"), Kind.SCRATCH),
        Command(listOf("delete", "that"), Kind.SCRATCH),
        Command(listOf("full", "stop"), Kind.MARK, "."),
        Command(listOf("period"), Kind.MARK, "."),
        Command(listOf("comma"), Kind.MARK, ","),
        Command(listOf("question", "mark"), Kind.MARK, "?"),
        Command(listOf("exclamation", "point"), Kind.MARK, "!"),
        Command(listOf("exclamation", "mark"), Kind.MARK, "!"),
        Command(listOf("colon"), Kind.MARK, ":"),
        Command(listOf("semicolon"), Kind.MARK, ";"),
        Command(listOf("semi", "colon"), Kind.MARK, ";"),
        Command(listOf("unquote"), Kind.MARK, "”"),
        Command(listOf("quote"), Kind.OPEN, "“", needsCloser = "”"),
        Command(listOf("dash"), Kind.DASH, "–"),
        Command(listOf("en", "dash"), Kind.JOIN, "–"),
        Command(listOf("em", "dash"), Kind.JOIN, "—"),
        Command(listOf("hyphen"), Kind.JOIN, "-"),
        Command(listOf("slash"), Kind.JOIN, "/"),
        Command(listOf("forward", "slash"), Kind.JOIN, "/"),
        Command(listOf("backslash"), Kind.JOIN, "\\"),
        Command(listOf("back", "slash"), Kind.JOIN, "\\"),
    ).plus(pair(listOf("open", "left", "begin", "start"), listOf("close", "right", "end"), PARENS, "(", ")"))
        .plus(pair(listOf("open", "left"), listOf("close", "right"), BRACKETS, "[", "]"))
        .plus(pair(listOf("open", "left"), listOf("close", "right"), BRACES, "{", "}"))
        .plus(pair(listOf("open", "begin", "start"), listOf("close", "end"), QUOTES, "“", "”"))
        .plus(PARENS.filter { it.size == 1 }.map { Command(it, Kind.PAREN) })
        .sortedByDescending { it.phrase.size }

    private companion object {
        val PARENS = listOf("paren", "parens", "parenthesis", "parentheses").map { listOf(it) }
        val BRACKETS = listOf("bracket", "brackets").flatMap { listOf(listOf(it), listOf("square", it)) }
        val BRACES = listOf("brace", "braces").flatMap { listOf(listOf(it), listOf("curly", it)) }
        val QUOTES = listOf("quote", "quotes").map { listOf(it) }

        /** "open paren" / "close paren" and the like, for every name of the mark. */
        fun pair(openers: List<String>, closers: List<String>, names: List<List<String>>, open: String, close: String) =
            names.flatMap { n -> openers.map { Command(listOf(it) + n, Kind.OPEN, open) } + closers.map { Command(listOf(it) + n, Kind.MARK, close) } }

        /** Closing marks keep a sentence end the model put after them ("close paren."). */
        val CLOSERS = setOf(")", "]", "}", "”")
        val PERIOD = listOf("period")
    }

    /** Words that, said just before a command word, mean it is an ordinary word ("the period", "a new line"). */
    private val literalBefore = setOf(
        "a", "an", "the", "this", "that", "these", "those", "each", "every", "one", "any", "no",
        "my", "your", "his", "her", "its", "our", "their", "grace", "trial", "waiting", "free",
        "per", "same", "first", "last", "short", "long", "sigmoid", "ascending", "descending",
    )

    /** Words that, said just after a single command word, mean it is an ordinary word ("period of time"). */
    private val literalAfter = setOf("of", "in", "for", "when", "where", "is", "was", "to", "that", "and", "has", "had")

    /** "The medieval period", "a trial period": said after these, "period" is the word. */
    private val periodBefore = setOf(
        "medieval", "modern", "early", "late", "later", "renaissance", "colonial", "victorian", "classical", "ancient",
        "historical", "hellenistic", "romantic", "enlightenment", "baroque", "postwar", "prewar", "interwar", "time",
        "transition", "transitional", "cooling", "probation", "probationary", "billing", "reporting", "study", "given",
        "brief", "extended", "certain", "specific", "rest", "holiday", "critical", "incubation", "initial", "final",
        "entire", "whole", "introductory", "notice", "sample", "review", "testing", "comment", "payment", "contract",
        "school", "class", "fiscal", "accounting", "election", "vacation", "two-week", "six-month", "lunch",
    )

    /** "Period of time", "the period when": said before these, "period" is the word. */
    private val periodAfter = setOf("of", "in", "for", "when", "where", "during", "between", "from", "was", "is", "which", "lasted", "ended")

    private val fillers = setOf("um", "umm", "uh", "uhh", "uhm", "er", "erm", "hmm", "mm", "mhm")
    private val abbreviations = setOf("a.m", "p.m", "mr", "mrs", "ms", "dr", "st", "jr", "sr", "vs", "e.g", "i.e", "etc", "approx")

    /** Doubled words people say on purpose ("had had", "very very"); never collapsed. */
    private val keepDoubled = setOf("that", "had", "very", "really", "so", "no", "bye", "ha", "is", "do", "knock", "well")

    private fun buildPieces(tokens: List<Token>): MutableList<Piece> {
        val out = ArrayList<Piece>()
        var i = 0
        while (i < tokens.size) {
            val t = tokens[i]

            // "literal period" writes the word itself.
            val literal = if (config.voiceCommands && t.key == "literal") commandAt(tokens, i + 1) else null
            if (literal != null) {
                for (k in literal.phrase.indices) emitWord(out, tokens[i + 1 + k])
                i += 1 + literal.phrase.size
                continue
            }

            val found = if (config.voiceCommands) commandAt(tokens, i) else null
            // A bare "parenthesis" closes one that is open, or opens one that a later word closes.
            val cmd = if (found?.kind != Kind.PAREN) found
            else if (openParens(out) > 0) Command(found.phrase, Kind.MARK, ")")
            else Command(found.phrase, Kind.OPEN, "(", needsCloser = ")")
            if (cmd != null && isCommand(tokens, i, cmd)) {
                applyCommand(out, cmd)
                val end = tokens[i + cmd.phrase.size - 1].suffix.filter { it in ".?!" }
                if (cmd.kind == Kind.MARK && cmd.mark in CLOSERS && end.isNotEmpty()) out += Mark(end, spoken = false)
                i += cmd.phrase.size
                continue
            }

            if (config.removeFillers && t.key in fillers) {
                // Keep sentence-ending punctuation the model hung on the filler ("and then um.").
                val end = t.suffix.filter { it in ".?!" }
                if (end.isNotEmpty() && out.lastOrNull() is WordP) out += Mark(end, spoken = false)
                // "we should, um, go": the commas belonged to the filler.
                val last = out.lastOrNull()
                if (end.isEmpty() && t.suffix.contains(',') && last is Mark && !last.spoken && last.mark == ",") {
                    out.removeAt(out.size - 1)
                }
                i++
                continue
            }

            if (config.removeStutters && i + 1 < tokens.size) {
                val n = tokens[i + 1]
                if (t.suffix.isEmpty() && n.prefix.isEmpty() && t.key.isNotEmpty() &&
                    t.key == n.key && t.key !in keepDoubled && commandAt(tokens, i + 1) == null
                ) {
                    i++ // keep the second copy, which carries any punctuation
                    continue
                }
            }

            emitWord(out, t)
            i++
        }
        return out
    }

    private fun commandAt(tokens: List<Token>, at: Int): Command? =
        commands.firstOrNull { matches(tokens, at, it.phrase) }

    private fun openParens(out: List<Piece>): Int =
        out.count { it is Open && it.mark == "(" } - out.sumOf { if (it is Mark) it.mark.count { c -> c == ')' } else 0 }

    /** Whether a command after [from] writes [mark] (a bare "parenthesis" counts as a closing one). */
    private fun closedLater(tokens: List<Token>, from: Int, mark: String): Boolean =
        (from until tokens.size).any { j ->
            val c = commandAt(tokens, j)
            c != null && (c.kind == Kind.MARK && c.mark == mark || mark == ")" && c.kind == Kind.PAREN)
        }

    private fun isCommand(tokens: List<Token>, at: Int, cmd: Command): Boolean {
        val before = tokens.getOrNull(at - 1)
        val after = tokens.getOrNull(at + cmd.phrase.size)
        val last = tokens[at + cmd.phrase.size - 1]

        if (cmd.kind == Kind.SCRATCH) {
            // "scratch that itch" is not a command; "scratch that." / end of input / new sentence / a pause is.
            if (after == null) return true
            if (last.suffix.isNotEmpty()) return true
            if (after.core.firstOrNull()?.isUpperCase() == true) return true
            val gap = if (after.startMs != null && last.endMs != null) after.startMs - last.endMs else null
            return gap != null && gap >= config.commandPauseMs
        }

        if (cmd.needsCloser != null && !closedLater(tokens, at + cmd.phrase.size, cmd.needsCloser)) return false

        // A command word that ends the dictation is almost always meant as a command.
        if (after == null) return true
        if (before != null && before.suffix.isEmpty() &&
            (before.key in literalBefore || cmd.phrase == PERIOD && before.key in periodBefore)
        ) return false
        if (cmd.phrase.size == 1 && last.suffix.isEmpty()) {
            // The model starting a new sentence right after the word means it was said as a command.
            if (after.core.firstOrNull()?.isUpperCase() == true && after.key != "i") return true
            val words = when {
                cmd.phrase == PERIOD -> periodAfter
                cmd.mark == "," || cmd.mark in CLOSERS -> emptySet() // "comma and", "unquote to": always commands
                else -> literalAfter
            }
            if (after.key in words) return false
        }
        return true
    }

    private fun applyCommand(out: MutableList<Piece>, cmd: Command) {
        when (cmd.kind) {
            Kind.MARK -> {
                // A spoken mark replaces whatever punctuation the model guessed at that spot.
                while (out.lastOrNull().let { it is Mark && !it.spoken }) out.removeAt(out.size - 1)
                out += Mark(cmd.mark, spoken = true)
            }
            Kind.OPEN -> out += Open(cmd.mark)
            Kind.JOIN, Kind.DASH -> {
                while (out.lastOrNull().let { it is Mark && !it.spoken }) out.removeAt(out.size - 1)
                out += if (cmd.kind == Kind.JOIN) Join(cmd.mark) else Dash(cmd.mark)
            }
            Kind.PAREN -> {} // resolved to OPEN or MARK in buildPieces
            Kind.NEWLINE, Kind.PARAGRAPH -> {
                // Drop a comma or semicolon the model guessed before the break; keep real sentence ends.
                while (out.lastOrNull().let { it is Mark && !it.spoken && it.mark.none { c -> c in ".?!" } }) {
                    out.removeAt(out.size - 1)
                }
                while (out.lastOrNull() is Break) out.removeAt(out.size - 1)
                out += Break(if (cmd.kind == Kind.PARAGRAPH) 2 else 1)
            }
            Kind.SCRATCH -> scratch(out)
        }
    }

    /** Deletes the sentence or line being dictated (or, if it just ended, the last one). */
    private fun scratch(out: MutableList<Piece>) {
        var j = out.size - 1
        if (j >= 0 && isSentenceEnd(out[j])) j--
        while (j >= 0 && !isSentenceEnd(out[j]) && out[j] !is Break) j--
        while (out.size > j + 1) out.removeAt(out.size - 1)
    }

    private fun isSentenceEnd(p: Piece) = p is Mark && p.mark.any { it in ".?!" }

    private fun emitWord(out: MutableList<Piece>, t: Token) {
        for (c in t.prefix) out += Open(c.toString())
        if (t.core.isNotEmpty()) out += WordP(t.core)
        if (t.suffix.isNotEmpty()) out += Mark(t.suffix, spoken = false)
    }

    // ---------- render ----------

    private fun render(pieces: List<Piece>): String {
        val sb = StringBuilder()
        var capNext = config.autoCapitalize
        var glueNext = true // no space before the very first word
        var lastWord = ""
        for ((n, p) in pieces.withIndex()) {
            when (p) {
                is WordP -> {
                    lastWord = p.text.lowercase()
                    if (!glueNext) sb.append(' ')
                    var w = p.text
                    if (config.autoCapitalize && w == "i") w = "I"
                    if (capNext) w = w.replaceFirstChar { it.uppercaseChar() }
                    sb.append(w)
                    capNext = false
                    glueNext = false
                }
                is Mark -> {
                    sb.append(p.mark)
                    // "4 p.m. at the cafe": a period after an abbreviation doesn't end the sentence.
                    val afterAbbreviation = p.mark == "." && lastWord in abbreviations
                    if (config.autoCapitalize && !afterAbbreviation && p.mark.any { it in ".?!" }) capNext = true
                    glueNext = false
                }
                is Open -> {
                    if (!glueNext) sb.append(' ')
                    sb.append(p.mark)
                    glueNext = true
                }
                is Join -> {
                    sb.append(p.mark)
                    glueNext = true
                }
                is Dash -> {
                    val next = pieces.getOrNull(n + 1)
                    val between = sb.lastOrNull()?.isDigit() == true && next is WordP && next.text.first().isDigit()
                    if (!between && sb.isNotEmpty()) sb.append(' ')
                    sb.append(p.mark)
                    glueNext = between
                }
                is Break -> {
                    while (sb.isNotEmpty() && sb.last() == ' ') sb.setLength(sb.length - 1)
                    repeat(p.lines) { sb.append('\n') }
                    glueNext = true
                    if (config.autoCapitalize) capNext = true
                }
            }
        }
        return sb.toString().trimEnd(' ')
    }

    private val restartFirst = setOf("the", "a", "an", "my", "your", "our", "their", "some")
    private val restartDets = setOf(
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "this", "that", "these", "those", "some",
    )
    private val restartPreps = setOf(
        "to", "of", "for", "with", "from", "about", "into", "at", "on", "in", "by", "under", "over",
        "behind", "near", "inside", "outside", "beside", "above", "below", "between", "through", "around",
    )
    private val cutOff = Regex("^[A-Za-z]{2,8}-$")
    private val restartPoss = setOf("my", "your", "his", "her", "our", "their")

    /**
     * Verbs that start a request ("Tell, uh, ask Priya"). Leaves out words that are also calls to
     * attention ("stop", "wait", "look", "come", "go", "see", "listen").
     */
    private val restartVerbs = setOf(
        "tell", "ask", "send", "forward", "call", "text", "email", "bring", "take", "get", "grab", "put",
        "move", "set", "check", "buy", "pick", "give", "show", "add", "book", "cancel", "find", "make",
        "remind", "write", "read", "open", "close", "turn", "pay", "order", "invite", "schedule", "drop",
    )
    private val restartWh = setOf("what", "where", "when", "who", "why", "how", "which")
    private val restartAux = setOf(
        "did", "do", "does", "is", "are", "was", "were", "can", "could", "will", "would", "should", "has", "have",
    )

    /**
     * Drops the plainest false starts before anything else runs: a cut-off word said again in full
     * ("res-, reschedule", "the stap- the stapler") and a little word swapped for another of its kind
     * ("a, the cake", "the, my charger", "on the, under the mat"). The same as `restarts` in
     * tools/cleanup-train/cleanup_eval.py and DictationFormatter.swift.
     */
    private fun dropRestarts(tokens: List<Token>): List<Token> {
        val out = ArrayList<Token>()

        // the swapped-in word isn't the start of a list ("this, that, and the other")
        fun okAfter(j: Int) = j + 1 >= tokens.size || (',' !in tokens[j].suffix && tokens[j + 1].key !in setOf("and", "or"))
        var i = 0
        while (i < tokens.size) {
            val t = tokens[i]
            if (t.prefix.isEmpty() && cutOff.matches(t.core)) {
                val frag = t.key.dropLast(1)
                val ahead = tokens.subList(i + 1, minOf(tokens.size, i + 3)).map { it.key }
                if (ahead.any { it.startsWith(frag) && it.length > frag.length }) {
                    i++
                    continue
                }
            }
            if (t.suffix == "," &&
                t.key in restartFirst &&
                i + 1 < tokens.size &&
                tokens[i + 1].key in restartDets &&
                tokens[i + 1].key != t.key &&
                okAfter(i + 1)
            ) {
                i++
                continue
            }
            if (i + 3 < tokens.size &&
                t.suffix.isEmpty() &&
                t.key in restartPreps &&
                tokens[i + 1].suffix == "," &&
                tokens[i + 1].key in restartDets &&
                tokens[i + 2].key in restartPreps &&
                tokens[i + 3].key in restartDets &&
                okAfter(i + 3)
            ) {
                i += 2
                continue
            }
            val skip = swapped(tokens, i, ::okAfter)
            if (skip > 0) {
                i += skip
                continue
            }
            out.add(t)
            i++
        }
        return out
    }

    /**
     * How many words to drop at [i] for a request verb, an owner or a question word swapped for
     * another ("Tell, uh, ask Priya", "my brother's, my cousin", "Where did, when did you"), or 0.
     */
    private fun swapped(tokens: List<Token>, i: Int, okAfter: (Int) -> Boolean): Int {
        val t = tokens[i]
        val starts = i == 0 || tokens[i - 1].suffix.any { it in ".?!" }
        var nxt = i + 1
        while (nxt < tokens.size && tokens[nxt].key in fillers) nxt++
        if (starts &&
            t.suffix == "," &&
            t.key in restartVerbs &&
            nxt < tokens.size &&
            tokens[nxt].key in restartVerbs &&
            tokens[nxt].key != t.key &&
            okAfter(nxt)
        ) {
            return 1
        }
        if (i + 3 < tokens.size &&
            ',' !in t.suffix &&
            (t.key in restartPoss || t.key in restartFirst) &&
            tokens[i + 1].suffix == "," &&
            (tokens[i + 1].key.endsWith("'s") || tokens[i + 1].key.endsWith("’s")) &&
            tokens[i + 2].key in restartPoss &&
            okAfter(i + 3)
        ) {
            return 2
        }
        if (!starts || t.key !in restartWh || ',' in t.suffix) return 0
        val end = minOf(tokens.size, i + 3)
        var j = i + 1
        while (j < end && ',' !in tokens[j].suffix) j++
        val ok = j < end &&
            j + 1 < tokens.size &&
            (i + 1..j).all { tokens[it].key in restartAux } &&
            tokens[j + 1].key in restartWh &&
            tokens[j + 1].key != t.key
        return if (ok) j + 1 - i else 0
    }
}
