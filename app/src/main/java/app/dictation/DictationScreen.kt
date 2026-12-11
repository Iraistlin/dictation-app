package app.dictation

import android.content.Context
import android.text.InputType
import android.view.Gravity
import android.view.View
import android.view.ViewGroup.LayoutParams.MATCH_PARENT
import android.view.ViewGroup.LayoutParams.WRAP_CONTENT
import android.view.WindowInsets
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView
import android.content.res.ColorStateList

/**
 * The main screen: the text takes the middle, one big button sits at the
 * bottom where a thumb reaches it, and everything else stays out of the way.
 * Built in code so a test can draw it without a phone.
 */
class DictationScreen(private val context: Context) {

    interface Actions {
        fun onRecord()
        fun onPickMic()
        fun onHistory()
        fun onSettings()
        fun onCopy()
        fun onShare()
        fun onClear()
        fun onDownload()
        fun onPlayLast()
    }

    enum class Tone { NORMAL, LIVE, WARN, GOOD }

    val p = Palette(context)
    var actions: Actions? = null

    val root: FrameLayout
    val text: EditText
    val record: RecordButton
    val meter: LevelMeter
    private val micChip: TextView
    private val status: TextView
    private val textActions: LinearLayout
    private val problem: LinearLayout
    private val problemText: TextView
    private val setup: LinearLayout
    private val setupStatus: TextView
    private val setupBar: ProgressBar
    private val setupButton: TextView

