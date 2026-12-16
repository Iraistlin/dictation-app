package app.dictation.text

/**
 * The stricter word check, run after [CleanupGuard.check] passes: every run of
 * words the text model took out must be filler ("um", "you know"), a repeat
 * ("the the"), a restart after a pause ("can you, can we"), an opening that
 * trails off ("My plan was..."), or a spoken correction ("Saturday, no wait,
 * Sunday"). Any other run of words goes back in, so the model can tidy a
 * sentence but can't drop real words like "We could" or "like the old one".
 *
 * A port of tools/cleanup-train/strict_guard.py, the reference; the Mac app's
 * RealWordCheck.swift is the same. testdata/strict-guard-cases.txt holds the
 * shared cases all three must pass.
 */
object RealWordCheck {

    private val fill1 = setOf(
        "um", "umm", "uh", "uhh", "uhm", "er", "erm", "hmm", "mm", "mhm", "ah", "oh", "so", "well",
        "basically", "literally", "actually", "okay", "ok", "anyway", "yeah", "right", "just",
    )
    private val fill2 = setOf("you" to "know", "i" to "mean", "kind" to "of", "sort" to "of", "you" to "see")
    private val cues1 = setOf("no", "wait", "sorry", "actually", "oops", "rather", "nope")
    private val cues2 = setOf("i" to "mean", "scratch" to "that", "make" to "that", "i" to "meant", "no" to "wait")
    private val likeNext = setOf(
        "so", "a", "an", "half", "totally", "really", "just", "maybe", "about", "literally", "all",
        "super", "way", "seriously", "almost", "every", "everyone", "everything", "forever",
        "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve",
        "fifteen", "twenty", "thirty", "forty", "fifty", "sixty", "seventy", "eighty", "ninety", "hundred",
        "thousand", "million", "couple", "few", "several", "dozen", "once", "twice",
    )

    // Small words come back in any sentence, so they don't show a restart.
    private val small = setOf("to", "the", "a", "an", "of", "and", "or", "in", "on", "at", "for", "with")

    /** "i'll" -> "i", "we're" -> "we", so a restart matches its own subject. */
    private fun stem(w: String) = w.substringBefore('\'').substringBefore('\u2019')

    private class Tok(val w: String, val s: Int, val e: Int, val comma: Boolean, val trail: Boolean, val start: Boolean)

    private val tokRe = Regex("""[A-Za-z0-9']+""")

    private fun toks(s: String): List<Tok> = tokRe.findAll(s).mapNotNull { m ->
        val w = m.value.lowercase().trim('\'')
        if (w.isEmpty()) return@mapNotNull null
        val st = m.range.first
        val en = m.range.last + 1
        val after = s.substring(en, minOf(s.length, en + 2))
        val before = s.substring(maxOf(0, st - 2), st)
        val lead = s.substring(0, st).trimEnd(' ', '\t')
        Tok(
            w,
            st,
            en,
            comma = ',' in after || ',' in before || s.substring(en, minOf(s.length, en + 4)).contains("..."),
            trail = s.startsWith("...", en) || s.startsWith("…", en),
            start = lead.isEmpty() || lead.last() in ".!?\n",
        )
    }.toList()

    /** Kept source indices for each reply word, matching from the end or the start; null if not a subsequence. */
    private fun align(src: List<Tok>, out: List<Tok>, fromEnd: Boolean): List<Int>? {
        if (fromEnd) {
            val r = align(src.reversed(), out.reversed(), false) ?: return null
            return r.reversed().map { src.size - 1 - it }
        }
        val kept = ArrayList<Int>()
        var i = 0
        for (t in out) {
            while (i < src.size && src[i].w != t.w) i++
            if (i == src.size) return null
            kept.add(i)
            i++
        }
        return kept
    }

    private fun allFiller(ws: List<String>, span: List<Tok>, next: String?, atStart: Boolean): Boolean {
        var i = 0
        while (i < ws.size) {
            if (i + 1 < ws.size && (ws[i] to ws[i + 1]) in fill2 && (!(atStart && i == 0) || span[i + 1].comma)) {
                i += 2
                continue
            }
            val w = ws[i]
            if (w in fill1 || (w.length == 1 && w != "a" && w != "i")) {
                i++
                continue
            }
            if (w == "like") {
                val nxt = if (i + 1 < ws.size) ws[i + 1] else next
                val numberNext = nxt != null && (nxt in likeNext || nxt.all { it.isDigit() })
                if (span[i].comma || (atStart && i == 0) || numberNext) {
                    i++
                    continue
                }
            }
            return false
        }
        return true
    }

