package app.dictation

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject

/** Past transcripts, newest first, kept on the phone. */
class History(context: Context) {
    data class Entry(val time: Long, val text: String)

    private val prefs = context.getSharedPreferences("history", Context.MODE_PRIVATE)

    fun all(): List<Entry> {
        val arr = JSONArray(prefs.getString("items", "[]"))
        return (0 until arr.length()).map {
            val o = arr.getJSONObject(it)
            Entry(o.getLong("t"), o.getString("x"))
        }
    }

    fun add(text: String) {
        if (text.isBlank()) return
        save(listOf(Entry(System.currentTimeMillis(), text)) + all().take(499))
    }

    fun delete(entry: Entry) = save(all().filterNot { it.time == entry.time && it.text == entry.text })

    private fun save(items: List<Entry>) {
        val arr = JSONArray()
        items.forEach { arr.put(JSONObject().put("t", it.time).put("x", it.text)) }
        prefs.edit().putString("items", arr.toString()).apply()
    }
}
