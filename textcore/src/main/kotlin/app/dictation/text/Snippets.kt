package app.dictation.text

/**
 * Snippets: say a short cue, get saved text ("my address" -> the full address).
 *
 * Stored one per line as "cue = text"; "\n" in the text is a line break.
 * A snippet fires when the whole dictation is the cue, or when the cue follows
 * "insert" or "paste" anywhere ("thanks, insert my signature").
 *
 * A port of mac/Sources/DictationText/Snippets.swift. Keep the two the same.
 */
class Snippets(val entries: List<Entry> = emptyList()) {
    data class Entry(val cue: String, val text: String)

    /** The dictation with snippets put in, or null when no snippet was said. */
    fun expand(dictated: String): String? {
        if (entries.isEmpty()) return null
        val whole = key(dictated)
        // Longest cue first, so "my work address" wins over "my address".
        val sorted = entries.sortedByDescending { key(it.cue).length }
        sorted.firstOrNull { key(it.cue) == whole }?.let { return it.text }

        var text = dictated
        var hit = false
        for (e in sorted) {
            val cue = key(e.cue).split(" ").joinToString("[\\s,.]+") { Regex.escape(it) }
            // "insert my signature" or "paste my signature", with the punctuation around it.
            val re = Regex("(?i)(^|[\\s,.;:!?])(?:insert|paste)[\\s,]+$cue\\b[.!?,]?")
            if (!re.containsMatchIn(text)) continue
            text = re.replace(text) { m -> m.groupValues[1] + e.text }
            hit = true
        }
        return if (hit) text else null
    }

    companion object {
        fun parse(raw: String): Snippets {
            val out = ArrayList<Entry>()
            for (line in raw.split("\n")) {
                val eq = line.indexOf('=')
                if (eq < 0) continue
                val cue = line.substring(0, eq).trim()
                val text = line.substring(eq + 1).trim().replace("\\n", "\n")
                if (key(cue).isEmpty() || text.isEmpty()) continue
                out.add(Entry(cue, text))
            }
            return Snippets(out)
        }

        /** Lower case words only, for matching what was said against a cue. */
        internal fun key(s: String): String =
            s.lowercase().replace('’', '\'')
                .split(Regex("[^\\p{L}\\p{N}']+"))
                .filter { it.isNotEmpty() }
                .joinToString(" ")
    }
}