    /** May the words src[a until b] be taken out? */
    private fun spanOk(src: List<Tok>, a: Int, b: Int): Boolean {
        val span = src.subList(a, b)
        val ws = span.map { it.w }
        val next = if (b < src.size) src[b].w else null
        if (allFiller(ws, span, next, a == 0)) return true
        val n = ws.size
        val before = src.subList(maxOf(0, a - n), a).map { it.w }
        val after = src.subList(b, minOf(src.size, b + n)).map { it.w }
        if (ws == before || ws == after) return true
        // A restart after a pause ("can you, can we", "I'll, I can", "when does, what time does"):
        // the span's first or last word comes back in the next few words.
        if (b < src.size && n <= 4 && src[b - 1].comma) {
            val ahead = src.subList(b, minOf(src.size, b + 4)).map { stem(it.w) }.toSet() - small
            if (stem(ws.first()) in ahead || stem(ws.last()) in ahead) return true
        }
        if (src[a].start && src[b - 1].trail && n <= 5) return true
        val hasCue = ws.any { it in cues1 } || ws.zipWithNext().any { it in cues2 }
        if (hasCue) return !(src[a].start && ws.all { it in cues1 })
        return false
    }

    private fun badSpans(src: List<Tok>, kept: List<Int>): List<Pair<Int, Int>> {
        val ks = kept.toHashSet()
        val bad = ArrayList<Pair<Int, Int>>()
        var i = 0
        while (i < src.size) {
            if (i in ks) {
                i++
                continue
            }
            var j = i
            while (j < src.size && j !in ks) j++
            if (!spanOk(src, i, j)) bad.add(i to j)
            i = j
        }
        return bad
    }

    /** [reply] with any wrongly taken-out words put back; unchanged when every cut is allowed. */
    fun apply(source: String, reply: String): String {
        val src = toks(source)
        val out = toks(reply)
        var best: Pair<List<Int>, List<Pair<Int, Int>>>? = null
        for (fromEnd in listOf(true, false)) {
            val kept = align(src, out, fromEnd) ?: return reply
            val bad = badSpans(src, kept)
            if (best == null || bad.size < best.second.size) best = kept to bad
        }
        val (kept, bad) = best!!
        if (bad.isEmpty()) return reply
        val pos = HashMap<Int, Int>()
        kept.forEachIndexed { o, k -> pos[k] = o }
        var res = reply
        for ((a, b) in bad.sortedByDescending { it.first }) {
            val end = src[b - 1].e
            val comma = end < source.length && source[end] in ",;:"
            val whole = source.substring(src[a].s, end + if (comma) 1 else 0)
            var piece = Regex(""",?\s*\b(you know|um|uh|uhm|er)\b,?""", RegexOption.IGNORE_CASE)
                .replace(whole, "").trim(' ')
            if (piece.isEmpty()) piece = whole
            if (piece.startsWith(",")) piece = piece.substring(1).trim()
            piece = Regex("""\bi\b""").replace(piece, "I")
            val o = if (b < src.size) pos[b] else null
            if (o != null) {
                val t = out[o]
                val at = t.s
                var nxt = res.substring(at, t.e)
                val srcNext = source.substring(src[b].s, src[b].e)
                val prev = res.substring(0, at).trimEnd(' ', '\t')
                if (prev.isEmpty() || prev.last() in ".!?\n") {
                    piece = piece.substring(0, 1).uppercase() + piece.substring(1)
                    val lowerNext = srcNext.firstOrNull()?.isLowerCase() == true
                    if (lowerNext && nxt.firstOrNull()?.isUpperCase() == true && nxt.lowercase() != "i") {
                        nxt = nxt.substring(0, 1).lowercase() + nxt.substring(1)
                    }
                }
                res = res.substring(0, at) + piece + " " + nxt + res.substring(t.e)
            } else {
                val m = Regex("""[.!?]*\s*$""").find(res)!!
                res = res.substring(0, m.range.first) + " " + piece + res.substring(m.range.first)
            }
        }
        return res
    }
}
