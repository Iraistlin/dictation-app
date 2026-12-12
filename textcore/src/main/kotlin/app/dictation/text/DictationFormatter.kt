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
        val pieces = buildPieces(withWords)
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

    private enum class Kind { NEWLINE, PARAGRAPH, MARK, OPEN, SCRATCH }
    private data class Command(val phrase: List<String>, val kind: Kind, val mark: String = "")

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
        Command(listOf("open", "quote"), Kind.OPEN, "“"),
        Command(listOf("close", "quote"), Kind.MARK, "”"),
        Command(listOf("end", "quote"), Kind.MARK, "”"),
        Command(listOf("unquote"), Kind.MARK, "”"),
        Command(listOf("open", "paren"), Kind.OPEN, "("),
        Command(listOf("open", "parenthesis"), Kind.OPEN, "("),
        Command(listOf("close", "paren"), Kind.MARK, ")"),
        Command(listOf("close", "parenthesis"), Kind.MARK, ")"),
    ).sortedByDescending { it.phrase.size }

    /** Words that, said just before a command word, mean it is an ordinary word ("the period", "a new line"). */
    private val literalBefore = setOf(
        "a", "an", "the", "this", "that", "these", "those", "each", "every", "one", "any", "no",
        "my", "your", "his", "her", "its", "our", "their", "grace", "trial", "waiting", "free",
        "per", "same", "first", "last", "short", "long", "sigmoid", "ascending", "descending",
    )

    /** Words that, said just after a single command word, mean it is an ordinary word ("period of time"). */
    private val literalAfter = setOf("of", "in", "for", "when", "where", "is", "was", "to", "that", "and", "has", "had")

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
            if (config.voiceCommands && t.key == "literal" && i + 1 < tokens.size && commandAt(tokens, i + 1) != null) {
                val cmd = commandAt(tokens, i + 1)!!
                for (k in 0 until cmd.phrase.size) emitWord(out, tokens[i + 1 + k])
                i += 1 + cmd.phrase.size
                continue
            }

            val cmd = if (config.voiceCommands) commandAt(tokens, i) else null
            if (cmd != null && isCommand(tokens, i, cmd)) {
                applyCommand(out, cmd)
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

    private fun isCommand(tokens: List<Token>, at: Int, cmd: Command): Boolean {
        val before = tokens.getOrNull(at - 1)
        val after = tokens.getOrNull(at + cmd.phrase.size)
        val last = tokens[at + cmd.phrase.size - 1]
        val prevIsPlainWord = before != null && before.suffix.isEmpty()

        if (cmd.kind == Kind.SCRATCH) {
            // "scratch that itch" is not a command; "scratch that." / end of input / new sentence / a pause is.
            if (after == null) return true
            if (last.suffix.isNotEmpty()) return true
            if (after.core.firstOrNull()?.isUpperCase() == true) return true
            val gap = if (after.startMs != null && last.endMs != null) after.startMs - last.endMs else null
            return gap != null && gap >= config.commandPauseMs
        }

        // A command word that ends the dictation is almost always meant as a command.
        if (after == null) return true
        if (prevIsPlainWord && before!!.key in literalBefore) return false
        if (cmd.phrase.size == 1 && after != null && last.suffix.isEmpty() && after.key in literalAfter) return false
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
        for (p in pieces) {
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
}
