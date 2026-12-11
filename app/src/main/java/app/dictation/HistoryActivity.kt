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
import android.widget.Toast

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
            hint = "Search"
            setHintTextColor(p.textFaint)
            setTextColor(p.text)
            background = rounded(p.surface, dp(24).toFloat())
            setPadding(dp(20), dp(12), dp(20), dp(12))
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
        val q = search.text.toString().trim().lowercase()
        val items = history.all().filter { q.isEmpty() || it.text.lowercase().contains(q) }
        if (items.isEmpty()) {
            list.addView(TextView(this).apply {
                text = if (q.isEmpty()) "Your transcripts will show up here." else "No matches."
                setTextColor(p.textMuted)
                setPadding(dp(8), dp(24), 0, 0)
            })
            return
        }
        items.take(200).forEach { e ->
            val card = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                background = rounded(p.surface, dp(20).toFloat())
                setPadding(dp(16), dp(14), dp(16), dp(14))
                addView(TextView(this@HistoryActivity).apply {
                    text = DateUtils.getRelativeTimeSpanString(e.time)
                    textSize = 12f
                    setTextColor(p.textMuted)
                })
                addView(TextView(this@HistoryActivity).apply {
                    text = e.text.trim()
                    textSize = 16f
                    setTextColor(p.text)
                    setLineSpacing(0f, 1.2f)
                    setPadding(0, dp(4), 0, 0)
                })
                isClickable = true
                setOnClickListener {
                    getSystemService(ClipboardManager::class.java).setPrimaryClip(ClipData.newPlainText("Dictation", e.text))
                    Toast.makeText(this@HistoryActivity, "Copied", Toast.LENGTH_SHORT).show()
                }
                setOnLongClickListener {
                    history.delete(e)
                    render()
                    Toast.makeText(this@HistoryActivity, "Deleted", Toast.LENGTH_SHORT).show()
                    true
                }
            }
            list.addView(card, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { topMargin = dp(10) })
        }
        list.addView(TextView(this).apply {
            text = "Tap to copy. Long-press to delete."
            textSize = 12f
            setTextColor(p.textFaint)
            setPadding(dp(8), dp(12), 0, 0)
        })
    }
}
