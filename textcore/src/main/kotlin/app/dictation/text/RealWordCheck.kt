package app.dictation.text

/**
 * The stricter word check, run after [CleanupGuard.check] passes: every run of
 * words the text model took out must be filler ("um", "you know"), a repeat
 * ("the the"), a restart after a pause ("can you, can we"), an opening that
 * trails off ("My plan was..."), a phrase dropped part-way and started over
 * ("I was thinking we could, let's ...", "res-, reschedule"), or a spoken
 * correction ("Saturday, no wait, Sunday"). Any other run of words goes back in, so the model can tidy a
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

    // Words a finished phrase can't end on: a phrase that stops on one of them and is
    // followed by a pause was dropped part-way ("I was thinking we could, let's ...").
    private val dangle = setOf(
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "its", "this", "that", "some",
        "to", "of", "for", "with", "from", "about", "into", "at", "on", "in", "by", "and", "or", "but",
        "if", "whether", "because", "so", "when", "where", "what", "how", "why", "who", "which",
        "i", "we", "he", "she", "they", "is", "are", "was", "were", "be", "am",
        "can", "could", "should", "would", "will", "might", "must", "do", "does", "did",
        "have", "has", "had", "gonna", "wanna", "gotta", "there's", "it's", "i'm", "we're", "you're",
        "let's", "probably", "need", "needs", "want", "wants", "wanted", "going", "trying", "just", "maybe", "other",
    )

    // A request's verb said, dropped and replaced: "Tell, uh, ask Priya ...".
    private val verbs = setOf(
        "tell", "ask", "remind", "grab", "send", "call", "put", "take", "bring", "pick", "check", "make", "get",
        "give", "text", "email", "forward", "buy", "order", "book", "move", "set", "pay", "show", "find", "leave",
    )

    // Words a new phrase starts with: the restart after a dropped opening begins with one.
    private val starters = setOf(
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "this", "that", "these", "those",
        "i", "we", "he", "she", "they", "is", "are", "was", "were", "can", "could", "should",
        "would", "will", "do", "does", "did", "have", "has", "let's", "lets", "what", "why", "how", "when",
        "where", "who", "which", "there", "there's", "it's", "i'm", "we're", "you're", "they're", "i'll",
        "we'll", "i've", "we've", "i'd", "maybe", "so", "and", "but", "then",
        // a request started over: "Can we, let's ask ..."
        "tell", "ask", "remind", "grab", "send", "call", "put", "take", "bring", "pick", "check",
        "make", "get", "go", "give", "text", "email",
    ) + verbs

    // A bare verb after one of these goes on with the phrase ("we should, leave" is one phrase).
    private val leadsToVerb = setOf(
        "can", "could", "should", "would", "will", "might", "must", "to", "gonna", "wanna", "gotta", "need",
        "needs", "want", "wants", "wanted", "going", "trying", "let's", "do", "does", "did", "just", "maybe", "probably",
    )
    private val starterStems = starters + starters.map { it.substringBefore('\'') }

    // "The thing is, ..." opens a real sentence: never a false start.
    private val openers = setOf(
        "thing", "problem", "point", "truth", "issue", "question", "idea", "reason", "fact", "catch",
        "plan", "deal", "news", "trick", "goal", "worry", "hope", "answer", "difference", "good", "bad",
    )
    private val dets = setOf(
        "the", "a", "an", "my", "your", "his", "her", "our", "their", "its", "this", "that", "these", "those", "some",
    )
    private val preps = setOf(
        "to", "of", "for", "with", "from", "about", "into", "at", "on", "in", "by", "under", "over", "behind", "near",
        "inside", "outside", "beside", "above", "below", "between", "through", "around", "onto", "toward", "towards",
    )
    private fun kind(w: String) = when (w) {
        in dets -> "det"
        in preps -> "prep"
        else -> null
    }
    private val pause = setOf("uh", "um", "umm", "uhm", "er", "okay", "ok", "wait", "so")
    private val hesitate = setOf("uh", "um", "umm", "uhm", "er")
    private val subjects = setOf("i", "we", "he", "she", "they", "you")
    private val questionOpeners = setOf(
        "do", "does", "did", "have", "has", "can", "could", "would", "should", "will", "is", "are", "was",
        "were", "what", "how", "why", "where", "when", "who", "which",
    )

    /** "i'll" -> "i", "we're" -> "we", so a restart matches its own subject. */
    private fun stem(w: String) = w.substringBefore('\'').substringBefore('\u2019')

    /**
     * commaAfter: a comma, trail-off or dash right after the word; cut: it ends in "-" (a cut-off word);
     * cap: it has a capital.
     */
    private class Tok(
        val w: String,
        val s: Int,
        val e: Int,
        val comma: Boolean,
        val trail: Boolean,
        val start: Boolean,
        val commaAfter: Boolean,
        val cut: Boolean,
        val cap: Boolean,
    )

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
            commaAfter = ',' in after ||
                s.substring(en, minOf(s.length, en + 4)).contains("...") ||
                listOf(" - ", " \u2013 ", " \u2014 ").any { s.startsWith(it, en) },
            cut = s.startsWith("-", en) && !(en + 1 < s.length && s[en + 1].isLetterOrDigit()),
            cap = m.value.first().isUpperCase(),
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
        if (falseStart(src, a, b, ws)) return true
        val hasCue = ws.any { it in cues1 } || ws.zipWithNext().any { it in cues2 }
        if (hasCue) return !(src[a].start && ws.all { it in cues1 })
        return false
    }

    /** A pause after src[b - 1]: a comma, a trail-off, or a filler word next. */
    private fun paused(src: List<Tok>, b: Int): Boolean {
        if (src[b - 1].commaAfter || src[b - 1].trail) return true
        return b < src.size && (src[b].w in hesitate || (src[b].w in pause && src[b].commaAfter))
    }

    /** A phrase dropped part-way and started over. */
    private fun falseStart(src: List<Tok>, a: Int, b0: Int, ws0: List<String>): Boolean {
        var b = b0
        var ws = ws0
        if (b >= src.size) return false
        val start = src[a].start
        var lead = 0
        while (lead < ws.size - 1 && (ws[lead] in pause || ws[lead] in setOf("and", "but", "then"))) lead++
        // "was, okay, the budget": the pause words go with the dropped phrase
        while (ws.size > lead + 1 && (ws.last() in pause || ws.last() in setOf("mean", "know"))) {
            val two = ws.last() in setOf("mean", "know") && ws.size > lead + 2 && ws[ws.size - 2] in setOf("i", "you")
            val k = if (two) 2 else 1
            if (!src[b - 1 - k].commaAfter) break
            ws = ws.dropLast(k)
            b -= k
        }
        ws = ws.drop(lead)
        val n = ws.size
        var j = b // past the pause words to where the new phrase starts
        while (j < src.size - 1) {
            j += when {
                src[j].w in pause -> 1
                j + 2 < src.size && (src[j].w to src[j + 1].w) in setOf("you" to "know", "i" to "mean") -> 2
                else -> break
            }
        }
        val nxt = src[j].w
        if (src.subList(j, minOf(src.size, j + n)).map { it.w } == ws) return true // "The deadline, uh, so the deadline"
        // a cut-off word: "res-, reschedule", "the stap- the stapler"
        if (n <= 2 && src[b - 1].cut && src.subList(b, minOf(src.size, b + 3)).any { it.w.startsWith(ws.last()) }) {
            return true
        }
        if (start && n == 1 && ws[0] in verbs && nxt in verbs && nxt != ws[0] && paused(src, b)) {
            return true // "Tell, uh, ask Priya if she still has the projector"
        }
        if (!paused(src, b)) {
            // no pause: an opening that stops on a linking verb and whose subject comes back later
            // ("The kids are my sister is picking up the kids today")
            val content = ws.filter { it !in dangle && it.length > 2 }
            val later = src.subList(b, src.size).map { it.w }.toSet()
            if (start &&
                n in 2..4 &&
                ws.last() in setOf("is", "are", "was", "were") &&
                content.isNotEmpty() &&
                content.all { it in later }
            ) {
                return true
            }
            // no pause: only a sentence opening that the next word starts over ("I was gonna I'll ...")
            return start &&
                n <= 4 &&
                stem(ws[0]) in subjects &&
                stem(ws[0]) == stem(nxt) &&
                ws.last() in dangle &&
                nxt != ws.last()
        }
        if (nxt in verbs && ws.last() in leadsToVerb) return false // "We should, you know, leave ..."
        val newPhrase = stem(nxt) in starterStems || (src[j].cap && nxt != "i")
        if (start && n <= 3 && ws[0] in questionOpeners && newPhrase) return true // "Can you water, we ..."
        if (ws.last() !in dangle && !(ws.last().endsWith("'s") && kind(nxt) == "det")) return false
        if (n >= 2 && ws.last() in setOf("is", "was") && ws[n - 2] in openers) return false
        if (start) return n <= 10 && newPhrase // "Do you know if, is the garage open"
        // mid-sentence: the restart begins with the same word or one of its kind ("to the, to their", "the, my")
        val nk = kind(nxt)
        return n <= 3 && (ws[0] == nxt || (nk != null && (nk == kind(ws[0]) || nk == kind(ws.last()))))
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

    /** True when every cut [reply] makes from [source] is one this check allows. */
    fun accepts(source: String, reply: String): Boolean {
        val src = toks(source)
        val out = toks(reply)
        val kept = listOf(true, false).map { align(src, out, it) ?: return false }
        return kept.any { badSpans(src, it).isEmpty() }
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
