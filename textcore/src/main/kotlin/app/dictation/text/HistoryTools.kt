package app.dictation.text

import java.text.Normalizer
import java.time.Instant
import java.time.LocalDate
import java.time.ZoneId
import kotlin.math.max
import kotlin.math.roundToInt

/** Search and totals for past dictations, as in the Mac app's HistoryTools. */
object HistoryTools {
    data class Item(val time: Long, val text: String, val audioSeconds: Double = 0.0)

    data class Stats(
        val dictations: Int = 0,
        val words: Int = 0,
        val minutesSpoken: Double = 0.0,
        /** Words per minute while talking. */
        val wordsPerMinute: Int = 0,
        /** Typing the same words at 40 words a minute, minus the time spent talking. */
        val minutesSaved: Int = 0,
        val wordsThisWeek: Int = 0,
        /** Days in a row, ending today or yesterday, with at least one dictation. */
        val streakDays: Int = 0,
    )

    private const val TYPING_WPM = 40.0

    private fun fold(s: String) =
        Normalizer.normalize(s, Normalizer.Form.NFD).replace(Regex("\\p{M}+"), "").lowercase()

    /** True when every word of [query] is in the text, ignoring case and accents ("cafe" finds "Café"). */
    fun matches(item: Item, query: String): Boolean {
        val hay = fold(item.text)
        return fold(query).split(Regex("\\s+")).filter { it.isNotEmpty() }.all { hay.contains(it) }
    }

    fun countWords(s: String): Int =
        s.split(Regex("\\s+")).count { w -> w.any { it.isLetterOrDigit() } }

    fun stats(items: List<Item>, now: Long = System.currentTimeMillis(), zone: ZoneId = ZoneId.systemDefault()): Stats {
        var words = 0
        var minutes = 0.0
        var week = 0
        val weekAgo = now - 7L * 24 * 3600 * 1000
        val days = mutableSetOf<LocalDate>()
        for (i in items) {
            val w = countWords(i.text)
            words += w
            minutes += i.audioSeconds / 60
            if (i.time in (weekAgo + 1)..now) week += w
            days.add(Instant.ofEpochMilli(i.time).atZone(zone).toLocalDate())
        }
        val wpm = if (minutes > 0) (words / minutes).roundToInt() else 0
        val saved = max(0, (words / TYPING_WPM - minutes).roundToInt())
        var day = Instant.ofEpochMilli(now).atZone(zone).toLocalDate()
        if (day !in days) day = day.minusDays(1)
        var streak = 0
        while (day in days) { streak++; day = day.minusDays(1) }
        return Stats(items.size, words, minutes, wpm, saved, week, streak)
    }
}
