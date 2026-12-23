package app.dictation.text

/**
 * Checks a cleanup written by the text model before it is used, as in the
 * Mac app's CleanupGuard and `guarded()` in tools/cleanup-train/cleanup_eval.py.
 *
 * Cleanup may only take words out and fix punctuation, capitals and how
 * numbers are written. If the model changed or added a word, cut too much, or
 * lost a line break, the rules' text is used instead.
 */
object CleanupGuard {

    enum class Rejection(val why: String) {
        EMPTY("empty"),
        CHANGED_WORDS("changed words"),
        CUT_TOO_MUCH("cut too much"),
        DROPPED_LINE_BREAK("dropped a line break"),
        DROPPED_SYMBOL("dropped a symbol"),
    }

    /** Marks people say out loud ("open paren", "slash"); the model may not take them out or turn them into words. */
    private val keptSymbols = listOf("(", ")", "[", "]", "{", "}", "/", "\"“”")

    /** Null when [reply] is a safe cleanup of [source], otherwise why it isn't. */
    fun check(source: String, reply: String): Rejection? {
        if (reply.isBlank()) return Rejection.EMPTY
        val src = words(source)
        val out = words(reply)
        if (!onlyDeletions(source, src, out)) return Rejection.CHANGED_WORDS
        val floor = if (hasCorrectionCue(source) || RealWordCheck.accepts(source, reply.trim())) 0.3 else 0.5
        if (out.size < floor * src.size) return Rejection.CUT_TOO_MUCH
        if (reply.count { it == '\n' } < source.count { it == '\n' }) return Rejection.DROPPED_LINE_BREAK
        if (keptSymbols.any { g -> reply.count { it in g } < source.count { it in g } }) return Rejection.DROPPED_SYMBOL
        return null
    }

    /**
     * The model's reply if it passes, otherwise the source. A passing reply then
     * goes through [RealWordCheck], which puts back any real words it dropped.
     */
    fun choose(source: String, reply: String): Pair<String, Rejection?> {
        val why = check(source, reply)
        return if (why != null) source to why else RealWordCheck.apply(source, reply.trim()) to null
    }

    private val numberWords: Map<String, Int> = buildMap {
        "zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen"
            .split(" ").forEachIndexed { i, w -> put(w, i) }
        "twenty thirty forty fifty sixty seventy eighty ninety".split(" ").forEachIndexed { i, w -> put(w, 10 * (i + 2)) }
    }

    private val ordinals = mapOf(
        "first" to 1, "second" to 2, "third" to 3, "fourth" to 4, "fifth" to 5, "sixth" to 6, "seventh" to 7,
        "eighth" to 8, "ninth" to 9, "tenth" to 10, "eleventh" to 11, "twelfth" to 12, "twentieth" to 20, "thirtieth" to 30,
    )

    private val scales = mapOf("hundred" to 100, "thousand" to 1000, "million" to 1_000_000)

    /** Lower case, no punctuation, spoken and written numbers as digits. */
    fun words(text: String): List<String> {
        var s = text.replace('’', '\'').lowercase()
        s = Regex("""\$(\d[\d,]*)""").replace(s) { it.groupValues[1].replace(",", "") + " dollars" }
        s = Regex("""(\d),(\d{3})""").replace(s) { it.groupValues[1] + it.groupValues[2] }
        s = Regex("""(\d)%""").replace(s) { it.groupValues[1] + " percent" }
        s = Regex("""(\d)(st|nd|rd|th)\b""").replace(s) { it.groupValues[1] }
        s = Regex("""\b([ap])\.?m\.?(?=\W|$)""").replace(s) { it.groupValues[1] + "m" }
        s = Regex("""(\d)(am|pm)\b""").replace(s) { it.groupValues[1] + " " + it.groupValues[2] }
        val ws = Regex("""[a-z']+|\d+""").findAll(s).map { it.value.trim('\'') }.filter { it.isNotEmpty() }.toList()
        return normalizeNumbers(ws)
    }

    private fun normalizeNumbers(ws: List<String>): List<String> {
        val out = mutableListOf<String>()
        var cur = 0
        var have = false
        var lastSmall: Int? = null
        fun flush() {
            if (have) out.add(cur.toString())
            cur = 0
            have = false
            lastSmall = null
        }
        for ((i, w) in ws.withIndex()) {
            val v = numberWords[w]
            val scale = scales[w]
            val ord = ordinals[w]
            when {
                v != null -> {
                    val last = lastSmall
                    if (have && last != null && (v >= 10 || last < 10 || last % 10 != 0)) flush()
                    cur += v
                    have = true
                    lastSmall = v
                }
                scale != null && have -> {
                    cur *= scale
                    lastSmall = null
                }
                ord != null -> {
                    flush()
                    out.add(ord.toString())
                }
                // "one hundred and five", but not "at ten and he"
                w == "and" && have && ws.getOrNull(i + 1)?.let { it in numberWords } == true -> {}
                else -> {
                    flush()
                    out.add(w)
                }
            }
        }
        flush()
        return out
    }

    /** Words that start a spoken correction, after [words] has run. */
    private val cueWords = setOf("wait", "no", "sorry", "actually", "mean", "scratch", "rather", "make", "meant")

    /**
     * The reply only takes words out. After a correction cue, the corrected words may also
     * move up to where the mistake was ("two dozen eggs, wait, make that three dozen" to
     * "three dozen eggs").
     */
    private fun onlyDeletions(source: String, src: List<String>, out: List<String>): Boolean {
        if (isSubsequence(out, src)) return true
        val cue = src.indexOfFirst { it in cueWords }
        if (cue < 0 || src.size > 40 || !hasCorrectionCue(source)) return false
        for (a in cue + 1 until src.size) {
            for (b in a + 1..src.size) {
                val block = src.subList(a, b)
                val rest = src.subList(0, a) + src.subList(b, src.size)
                if ((0 until a).any { p -> isSubsequence(out, rest.subList(0, p) + block + rest.subList(p, rest.size)) }) return true
            }
        }
        return false
    }

    private fun isSubsequence(small: List<String>, big: List<String>): Boolean {
        var i = 0
        for (w in small) {
            while (i < big.size && big[i] != w) i++
            if (i == big.size) return false
            i++
        }
        return true
    }

    /** A spoken correction ("left, wait, right") can rightly remove half the words. */
    private fun hasCorrectionCue(text: String) =
        Regex("""\b(wait|no|sorry|actually|i mean|scratch that|rather|make that|i meant)\b""", RegexOption.IGNORE_CASE)
            .containsMatchIn(text)
}
