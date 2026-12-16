package app.dictation.text

/**
 * What the text model was trained to do, as in the Mac app's LLM.Task.
 * Each instruction must match tools/cleanup-train/tasks.json word for word
 * (TextTasksTest checks this), because the model only learned those words.
 */
enum class TextTask(val key: String, val label: String, val instruction: String) {
    CLEANUP(
        "cleanup",
        "Clean up",
        "Clean up this dictation. Remove filler words, repeated words, false starts and words the speaker corrected. Fix punctuation and capitals, write money, times, dates and percentages in digits, and put spoken lists on separate lines. Keep every other word and every line break exactly as they are.",
    ),
    SUMMARY(
        "summary",
        "Summary",
        "Summarize this dictation in one or two sentences. Keep the names, numbers and dates that matter. Do not add anything.",
    ),
    KEYPOINTS(
        "keypoints",
        "Key points",
        "Turn this dictation into key points: a short list with one point per line, each line starting with \"- \". Keep every name, number and date. Do not add anything.",
    ),
    FORMAL(
        "formal",
        "More professional",
        "Rewrite this dictation in a formal, professional tone. Keep every fact, name, number and date. Do not add anything.",
    ),
    SHORT(
        "short",
        "Shorter",
        "Rewrite this dictation to be much shorter. Keep every fact, name, number and date. Do not add anything.",
    ),
    LONG(
        "long",
        "Longer",
        "Rewrite this dictation as a fuller, well organized version with complete sentences. Keep every fact, name, number and date, and do not add new facts.",
    ),
    REPHRASE(
        "rephrase",
        "Rephrase",
        "Rewrite this dictation so it reads clearly and naturally. Keep the meaning and every fact, name, number and date. Do not add anything.",
    ),
    FRIENDLY(
        "friendly",
        "Friendlier",
        "Rewrite this dictation in a warmer, friendlier tone. Keep every fact, name, number and date. Do not add anything.",
    ),
    CASUAL(
        "casual",
        "More casual",
        "Rewrite this dictation in a relaxed, casual tone, like a message to a friend. Keep every fact, name, number and date. Do not add anything.",
    ),
    INSTRUCT(
        "instruct",
        "Ask for an edit",
        "Edit the text the way the request asks. Keep every fact, name, number and date unless the request says otherwise, and do not add new facts. Output only the edited text.",
    ),
    ;

    /** Room for the answer, from the length of the text (about 4 characters a token). */
    fun budget(text: String): Int {
        val c = text.length
        return when (this) {
            SUMMARY -> 160
            KEYPOINTS -> minOf(800, c / 3 + 100)
            SHORT -> minOf(800, c / 4 + 64)
            LONG -> minOf(1500, c / 2 + 200)
            INSTRUCT -> minOf(1500, maxOf(200, c / 2 + 150))
            CLEANUP -> minOf(1024, c / 2 + 64)
            else -> minOf(1500, c / 3 + 100)
        }
    }

    companion object {
        /** The rewrites offered on the main screen, in menu order. */
        val rewrites = listOf(SUMMARY, KEYPOINTS, FORMAL, SHORT, LONG, REPHRASE, FRIENDLY, CASUAL)

        /**
         * The prompt in MiniCPM5's chat format with thinking turned off, as the model was trained.
         * [extra] goes on a new line after the task's instruction (the summary's second try).
         */
        fun prompt(task: TextTask, text: String, request: String? = null, extra: String? = null): String {
            val user = if (request != null) "Request: $request\n\nText:\n$text" else text
            val system = if (extra != null) "${task.instruction}\n$extra" else task.instruction
            return "<s><|im_start|>system\n$system<|im_end|>\n<|im_start|>user\n$user<|im_end|>\n" +
                "<|im_start|>assistant\n<think>\n\n</think>\n\n"
        }
    }
}