    init {
        val c = context
        root = FrameLayout(c).apply { setBackgroundColor(p.background) }
        val col = LinearLayout(c).apply { orientation = LinearLayout.VERTICAL }
        root.addView(col, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        // Top bar: name on the left, history and settings on the right.
        val bar = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(c.dp(20), c.dp(8), c.dp(8), 0)
        }
        bar.addView(TextView(c).apply {
            text = "Dictation"
            textSize = 22f
            typeface = MEDIUM
            setTextColor(p.text)
        }, LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
        bar.addView(c.iconButton(p, R.drawable.ic_history, "History") { actions?.onHistory() },
            LinearLayout.LayoutParams(c.dp(48), c.dp(48)))
        bar.addView(c.iconButton(p, R.drawable.ic_settings, "Settings") { actions?.onSettings() },
            LinearLayout.LayoutParams(c.dp(48), c.dp(48)))
        col.addView(bar, LinearLayout.LayoutParams(MATCH_PARENT, c.dp(64)))

        // Which mic is in use, one tap to change it.
        micChip = c.pill(p, "Phone mic", R.drawable.ic_mic) { actions?.onPickMic() }
        val arrow = c.getDrawable(R.drawable.ic_dropdown)!!.mutate().apply {
            setTint(p.textMuted)
            setBounds(0, 0, c.dp(20), c.dp(20))
        }
        micChip.setCompoundDrawablesRelative(micChip.compoundDrawablesRelative[0], null, arrow, null)
        micChip.setPadding(c.dp(12), 0, c.dp(8), 0)
        col.addView(micChip, LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply {
            marginStart = c.dp(16)
            topMargin = c.dp(4)
        })

        // The text, front and center.
        val middle = FrameLayout(c)
        text = EditText(c).apply {
            hint = "Tap the mic and start talking.\n\nSay \"new line\", \"new paragraph\", \"period\" or \"scratch that\" as you go."
            setHintTextColor(p.textFaint)
            setTextColor(p.text)
            textSize = 21f
            setLineSpacing(0f, 1.25f)
            gravity = Gravity.TOP or Gravity.START
            background = null
            setPadding(c.dp(20), c.dp(16), c.dp(20), c.dp(16))
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_MULTI_LINE or
                InputType.TYPE_TEXT_FLAG_CAP_SENTENCES
            isVerticalScrollBarEnabled = true
        }
        middle.addView(text, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        // First run: a card that downloads the model.
        setup = LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            background = rounded(p.surface, c.dp(24).toFloat())
            setPadding(c.dp(24), c.dp(24), c.dp(24), c.dp(24))
            visibility = View.GONE
        }
        setup.addView(TextView(c).apply {
            text = "One-time setup"
            textSize = 20f
            typeface = MEDIUM
            setTextColor(p.text)
        })
        setupStatus = TextView(c).apply {
            text = "Download the speech model once. After that, everything runs on your phone, even offline."
            textSize = 15f
            setLineSpacing(0f, 1.2f)
            setTextColor(p.textMuted)
            setPadding(0, c.dp(8), 0, c.dp(16))
        }
        setup.addView(setupStatus)
        setupBar = ProgressBar(c, null, android.R.attr.progressBarStyleHorizontal).apply {
            max = 1000
            progressTintList = ColorStateList.valueOf(p.accent)
            visibility = View.GONE
        }
        setup.addView(setupBar, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply {
            bottomMargin = c.dp(12)
        })
        setupButton = c.pill(p, "Download speech model · 481 MB", filled = true) { actions?.onDownload() }
        setupButton.gravity = Gravity.CENTER
        setupButton.minHeight = c.dp(48)
        setup.addView(setupButton, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        middle.addView(setup, FrameLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, Gravity.CENTER).apply {
            setMargins(c.dp(16), 0, c.dp(16), 0)
        })
        col.addView(middle, LinearLayout.LayoutParams(MATCH_PARENT, 0, 1f))

        // Copy, share and clear, shown once there's text.
        textActions = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            visibility = View.GONE
        }
        fun action(label: String, icon: Int, f: () -> Unit) {
            textActions.addView(c.pill(p, label, icon, onClick = f), LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply {
                marginStart = c.dp(4)
                marginEnd = c.dp(4)
            })
        }
        action("Copy", R.drawable.ic_copy) { actions?.onCopy() }
        action("Share", R.drawable.ic_share) { actions?.onShare() }
        action("Clear", R.drawable.ic_close) { actions?.onClear() }
        col.addView(textActions, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply {
            bottomMargin = c.dp(8)
        })

        // A card that says plainly why nothing was heard, with what to try.
        problem = LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            background = rounded(p.surface, c.dp(20).toFloat(), c.dp(1), p.warn)
            setPadding(c.dp(16), c.dp(14), c.dp(16), c.dp(12))
            visibility = View.GONE
        }
        problemText = TextView(c).apply {
            textSize = 15f
            setLineSpacing(0f, 1.2f)
            setTextColor(p.text)
        }
        problem.addView(problemText)
        val problemRow = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            setPadding(0, c.dp(10), 0, 0)
        }
        problemRow.addView(c.pill(p, "Play recording", R.drawable.ic_play) { actions?.onPlayLast() })
        problemRow.addView(c.pill(p, "Change mic", R.drawable.ic_headset) { actions?.onPickMic() },
            LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply { marginStart = c.dp(8) })
        problem.addView(problemRow)
        col.addView(problem, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply {
            setMargins(c.dp(16), 0, c.dp(16), c.dp(8))
        })

        // Bottom: what's happening, the voice meter and the button.
        status = TextView(c).apply {
            textSize = 14f
            gravity = Gravity.CENTER
            setTextColor(p.textMuted)
            setPadding(c.dp(24), 0, c.dp(24), 0)
        }
        col.addView(status, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        meter = LevelMeter(c, p)
        col.addView(meter, LinearLayout.LayoutParams(MATCH_PARENT, c.dp(36)).apply {
            topMargin = c.dp(8)
        })
        record = RecordButton(c, p).apply { setOnClickListener { actions?.onRecord() } }
        col.addView(record, LinearLayout.LayoutParams(MATCH_PARENT, c.dp(136)).apply {
            bottomMargin = c.dp(12)
        })

        root.setOnApplyWindowInsetsListener { v, insets ->
            val b = insets.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.ime())
            v.setPadding(b.left, b.top, b.right, b.bottom)
            insets
        }
    }

    fun setMic(label: String, kind: Mics.Kind) {
        micChip.text = label
        val icon = if (kind == Mics.Kind.PHONE) R.drawable.ic_mic else R.drawable.ic_headset
        val d = context.getDrawable(icon)!!.mutate().apply {
            setTint(p.textMuted)
            setBounds(0, 0, context.dp(18), context.dp(18))
        }
        micChip.setCompoundDrawablesRelative(d, null, micChip.compoundDrawablesRelative[2], null)
    }

    fun setStatus(message: String, tone: Tone = Tone.NORMAL) {
        status.text = message
        status.setTextColor(
            when (tone) {
                Tone.NORMAL -> p.textMuted
                Tone.LIVE -> p.record
                Tone.WARN -> p.warn
                Tone.GOOD -> p.good
            }
        )
    }

    fun showProblem(message: String?) {
        problem.visibility = if (message == null) View.GONE else View.VISIBLE
        problemText.text = message ?: ""
    }

    fun refreshTextActions() {
        textActions.visibility = if (text.text.isNullOrBlank() || setup.visibility == View.VISIBLE) View.GONE else View.VISIBLE
    }

    /** Shows or hides the first-run download card. */
    fun showSetup(show: Boolean) {
        setup.visibility = if (show) View.VISIBLE else View.GONE
        text.visibility = if (show) View.INVISIBLE else View.VISIBLE
        refreshTextActions()
    }

    fun setDownload(message: String, fraction: Float?, buttonLabel: String?, buttonEnabled: Boolean) {
        setupStatus.text = message
        setupBar.visibility = if (fraction == null) View.GONE else View.VISIBLE
        if (fraction != null) setupBar.progress = (fraction * 1000).toInt()
        if (buttonLabel != null) setupButton.text = buttonLabel
        setupButton.visibility = if (buttonLabel == null) View.GONE else View.VISIBLE
        setupButton.isEnabled = buttonEnabled
        setupButton.alpha = if (buttonEnabled) 1f else 0.5f
    }
}
