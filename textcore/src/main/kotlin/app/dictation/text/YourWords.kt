package app.dictation.text

/**
 * The user's own words ("Your words"): names and terms the speech model often
 * gets nearly right. Exact "heard = written" pairs are handled by the
 * formatter's replacements; this file adds the two things a plain list can't:
 *
 * - [NameFixer] corrects near-miss spellings of a listed word ("Okafore",
 *   "Oka for" -> "Okafor") without touching ordinary words.
 * - [WordLearner] reads a correction the user made to a transcript and
 *   suggests what to add to the list, so the list grows from use.
 *
 * A port of mac/Sources/DictationText/YourWords.swift. Keep the two the same.
 */
object NameFixer {
    /**
     * Fixes near-miss spellings of [terms] in [text]. Only single-word terms of
     * five letters or more take part, and only capitalized words in the text
     * are changed, so "grand" never turns into "Grant". A capitalized word at
     * the start of a sentence is left alone when it is a common English word.
     */
    fun fix(text: String, terms: List<String>): String {
        val names = terms.map { it.trim() }
            .filter { n -> n.length >= 5 && !n.contains(' ') && n.all { it.isLetter() || it == '-' || it == '\'' } }
        if (names.isEmpty()) return text
        val pieces = split(text)
        val out = StringBuilder()
        var i = 0
        while (i < pieces.size) {
            val p = pieces[i]
            if (!p.isWord) { out.append(p.text); i++; continue }
            // Two words the model split apart ("Mc Donald", "Oka for").
            if (i + 2 < pieces.size && pieces[i + 1].text == " " && pieces[i + 2].isWord) {
                val hit = match(p.text + pieces[i + 2].text, names, p.sentenceStart, joined = true)
                if (hit != null) { out.append(hit); i += 3; continue }
            }
            out.append(match(p.text, names, p.sentenceStart, joined = false) ?: p.text)
            i++
        }
        return out.toString()
    }

    /** The listed name this word is a near miss of, or null. */
    internal fun match(word: String, names: List<String>, sentenceStart: Boolean, joined: Boolean): String? {
        val first = word.firstOrNull() ?: return null
        if (!first.isUpperCase()) return null
        var core = word
        var tail = ""
        for (s in listOf("'s", "\u2019s")) {
            if (core.endsWith(s) && core.length > s.length + 3) { core = core.dropLast(s.length); tail = s }
        }
        val lw = core.lowercase()
        // A short word is too often a different real name ("Mike" is not "Mikel").
        if (lw.length < (if (joined) 4 else 5)) return null
        if (!joined && sentenceStart && lw in CommonWords.set) return null
        var best: Pair<String, Int>? = null
        for (n in names) {
            val ln = n.lowercase()
            if (ln == lw) return if (joined) n + tail else null
            if (ln.first() != lw.first()) continue
            val allowed = if (ln.length >= 8) 2 else 1
            if (kotlin.math.abs(ln.length - lw.length) > allowed) continue
            val d = distance(lw, ln)
            if (d <= allowed && (best == null || d < best.second)) best = n to d
        }
        val b = best ?: return null
        // A common word stays itself even capitalized ("Grand Canyon").
        if (!joined && lw in CommonWords.set) return null
        return b.first + tail
    }

    internal data class Piece(val text: String, val isWord: Boolean, val sentenceStart: Boolean)

    internal fun split(text: String): List<Piece> {
        val out = ArrayList<Piece>()
        val cur = StringBuilder()
        var inWord = false
        var start = true
        fun flush() {
            if (cur.isEmpty()) return
            val s = cur.toString()
            out.add(Piece(s, inWord, inWord && start))
            if (inWord) start = false else if (s.any { it in ".!?\n" }) start = true
            cur.setLength(0)
        }
        for (ch in text) {
            val w = ch.isLetter() || ((ch == '\'' || ch == '\u2019' || ch == '-') && inWord)
            if (w != inWord) { flush(); inWord = w }
            cur.append(ch)
        }
        flush()
        return out
    }

    /**
     * Edit distance between two short strings, counting a swap of two
     * neighbouring letters as one edit ("Siobahn" is one off "Siobhan").
     */
    internal fun distance(a: String, b: String): Int {
        if (a.isEmpty()) return b.length
        if (b.isEmpty()) return a.length
        val d = Array(a.length + 1) { IntArray(b.length + 1) }
        for (i in 0..a.length) d[i][0] = i
        for (j in 0..b.length) d[0][j] = j
        for (i in 1..a.length) {
            for (j in 1..b.length) {
                var v = minOf(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + if (a[i - 1] == b[j - 1]) 0 else 1)
                if (i > 1 && j > 1 && a[i - 1] == b[j - 2] && a[i - 2] == b[j - 1]) v = minOf(v, d[i - 2][j - 2] + 1)
                d[i][j] = v
            }
        }
        return d[a.length][b.length]
    }
}

object WordLearner {
    data class Suggestion(val heard: String, val written: String) {
        /**
         * As a "Your words" line: "heard = written", or just the word when only
         * its spelling or capitals changed.
         */
        val entry: String
            get() = if (heard.lowercase() == written.lowercase()) written else "$heard = $written"
    }