/**
 * A look at a rewrite before it replaces the text, as in the Mac app's
 * RewriteCheck: the wrong length or shape for its task, or a number from the
 * dictation that's gone. tools/cleanup-train/rewrite_eval.py has the same
 * check, so the scores it reports with --retry are what the apps do.
 */
object RewriteCheck {
    private val number = Regex("""\$?\d+(?:[.,:]\d+)*%?""")

    fun numbers(s: String): List<String> = number.findAll(s).map { it.value }.toList()

    private fun key(n: String) = n.filter { it.isDigit() }

    /** Numbers in [source] that [output] lacks, in order. "4:30" and "4.30" count as the same. */
    fun missingNumbers(source: String, output: String): List<String> {
        val have = numbers(output).map(::key).toSet()
        val seen = mutableSetOf<String>()
        return numbers(source).filter { key(it) !in have && seen.add(key(it)) }
    }

    private fun words(s: String) = s.split(Regex("\\s+")).count { it.isNotEmpty() }

    private val abbreviation = Regex("""\b(a\.m|p\.m|dr|mr|ms|mrs|st|jr|e\.g|i\.e|etc)\.""", RegexOption.IGNORE_CASE)
    private val sentenceEnd = Regex("""[.!?](\s|$)""")

    fun sentences(s: String): Int = sentenceEnd.findAll(abbreviation.replace(s.trim(), "x")).count()

    /** What a second try could fix, or null when the rewrite looks right. */
    fun problem(task: TextTask, source: String, output: String): String? {
        val sw = words(source).toDouble()
        val ow = words(output).toDouble()
        if (ow == 0.0) return "empty"
        when (task) {
            TextTask.KEYPOINTS -> {
                val lines = output.split("\n").map { it.trim() }.filter { it.isNotEmpty() }
                if (lines.size < 2 || !lines.all { it.startsWith("- ") || it.startsWith("• ") || it.startsWith("* ") }) return "not a list"
            }
            TextTask.SUMMARY -> if (sentences(output) > 2 || ow > maxOf(25.0, 0.6 * sw)) return "too long"
            TextTask.SHORT -> if (ow > 0.8 * sw) return "not shorter"
            TextTask.LONG -> if (ow < 1.1 * sw) return "not longer"
            TextTask.FORMAL, TextTask.REPHRASE, TextTask.FRIENDLY, TextTask.CASUAL ->
                if (ow < 0.5 * sw || ow > 1.8 * sw) return "length off"
            else -> {}
        }
        if (task != TextTask.SUMMARY && missingNumbers(source, output).isNotEmpty()) return "lost numbers"
        return null
    }

    // Words that are capitalized for reasons other than being a name, as in
    // tools/cleanup-train/facts.py.
    private val commonCaps = setOf(
        "i", "i'm", "i'll", "i'd", "i've", "the", "a", "an", "we", "you", "he", "she", "they", "it",
        "this", "that", "please", "thanks", "thank", "hi", "hello", "hey", "dear", "also", "and", "but",
        "so", "if", "my", "our", "your", "next", "in", "on", "at", "for", "to", "with", "as", "after",
        "before", "once", "when", "otherwise", "best", "regards", "sincerely", "key", "points", "summary",
        "could", "can", "would", "will", "let", "let's", "there", "here", "what", "how", "is", "are",
        "do", "did", "please,", "kind", "warm", "unfortunately", "additionally", "however", "first",
        "second", "third", "finally", "then", "note", "action", "items", "decision", "decisions",
        "am", "pm", "a.m", "p.m", "ok", "okay", "dr", "mr", "ms", "mrs", "aunt", "uncle",
    )
    private val token = Regex("""[A-Za-z][A-Za-z'-]*|[.!?:]|\d+(?:\.\d+)?""")
    private val titles = setOf("dr", "mr", "ms", "mrs", "st", "jr")
    private val possessive = Regex("'s$")

