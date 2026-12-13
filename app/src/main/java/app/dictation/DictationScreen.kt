package app.dictation

import android.content.Context
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.drawable.RippleDrawable
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.text.InputType
import android.text.TextUtils
import android.view.Gravity
import android.view.HapticFeedbackConstants
import android.view.View
import android.view.ViewGroup.LayoutParams.MATCH_PARENT
import android.view.ViewGroup.LayoutParams.WRAP_CONTENT
import android.view.WindowInsets
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView

/**
 * The main screen.
 *
 * - Top: which mic is in use (one tap to change it), History and Settings.
 * - Middle: the text, on a rounded card. While empty, the card says what to
 *   do and which voice commands work.
 * - Bottom: a dock where the thumb rests. The record button sits in the
 *   middle, Share on the left and Copy on the right, so the most common
 *   thing after talking (copy it) is one tap.
 *
 * Built in code, so a test can draw it without a phone.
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
    private val empty: LinearLayout
    private val footer: LinearLayout
    private val wordCount: TextView
    private val rewriteRow: FlowRow
    private val footerSpacer: View
    private val problem: LinearLayout
    private val problemText: TextView
    private val setup: LinearLayout
    private val setupStatus: TextView
    private val setupBar: ProgressBar
    private val setupButton: TextView
    private val shareButton: ImageView
    private val shareLabel: TextView
    private val copyButton: ImageView
    private val copyLabel: TextView
    private val main = Handler(Looper.getMainLooper())

    init {
        val c = context
        root = FrameLayout(c).apply { setBackgroundColor(p.background) }
        val col = LinearLayout(c).apply { orientation = LinearLayout.VERTICAL }
        root.addView(col, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        // ---- Top bar: mic on the left, History and Settings on the right.
        val bar = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(c.dp(12), c.dp(8), c.dp(8), c.dp(4))
        }
        micChip = TextView(c).apply {
            style(Type.LABEL, p.onSurface)
            gravity = Gravity.CENTER_VERTICAL
            minHeight = c.dp(40)
            setPadding(c.dp(12), 0, c.dp(12), 0)
            compoundDrawablePadding = c.dp(8)
            maxLines = 1
            ellipsize = TextUtils.TruncateAt.END
            maxWidth = c.dp(240)
            background = RippleDrawable(
                ColorStateList.valueOf(p.ripple),
                rounded(p.surfaceContainerHigh, c.dp(20).toFloat()),
                rounded(Color.WHITE, c.dp(20).toFloat()),
            )
            isClickable = true
            contentDescription = "Change mic"
            setOnClickListener { actions?.onPickMic() }
        }
        bar.addView(micChip)
        bar.addView(View(c), LinearLayout.LayoutParams(0, 1, 1f))
        bar.addView(
            c.iconButton(p, R.drawable.ic_history, "History") { actions?.onHistory() },
            LinearLayout.LayoutParams(c.dp(48), c.dp(48)),
        )
        bar.addView(
            c.iconButton(p, R.drawable.ic_settings, "Settings") { actions?.onSettings() },
            LinearLayout.LayoutParams(c.dp(48), c.dp(48)),
        )
        col.addView(bar, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))

        // ---- The card that holds the text.
        val card = LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            background = rounded(p.surfaceContainer, c.dp(28).toFloat())
            clipToOutline = true
        }
        val area = FrameLayout(c)
        text = EditText(c).apply {
            style(Type.TRANSCRIPT, p.onSurface)
            gravity = Gravity.TOP or Gravity.START
            background = null
            setPadding(c.dp(24), c.dp(24), c.dp(24), c.dp(16))
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_MULTI_LINE or
                InputType.TYPE_TEXT_FLAG_CAP_SENTENCES
            isVerticalScrollBarEnabled = true
            highlightColor = Palette.withAlpha(p.primary, 0.3f)
        }
        area.addView(text, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))

        // Empty: what to do, and what you can say. Taps go through to the text.
        empty = LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(c.dp(28), 0, c.dp(28), 0)
        }
        empty.addView(c.label("Tap the mic and talk", Type.HEADLINE, p.onSurface).apply { gravity = Gravity.CENTER })
        empty.addView(
            c.label(
                "Your words show up here, punctuated and cleaned up. Nothing leaves your phone.",
                Type.BODY_SMALL,
                p.onSurfaceVariant,
            ).apply {
                gravity = Gravity.CENTER
                setPadding(0, c.dp(12), 0, c.dp(28))
            },
        )
        empty.addView(
            c.label("YOU CAN SAY", Type.CAPTION, p.textFaint).apply {
                gravity = Gravity.CENTER
                setPadding(0, 0, 0, c.dp(12))
            },
            LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT),
        )
        val commands = FlowRow(c, c.dp(8), c.dp(8))
        listOf("new line", "new paragraph", "period", "comma", "question mark", "scratch that")
            .forEach { commands.addView(c.tag(p, it)) }
        empty.addView(commands, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        // Shape it early: names and terms it should know are one tap away.
        empty.addView(
            c.pill(p, "Teach it names and terms", R.drawable.ic_settings, kind = ButtonKind.TEXT) {
                actions?.onSettings()
            },
            LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply { topMargin = c.dp(20) },
        )
        area.addView(empty, FrameLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, Gravity.CENTER))

        // First run: download the model.
        setup = LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(c.dp(28), 0, c.dp(28), 0)
            visibility = View.GONE
        }
        setup.addView(
            ImageView(c).apply {
                setImageResource(R.drawable.ic_mic)
                imageTintList = ColorStateList.valueOf(p.onPrimaryContainer)
                background = oval(p.primaryContainer)
                scaleType = ImageView.ScaleType.CENTER
            },
            LinearLayout.LayoutParams(c.dp(56), c.dp(56)).apply { bottomMargin = c.dp(20) },
        )
        setup.addView(c.label("One-time setup", Type.HEADLINE, p.onSurface))
        setupStatus = c.label(
            "Download the speech model once (481 MB, Wi-Fi is best). After that, everything runs on your phone, even offline, and your recordings never leave it.",
            Type.BODY,
            p.onSurfaceVariant,
        ).apply { setPadding(0, c.dp(8), 0, c.dp(20)) }
        setup.addView(setupStatus)
        setupBar = ProgressBar(c, null, android.R.attr.progressBarStyleHorizontal).apply {
            max = 1000
            progressTintList = ColorStateList.valueOf(p.primary)
            progressBackgroundTintList = ColorStateList.valueOf(p.surfaceContainerHigh)
            visibility = View.GONE
        }
        setup.addView(setupBar, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { bottomMargin = c.dp(16) })
        setupButton = c.pill(p, "Start download · 481 MB", filled = true) { actions?.onDownload() }
        setupButton.gravity = Gravity.CENTER
        setupButton.minHeight = c.dp(52)
        setup.addView(setupButton, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        area.addView(setup, FrameLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT, Gravity.CENTER))
        card.addView(area, LinearLayout.LayoutParams(MATCH_PARENT, 0, 1f))

        // Card footer: word count, room for rewrite buttons, and Clear.
        footer = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(c.dp(24), 0, c.dp(8), c.dp(8))
            visibility = View.GONE
        }
        wordCount = c.label("", Type.CAPTION, p.textFaint)
        footer.addView(wordCount)
        // Rewrite buttons wrap onto a second line rather than scroll sideways.
        // Rewrite chips get their own full-width row right under the text they
        // change, and wrap rather than scroll sideways.
        rewriteRow = FlowRow(c, c.dp(8), c.dp(8), center = false).apply {
            setPadding(c.dp(24), c.dp(4), c.dp(24), c.dp(4))
            visibility = View.GONE
        }
        footerSpacer = View(c)
        footer.addView(footerSpacer, LinearLayout.LayoutParams(0, 1, 1f))
        footer.addView(
            c.iconButton(p, R.drawable.ic_close, "Clear text") { actions?.onClear() },
            LinearLayout.LayoutParams(c.dp(44), c.dp(44)),
        )
        card.addView(rewriteRow, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        card.addView(footer, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        col.addView(
            card,
            LinearLayout.LayoutParams(MATCH_PARENT, 0, 1f).apply {
                setMargins(c.dp(12), c.dp(4), c.dp(12), 0)
            },
        )

        // ---- What went wrong, in plain words, with what to try.
        problem = LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            background = rounded(p.warnContainer, c.dp(20).toFloat())
            setPadding(c.dp(20), c.dp(16), c.dp(20), c.dp(12))
            visibility = View.GONE
        }
        problemText = c.label("", Type.BODY_SMALL, p.onSurface)
        problem.addView(problemText)
        // Wraps on a narrow screen instead of squeezing a label onto two lines.
        val problemRow = FlowRow(c, c.dp(8), c.dp(8), center = false).apply {
            setPadding(0, c.dp(12), 0, 0)
        }
        problemRow.addView(c.pill(p, "Play recording", R.drawable.ic_play, kind = ButtonKind.TONAL) { actions?.onPlayLast() })
        problemRow.addView(c.pill(p, "Change mic", R.drawable.ic_headset, kind = ButtonKind.TONAL) { actions?.onPickMic() })
        problem.addView(problemRow)
        col.addView(
            problem,
            LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply {
                setMargins(c.dp(12), c.dp(8), c.dp(12), 0)
            },
        )

        // ---- The dock: what's happening, the voice, and the buttons.
        status = c.label("", Type.LABEL, p.onSurfaceVariant).apply {
            gravity = Gravity.CENTER
            maxLines = 2
            setPadding(c.dp(24), c.dp(16), c.dp(24), 0)
        }
        col.addView(status, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        meter = LevelMeter(c, p)
        col.addView(meter, LinearLayout.LayoutParams(MATCH_PARENT, c.dp(32)).apply { topMargin = c.dp(8) })

        val dock = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            setPadding(c.dp(24), 0, c.dp(24), c.dp(8))
        }
        fun side(icon: Int, label: String, f: () -> Unit): Triple<LinearLayout, ImageView, TextView> {
            val box = LinearLayout(c).apply {
                orientation = LinearLayout.VERTICAL
                gravity = Gravity.CENTER_HORIZONTAL
            }
            val b = c.iconButton(p, icon, label, tonal = true) { f() }
            box.addView(b, LinearLayout.LayoutParams(c.dp(56), c.dp(56)))
            val t = c.label(label, Type.CAPTION, p.onSurfaceVariant).apply {
                setPadding(0, c.dp(8), 0, 0)
                gravity = Gravity.CENTER
            }
            box.addView(t, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
            return Triple(box, b, t)
        }
        val share = side(R.drawable.ic_share, "Share") { actions?.onShare() }
        val copy = side(R.drawable.ic_copy, "Copy") { actions?.onCopy() }
        shareButton = share.second
        shareLabel = share.third
        copyButton = copy.second
        copyLabel = copy.third
        record = RecordButton(c, p).apply {
            setOnClickListener {
                performHapticFeedback(HapticFeedbackConstants.CONFIRM)
                actions?.onRecord()
            }
        }
        dock.addView(share.first, LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
        dock.addView(record, LinearLayout.LayoutParams(c.dp(120), c.dp(120)))
        dock.addView(copy.first, LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
        col.addView(dock, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))

        root.setOnApplyWindowInsetsListener { v, insets ->
            val b = insets.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.ime())
            v.setPadding(b.left, b.top, b.right, b.bottom)
            insets
        }
        setMic("Phone mic", Mics.Kind.PHONE)
        refreshTextActions()
    }

    fun setMic(label: String, kind: Mics.Kind) {
        micChip.text = label
        val c = context
        val icon = if (kind == Mics.Kind.PHONE) R.drawable.ic_mic else R.drawable.ic_headset
        val d = c.getDrawable(icon)!!.mutate().apply {
            setTint(p.primary)
            setBounds(0, 0, c.dp(18), c.dp(18))
        }
        val arrow = c.getDrawable(R.drawable.ic_dropdown)!!.mutate().apply {
            setTint(p.onSurfaceVariant)
            setBounds(0, 0, c.dp(20), c.dp(20))
        }
        micChip.setCompoundDrawablesRelative(d, null, arrow, null)
    }

    fun setStatus(message: String, tone: Tone = Tone.NORMAL) {
        status.text = message
        status.setTextColor(
            when (tone) {
                Tone.NORMAL -> p.onSurfaceVariant
                Tone.LIVE -> p.record
                Tone.WARN -> p.warn
                Tone.GOOD -> p.good
            },
        )
    }

    fun showProblem(message: String?) {
        val wasShown = problem.visibility == View.VISIBLE
        problem.visibility = if (message == null) View.GONE else View.VISIBLE
        problemText.text = message ?: ""
        // Slides up into place while it fades in, so the change is noticed.
        if (message != null && !wasShown && problem.isAttachedToWindow) problem.slideIn(dy = problem.dp(12).toFloat())
    }

    /** The footer, word count, Share and Copy only come alive when there's text. */
    fun refreshTextActions() {
        val t = text.text?.toString() ?: ""
        val setupShown = setup.visibility == View.VISIBLE
        val has = t.isNotBlank() && !setupShown
        footer.visibility = if (has) View.VISIBLE else View.GONE
        empty.visibility = if (t.isEmpty() && !setupShown) View.VISIBLE else View.GONE
        val words = t.split(Regex("\\s+")).count { it.isNotBlank() }
        wordCount.text = if (words == 1) "1 word" else "$words words"
        for (v in listOf<View>(shareButton, copyButton, shareLabel, copyLabel)) {
            v.isEnabled = has
            v.alpha = if (has) 1f else 0.38f
        }
    }

    /** Briefly shows that the text is on the clipboard: Copy turns into a check. */
    fun flashCopied(label: String = "Copied") {
        copyButton.setImageResource(R.drawable.ic_check)
        copyButton.imageTintList = ColorStateList.valueOf(p.onPrimary)
        copyButton.background = oval(p.primary)
        copyLabel.text = label
        copyLabel.setTextColor(p.primary)
        main.removeCallbacksAndMessages(COPY_TOKEN)
        main.postAtTime({
            copyButton.setImageResource(R.drawable.ic_copy)
            copyButton.imageTintList = ColorStateList.valueOf(p.onSecondaryContainer)
            copyButton.background = RippleDrawable(
                ColorStateList.valueOf(p.ripple),
                oval(p.secondaryContainer),
                oval(Color.WHITE),
            )
            copyLabel.text = "Copy"
            copyLabel.setTextColor(p.onSurfaceVariant)
        }, COPY_TOKEN, SystemClock.uptimeMillis() + 1600)
    }

    /**
     * Buttons for rewrites of the text (for example Key points, Formal,
     * Short), shown in the card footer. An empty list hides the row.
     */
    fun setRewrites(labels: List<String>, onPick: (String) -> Unit) {
        rewriteRow.removeAllViews()
        for (l in labels) {
            val chip = context.pill(p, l, kind = ButtonKind.OUTLINED) { onPick(l) }.apply {
                minHeight = context.dp(36)
            }
            rewriteRow.addView(chip)
            // The chips slide in one after another.
            if (rewriteRow.isAttachedToWindow) chip.slideIn(dx = context.dp(12).toFloat(), delay = 40L * rewriteRow.childCount)
        }
        rewriteRow.visibility = if (labels.isEmpty()) View.GONE else View.VISIBLE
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

    private companion object {
        val COPY_TOKEN = Any()
    }
}
