package app.dictation

import android.app.Activity
import android.content.ClipData
import android.content.ClipboardManager
import android.os.Bundle
import android.text.Editable
import android.text.InputType
import android.text.TextWatcher
import android.text.format.DateUtils
import android.view.ViewGroup.LayoutParams.MATCH_PARENT
import android.view.ViewGroup.LayoutParams.WRAP_CONTENT
import android.view.WindowInsetsController
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.TextView
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.drawable.RippleDrawable
import android.text.TextUtils
import android.view.Gravity
import android.widget.Toast
import app.dictation.text.HistoryTools

/** Past transcripts. Tap one to copy it, long-press to delete it. */
class HistoryActivity : Activity() {

    private lateinit var history: History
    private lateinit var page: Page
    private lateinit var list: LinearLayout
    private lateinit var search: EditText

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        history = History(this)
        page = Page(this, "History") { finish() }
        val p = page.p
        search = EditText(this).apply {
            hint = "Search your transcripts"
            setHintTextColor(p.textFaint)
            setTextColor(p.text)
            style(Type.BODY, p.onSurface)
            setHintTextColor(p.textFaint)
            background = rounded(p.surfaceContainerHigh, dp(28).toFloat())
            setPadding(dp(20), dp(14), dp(20), dp(14))
            inputType = InputType.TYPE_CLASS_TEXT
            addTextChangedListener(object : TextWatcher {
                override fun beforeTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
                override fun onTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
                override fun afterTextChanged(s: Editable?) = render()
            })
        }
        page.content.addView(search, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { topMargin = dp(8) })
        list = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        page.content.addView(list)
        setContentView(page.root)
        if (!p.dark) {
            val light = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or
                WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
            window.insetsController?.setSystemBarsAppearance(light, light)
        }
        render()
    }

    private fun render() {
        val p = page.p
        list.removeAllViews()
        val q = search.text.toString().trim()
        val all = history.all()
        val items = all.filter { q.isEmpty() || HistoryTools.matches(HistoryTools.Item(it.time, it.text), q) }
        if (q.isEmpty() && all.isNotEmpty()) list.addView(statsCard(all))
        if (items.isEmpty()) {
            list.addView(label(
                if (q.isEmpty()) "Your transcripts will show up here. They stay on this phone." else "No matches.",
                Type.BODY, p.onSurfaceVariant,
            ).apply {
                gravity = Gravity.CENTER
                setPadding(dp(24), dp(48), dp(24), 0)
            }, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
            return
        }
        var lastDay = ""
        items.take(200).forEach { e ->
            val day = dayLabel(e.time)
            if (day != lastDay) {
                lastDay = day
                list.addView(label(day, Type.LABEL, p.primary).apply {
                    setPadding(dp(16), dp(24), 0, dp(8))
                })
            }
            val card = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                background = RippleDrawable(
                    ColorStateList.valueOf(p.ripple),
                    rounded(p.surfaceContainer, dp(20).toFloat()),
                    rounded(Color.WHITE, dp(20).toFloat()),
                )
                setPadding(dp(18), dp(14), dp(6), dp(4))
            }
            card.addView(label(e.text.trim(), Type.BODY, p.onSurface).apply {
                maxLines = 8
                ellipsize = TextUtils.TruncateAt.END
                setPadding(0, 0, dp(12), 0)
            })
            val row = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER_VERTICAL
            }
            val words = e.text.split(Regex("\\s+")).count { it.isNotBlank() }
            row.addView(label(
                DateUtils.formatDateTime(this, e.time, DateUtils.FORMAT_SHOW_TIME) + " · " +
                    (if (words == 1) "1 word" else "$words words"),
                Type.CAPTION, p.textFaint,
            ), LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
            row.addView(iconButton(p, R.drawable.ic_copy, "Copy") { copy(e) }, LinearLayout.LayoutParams(dp(44), dp(44)))
            row.addView(iconButton(p, R.drawable.ic_close, "Delete") {
                history.delete(e)
                render()
            }, LinearLayout.LayoutParams(dp(44), dp(44)))
            card.addView(row, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { topMargin = dp(6) })
            card.isClickable = true
            card.setOnClickListener { copy(e) }
            list.addView(card, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { bottomMargin = dp(8) })
        }
        list.addView(label("Tap a transcript to copy it.", Type.CAPTION, p.textFaint).apply {
            gravity = Gravity.CENTER
            setPadding(0, dp(16), 0, 0)
        }, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
    }

    /** Totals across your dictations, like the Mac app's History page. */
    private fun statsCard(all: List<History.Entry>): LinearLayout {
        val p = page.p
        val st = HistoryTools.stats(all.map { HistoryTools.Item(it.time, it.text, it.seconds) })
        val card = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            background = rounded(p.surfaceContainer, dp(20).toFloat())
            setPadding(dp(8), dp(14), dp(8), dp(14))
        }
        fun cell(value: String, name: String) {
            val c = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL; gravity = Gravity.CENTER }
            c.addView(label(value, Type.TITLE, p.onSurface).apply { gravity = Gravity.CENTER })
            c.addView(label(name, Type.CAPTION, p.textFaint).apply { gravity = Gravity.CENTER })
            card.addView(c, LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
        }
        cell("%,d".format(st.words), "words")
        cell("%,d".format(st.wordsThisWeek), "this week")
        if (st.wordsPerMinute > 0) cell("${st.wordsPerMinute}", "words a minute")
        cell(if (st.streakDays == 1) "1 day" else "${st.streakDays} days", "streak")
        card.layoutParams = LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { topMargin = dp(12) }
        return card
    }

    private fun copy(e: History.Entry) {
        getSystemService(ClipboardManager::class.java).setPrimaryClip(ClipData.newPlainText("Dictation", e.text))
        Toast.makeText(this, "Copied", Toast.LENGTH_SHORT).show()
    }

    private fun dayLabel(t: Long): String = when {
        DateUtils.isToday(t) -> "Today"
        DateUtils.isToday(t + DateUtils.DAY_IN_MILLIS) -> "Yesterday"
        else -> DateUtils.formatDateTime(this, t, DateUtils.FORMAT_SHOW_DATE or DateUtils.FORMAT_SHOW_WEEKDAY or DateUtils.FORMAT_ABBREV_ALL)
    }
}