    /** Names in [text], lowercased: capitalized words that don't just start a sentence or line (facts.names). */
    fun names(text: String): Set<String> {
        val out = mutableSetOf<String>()
        for (line in text.split("\n")) {
            var start = true
            var prev = ""
            for (m in token.findAll(line)) {
                val t = m.value
                if (t in setOf(".", "!", "?", ":")) {
                    if (!(t == "." && prev.lowercase() in titles)) start = true
                    prev = t
                    continue
                }
                prev = t
                if (t[0].isDigit()) {
                    start = false
                    continue
                }
                if (t[0].isUpperCase() && !start && t.length > 1 && t.lowercase() !in commonCaps) {
                    out.add(possessive.replace(t.lowercase(), ""))
                }
                start = false
            }
        }
        return out
    }

    private fun mentions(name: String, text: String) =
        Regex("\\b" + Regex.escape(name) + "\\b").containsMatchIn(text.lowercase())

    private val capitalRun = Regex("""[A-Z][\w'-]*(?: [A-Z][\w'-]*)*""")

    /**
     * What to add to the summary instruction for a second try, or null: the names and
     * dates the summary left out, and a reminder to keep it short when it ran long.
     * The same as hint() in tools/cleanup-train/rewrite_eval.py.
     */
    fun summaryHint(source: String, output: String): String? {
        val asks = mutableListOf<String>()
        val lost = names(source).filter { !mentions(it, output) }.toSet()
        if (lost.isNotEmpty()) {
            val shown = mutableListOf<String>()
            for (m in capitalRun.findAll(source)) {
                val words = m.value.split(" ").map { possessive.replace(it, "") }.toMutableList()
                while (words.isNotEmpty() && words.first().lowercase() !in lost) words.removeAt(0)
                while (words.isNotEmpty() && words.last().lowercase() !in lost) words.removeAt(words.size - 1)
                val name = words.joinToString(" ")
                if (name.isNotEmpty() && name !in shown) shown.add(name)
            }
            asks.add("Be sure to mention ${shown.joinToString(", ")}.")
        }
        if (problem(TextTask.SUMMARY, source, output) != null) asks.add("Use one or two short sentences.")
        return asks.joinToString(" ").ifEmpty { null }
    }

    /**
     * How many things are wrong with a summary, to pick the better of two tries:
     * a new number or name, most of the names gone, or too long (facts.check and facts.shape).
     */
    fun summaryFaults(source: String, output: String): Int {
        val sn = numbers(source).map(::key).toSet()
        val sa = names(source)
        var n = 0
        if (numbers(output).any { key(it) !in sn }) n++
        if (names(output).any { it !in sa && !mentions(it, source) }) n++
        if (sa.size >= 2 && sa.count { !mentions(it, output) } > sa.size / 2.0) n++
        if (problem(TextTask.SUMMARY, source, output) != null) n++
        return n
    }

    /** The edit request for the one retry, from tools/cleanup-train/retry.json. */
    fun retryRequest(task: TextTask, source: String, output: String): String? {
        val base = retry[task.key] ?: return null
        val missing = missingNumbers(source, output)
        return if (missing.isEmpty()) base else "$base ${retry["keep"]} ${missing.joinToString(", ")}."
    }

    val retry: Map<String, String> = linkedMapOf(
        "summary" to "Summarize this in one or two short sentences.",
        "keypoints" to "Turn this into a short list of key points, one point per line, each line starting with \"- \".",
        "short" to "Make this much shorter, about half as long.",
        "long" to "Make this longer and fuller, in complete sentences, without adding new facts.",
        "formal" to "Rewrite this in a formal, professional tone, about the same length.",
        "rephrase" to "Rewrite this so it reads clearly and naturally, about the same length.",
        "friendly" to "Rewrite this in a warmer, friendlier tone, about the same length.",
        "casual" to "Rewrite this in a relaxed, casual tone, about the same length.",
        "keep" to "Keep these exactly:",
    )
}
