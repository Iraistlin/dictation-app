package app.dictation

import android.content.Context
import android.content.SharedPreferences
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.InsetDrawable
import android.graphics.drawable.RippleDrawable
import android.text.InputType
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.view.ViewGroup.LayoutParams.MATCH_PARENT
import android.view.ViewGroup.LayoutParams.WRAP_CONTENT
import android.view.WindowInsets
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.RadioButton
import android.widget.ScrollView
import android.widget.Switch
import android.widget.TextView
import kotlin.math.max

/** A screen with a back arrow, a title and scrolling content, shared by Settings and History. */
class Page(context: Context, title: String, onBack: () -> Unit) {
    val p = Palette(context)
    val content = LinearLayout(context).apply {
        orientation = LinearLayout.VERTICAL
        setPadding(context.dp(16), 0, context.dp(16), context.dp(32))
    }
    val root: View

    init {
        val c = context
        val col = LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(p.background)
        }
        val bar = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(c.dp(4), c.dp(8), c.dp(16), 0)
        }
        bar.addView(c.iconButton(p, R.drawable.ic_back, "Back", onClick = onBack), LinearLayout.LayoutParams(c.dp(48), c.dp(48)))
        bar.addView(c.label(title, Type.HEADLINE, p.onSurface).apply { setPadding(c.dp(8), 0, 0, 0) })
        col.addView(bar, LinearLayout.LayoutParams(MATCH_PARENT, c.dp(64)))
        col.addView(ScrollView(c).apply { addView(content) }, LinearLayout.LayoutParams(MATCH_PARENT, 0, 1f))
        col.setOnApplyWindowInsetsListener { v, insets ->
            val b = insets.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.ime())
            v.setPadding(b.left, b.top, b.right, b.bottom)
            insets
        }
        root = col
        // The page's content slides up a little while it fades in.
        content.post { content.slideIn(dy = c.dp(16).toFloat()) }
    }

    fun section(title: String) {
        content.addView(
            content.context.label(title, Type.LABEL, p.primary).apply {
                setPadding(content.dp(16), content.dp(28), 0, content.dp(12))
            },
        )
    }

    /** A rounded group that rows go into. */
    fun card(dividers: Boolean = true): LinearLayout = LinearLayout(content.context).apply {
        orientation = LinearLayout.VERTICAL
        background = rounded(p.surfaceContainer, content.dp(24).toFloat())
        setPadding(0, content.dp(8), 0, content.dp(8))
        // A thin line between rows, inset from the edges.
        showDividers = if (dividers) LinearLayout.SHOW_DIVIDER_MIDDLE else LinearLayout.SHOW_DIVIDER_NONE
        dividerDrawable = InsetDrawable(
            GradientDrawable().apply {
                setColor(p.outlineVariant)
                setSize(1, max(1, content.dp(1) / 2))
            },
            content.dp(16),
            0,
            content.dp(16),
            0,
        )
        content.addView(this, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
    }

    fun rowText(title: String, detail: String?): LinearLayout {
        val c = content.context
        return LinearLayout(c).apply {
            orientation = LinearLayout.VERTICAL
            addView(c.label(title, Type.BODY, p.onSurface))
            if (detail != null) {
                addView(
                    c.label(detail, Type.BODY_SMALL, p.onSurfaceVariant).apply {
                        setPadding(0, c.dp(2), 0, 0)
                        hangQuote(detail)
                    },
                )
            }
        }
    }
}

/**
 * Settings: which mic, a mic test, cleanup switches, the word list and the
 * details of the last transcription, for when something goes wrong.
 */
class SettingsScreen(context: Context, private val prefs: SharedPreferences, mics: List<Mics.Mic>, onBack: () -> Unit) {
    interface TestActions {
        fun onTestToggle()
        fun onTestPlay()
        fun onCopyDetails()
        fun onTextModel()
    }

    var testActions: TestActions? = null
    val page = Page(context, "Settings", onBack)
    private val p = page.p
    val testMeter: LevelMeter
    val testStatus: TextView
    val testButton: TextView
    val details: TextView
    val textModelStatus: TextView
    val textModelBar: ProgressBar
    val textModelButton: TextView