    /**
     * What to add to "Your words" after the user changed [original] into
     * [edited]: each changed span of up to three words whose new form has a
     * name-like word (capitalized past the sentence start, or not a common
     * word). Ordinary rewording suggests nothing. Words already in [known]
     * (lower case) are skipped.
     */
    fun suggestions(original: String, edited: String, known: Set<String> = emptySet()): List<Suggestion> {
        val a = words(original)
        val b = words(edited)
        val out = ArrayList<Suggestion>()
        for ((ra, rb) in changes(a.map { it.lowercase() }, b.map { it.lowercase() })) {
            val heard = a.subList(ra.first, ra.last + 1)
            val written = b.subList(rb.first, rb.last + 1)
            if (heard.isEmpty() || written.isEmpty() || heard.size > 3 || written.size > 3) continue
            val w = written.joinToString(" ")
            val h = heard.joinToString(" ")
            if (w.lowercase() in known) continue
            val nameLike = written.any { word ->
                val l = word.lowercase()
                (word.first().isUpperCase() && l !in CommonWords.set) ||
                    (l.length >= 4 && l !in CommonWords.set && word.any { it.isUpperCase() })
            }
            if (!nameLike) continue
            val s = Suggestion(h, w)
            if (s !in out) out.add(s)
        }
        // Only the capitals changed ("okafor" -> "Okafor"): the diff sees no change
        // in lower case, so look for those word by word.
        if (a.size == b.size) {
            for ((x, y) in a.zip(b)) {
                if (x != y && x.lowercase() == y.lowercase() && y.first().isUpperCase() &&
                    y.lowercase() !in CommonWords.set && y.lowercase() !in known
                ) {
                    val s = Suggestion(x, y)
                    if (s !in out) out.add(s)
                }
            }
        }
        return out
    }

    internal fun words(text: String): List<String> =
        NameFixer.split(text).filter { it.isWord }.map { it.text.trimEnd('\'', '\u2019', '-') }.filter { it.isNotEmpty() }

    /** Changed spans between two word lists, from their longest common subsequence. Ranges may be empty. */
    internal fun changes(a: List<String>, b: List<String>): List<Pair<IntRange, IntRange>> {
        val n = a.size
        val m = b.size
        val lcs = Array(n + 1) { IntArray(m + 1) }
        for (i in n - 1 downTo 0) for (j in m - 1 downTo 0) {
            lcs[i][j] = if (a[i] == b[j]) lcs[i + 1][j + 1] + 1 else maxOf(lcs[i + 1][j], lcs[i][j + 1])
        }
        val out = ArrayList<Pair<IntRange, IntRange>>()
        var i = 0; var j = 0; var si = 0; var sj = 0
        while (i < n || j < m) {
            if (i < n && j < m && a[i] == b[j]) {
                if (si < i || sj < j) out.add(si until i to (sj until j))
                i++; j++; si = i; sj = j
            } else if (j < m && (i == n || lcs[i][j + 1] >= lcs[i + 1][j])) {
                j++
            } else {
                i++
            }
        }
        if (si < n || sj < m) out.add(si until n to (sj until m))
        return out
    }
}

/**
 * Common English words that look like names when capitalized. Kept short: it
 * only has to stop near-miss fixes and suggestions on everyday words.
 */
internal object CommonWords {
    val set: Set<String> = """
        about above after again against also always among another answer around asked away back because
        become been before began begin being below best better between big black both bring brought build
        built call came can't care carry case cause certain change check city clear close cold come coming
        could country course dark days didn't different does doesn't doing done don't down during each
        early earth east easy either else end enough even ever every eyes face fact family far father feel
        feet field find fine fire first five food form found four free friday friend from front full game
        gave general give given going gone good got grand grant great green ground group grow half hand
        hard have having head hear heard heart heavy help here high hold home hope horse hour house however
        hundred idea important inside instead just keep kept kind king knew know land large last later
        learn least leave left less letter life light like line list little live long look made main make
        many mark matter maybe mean might mind miss monday money month more morning most mother move much
        music must name near need never next night nothing notice number often once only open order other
        over own page paper part pass past people perhaps person place plan play point power press pretty
        probably problem program pull put question quick quite rain rather read ready real really reason
        red remember rest right river road rock room round rule run said same saturday saw say school sea
        second see seem seen self send sense sent set seven several shall short should show side since sing
        six small snow some something sometimes soon sound south space speak spring stand start state still
        stop story street strong study such summer sun sunday sure table take talk tell than thank thanks
        that their them then there these they thing things think thirty this those though thought three
        through thursday time today together told took town tree true try tuesday turn twenty under until
        upon used very voice walk want warm was watch water ways wednesday week well went were west what
        when where which while white whole whose why will wind winter with within without woman women
        wonder word words work world would write year yes yet young your april august december february
        january july june march november october september may will hello dear sorry please okay great
        happy hope love sweet honey baby buddy brother sister mom dad grandma grandpa uncle aunt doctor sir
        madam team boss guys everyone anyone someone nobody
    """.trimIndent().split(Regex("\\s+")).filter { it.isNotEmpty() }.toSet()
}
