package app.dictation

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject

/** Past transcripts, newest first, kept on the phone. */
class History(context: Context) {
    data class Entry(val time: Long, val text: String, val seconds: Double = 0.0)

    private val prefs = context.getSharedPreferences("history", Context.MODE_PRIVATE)

    fun all(): List<Entry> {
        val arr = JSONArray(prefs.getString("items", "[]"))
        return (0 until arr.length()).map {
            val o = arr.getJSONObject(it)
            Entry(o.getLong("t"), o.getString("x"), o.optDouble("a", 0.0))
        }
    }

    fun add(text: String, seconds: Double = 0.0) {
        if (text.isBlank()) return
        save(listOf(Entry(System.currentTimeMillis(), text, seconds)) + all().take(499))
    }

    fun delete(entry: Entry) = save(all().filterNot { it.time == entry.time && it.text == entry.text })

    private fun save(items: List<Entry>) {
        val arr = JSONArray()
        items.forEach { arr.put(JSONObject().put("t", it.time).put("x", it.text).put("a", it.seconds)) }
        prefs.edit().putString("items", arr.toString()).apply()
    }
}