    init {
        val c = context
        page.section("Microphone")
        val micCard = page.card()
        val saved = prefs.getString("mic", Mics.AUTO)
        val micRadios = mutableListOf<RadioButton>()
        fun micRow(id: String, title: String, detail: String?) {
            val row = radioRow(c, title, detail, id == saved) {
                prefs.edit().putString("mic", id).apply()
            }
            micRadios += row.second
            micCard.addView(row.first)
        }
        micRow(Mics.AUTO, "Automatic", "Uses a headset when one is connected, otherwise the phone")
        for (m in mics) {
            micRow(
                m.id,
                m.label,
                when (m.kind) {
                    Mics.Kind.PHONE -> "The phone's own microphones"
                    Mics.Kind.BLUETOOTH -> "Bluetooth headset. Its mic switches on like a call."
                    Mics.Kind.WIRED -> "Plugged-in headset"
                    Mics.Kind.USB -> "USB-C headset or mic"
                },
            )
        }
        linkRadios(micRadios)

        // Mic test: talk and watch the bars, then play it back.
        val test = page.card(dividers = false)
        test.setPadding(c.dp(16), c.dp(16), c.dp(16), c.dp(16))
        test.addView(page.rowText("Test the mic", "Talk for a few seconds. The bars should jump when you speak."))
        testMeter = LevelMeter(c, p)
        test.addView(testMeter, LinearLayout.LayoutParams(MATCH_PARENT, c.dp(40)).apply { topMargin = c.dp(12) })
        testStatus = TextView(c).apply {
            textSize = 13f
            setTextColor(p.textMuted)
            gravity = Gravity.CENTER
        }
        test.addView(testStatus, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))
        val testRow = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            setPadding(0, c.dp(12), 0, 0)
        }
        testButton = c.pill(p, "Start test", R.drawable.ic_mic, filled = true) { testActions?.onTestToggle() }
        testRow.addView(testButton)
        testRow.addView(
            c.pill(p, "Play it back", R.drawable.ic_play, kind = ButtonKind.TONAL) { testActions?.onTestPlay() },
            LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply { marginStart = c.dp(8) },
        )
        test.addView(testRow)
        (test.layoutParams as ViewGroup.MarginLayoutParams).topMargin = c.dp(12)

        page.section("Recording mode")
        val sourceCard = page.card()
        val savedSource = prefs.getString("source", "voice")
        val sourceRadios = mutableListOf<RadioButton>()
        listOf(
            Triple("voice", "Speech", "Tuned for talking. Best for most people."),
            Triple("raw", "Raw", "No processing. Try this if words get cut off."),
            Triple("mic", "Standard", "The phone's default mic setting"),
        ).forEach { (key, title, detail) ->
            val row = radioRow(c, title, detail, key == savedSource) {
                prefs.edit().putString("source", key).apply()
            }
            sourceRadios += row.second
            sourceCard.addView(row.first)
        }
        linkRadios(sourceRadios)

        page.section("Cleanup")
        val clean = page.card()
        clean.addView(switchRow(c, "Voice commands", "\"New line\", \"new paragraph\", \"period\", \"scratch that\"", "voice", true))
        clean.addView(switchRow(c, "Clean mode", "Drops ums, ahs and repeated words", "clean", true))
        clean.addView(
            switchRow(
                c,
                "Smart cleanup",
                "The text model takes out fillers like \"um\" and filler \"like\" and fixes punctuation, and never changes your words",
                "smart",
                true,
            ),
        )
        clean.addView(switchRow(c, "Copy automatically", "Each transcript goes to the clipboard", "autocopy", true))

        page.section("Text model")
        val tm = page.card(dividers = false)
        tm.setPadding(c.dp(16), c.dp(16), c.dp(16), c.dp(16))
        tm.addView(
            page.rowText(
                "Smart cleanup and rewrites",
                "A small model trained for this app. It runs on the phone, about 690 MB to download, and only uses memory while you use it.",
            ),
        )
        textModelStatus = TextView(c).apply {
            textSize = 13f
            setTextColor(p.textMuted)
            setPadding(0, c.dp(12), 0, 0)
        }
        tm.addView(textModelStatus)
        textModelBar = ProgressBar(c, null, android.R.attr.progressBarStyleHorizontal).apply {
            max = 1000
            progressTintList = ColorStateList.valueOf(p.primary)
            visibility = View.GONE
        }
        tm.addView(textModelBar, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { topMargin = c.dp(8) })
        textModelButton = c.pill(p, "Download", kind = ButtonKind.TONAL) { testActions?.onTextModel() }
        tm.addView(textModelButton, LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply { topMargin = c.dp(12) })

        page.section("Your words")
        val wordsCard = page.card(dividers = false)
        wordsCard.setPadding(c.dp(16), c.dp(8), c.dp(16), c.dp(8))
        wordsCard.addView(
            EditText(c).apply {
                hint = "Names and terms, separated by commas"
                setHintTextColor(p.textFaint)
                setTextColor(p.text)
                backgroundTintList = ColorStateList.valueOf(p.divider)
                setText(prefs.getString("words", ""))
                inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_MULTI_LINE
                afterTextChanged { prefs.edit().putString("words", it?.toString() ?: "").apply() }
            },
        )

        page.section("Snippets")
        val snipCard = page.card(dividers = false)
        snipCard.setPadding(c.dp(16), c.dp(8), c.dp(16), c.dp(8))
        snipCard.addView(
            c.label(
                "Say the cue on its own and the full text comes back. One per line, like: my address = 12 Main Street",
                Type.BODY_SMALL,
                p.onSurfaceVariant,
            ).apply {
                setPadding(0, c.dp(8), 0, 0)
            },
        )
        snipCard.addView(
            EditText(c).apply {
                hint = "cue = text"
                setHintTextColor(p.textFaint)
                setTextColor(p.text)
                backgroundTintList = ColorStateList.valueOf(p.divider)
                setText(prefs.getString("snippets", ""))
                inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_MULTI_LINE
                minLines = 2
                afterTextChanged { prefs.edit().putString("snippets", it?.toString() ?: "").apply() }
            },
        )

        page.section("Last transcription")
        val det = page.card(dividers = false)
        det.setPadding(c.dp(16), c.dp(12), c.dp(16), c.dp(12))
        details = TextView(c).apply {
            textSize = 12f
            typeface = Typeface.MONOSPACE
            // Slashed zeros, so 0 never reads as O.
            fontFeatureSettings = "zero"
            setTextColor(p.textMuted)
            setTextIsSelectable(true)
            text = "Nothing recorded yet."
        }
        det.addView(details)
        det.addView(
            c.pill(p, "Copy details", R.drawable.ic_copy, kind = ButtonKind.TONAL) { testActions?.onCopyDetails() },
            LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply { topMargin = c.dp(8) },
        )
    }

    private fun radioRow(c: Context, title: String, detail: String?, checked: Boolean, onPick: () -> Unit): Pair<View, RadioButton> {
        val radio = RadioButton(c).apply {
            isChecked = checked
            buttonTintList = ColorStateList.valueOf(p.accent)
            isClickable = false
            isFocusable = false
        }
        val row = LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(c.dp(16), c.dp(16), c.dp(8), c.dp(16))
            background = RippleDrawable(ColorStateList.valueOf(p.ripple), null, rounded(Color.WHITE, 0f))
            addView(page.rowText(title, detail), LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f))
            addView(radio)
            isClickable = true
            setOnClickListener {
                radio.isChecked = true
                onPick()
            }
        }
        return row to radio
    }

    /** Makes a set of radio rows behave as one choice. */
    private fun linkRadios(radios: List<RadioButton>) {
        for (r in radios) r.setOnCheckedChangeListener { b, on -> if (on) radios.filter { it !== b }.forEach { it.isChecked = false } }
    }

    private fun switchRow(c: Context, title: String, detail: String, key: String, def: Boolean): View {
        val sw = Switch(c).apply {
            isChecked = prefs.getBoolean(key, def)
            val states = arrayOf(intArrayOf(android.R.attr.state_checked), intArrayOf())
            thumbTintList = ColorStateList(states, intArrayOf(p.onPrimary, p.outline))
            trackTintList = ColorStateList(states, intArrayOf(p.primary, p.surfaceContainerHigh))
            setOnCheckedChangeListener { _, on -> prefs.edit().putBoolean(key, on).apply() }
        }
        return LinearLayout(c).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(c.dp(16), c.dp(16), c.dp(16), c.dp(16))
            background = RippleDrawable(ColorStateList.valueOf(p.ripple), null, rounded(Color.WHITE, 0f))
            addView(page.rowText(title, detail), LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f).apply { marginEnd = c.dp(12) })
            addView(sw)
            setOnClickListener { sw.toggle() }
        }
    }
}
