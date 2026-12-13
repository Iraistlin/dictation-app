package app.dictation

import android.app.Activity
import android.content.Context
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.text.Editable
import android.text.SpannableString
import android.text.Spanned
import android.text.TextUtils
import android.text.TextWatcher
import android.text.style.LeadingMarginSpan
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.view.WindowInsetsController
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min
import kotlin.math.sin
import kotlin.math.sqrt

/**
 * The app's colors, as Material You roles.
 *
 * On Android 12 and later they come from the phone's own palette (the one
 * built from the wallpaper), so the app matches the rest of the phone. Light
 * or dark follows the phone. If the system palette can't be read, a calm
 * blue-grey set is used instead.
 */
class Palette(context: Context) {
    val dark = (context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
        Configuration.UI_MODE_NIGHT_YES

    private val ctx = context
    private fun sys(id: Int, fallback: Long): Int = runCatching { ctx.getColor(id) }.getOrNull()?.takeIf { it != 0 } ?: fallback.toInt()

    // Tonal palettes from the system (lower number = lighter).
    private val a1_100 = sys(android.R.color.system_accent1_100, 0xFFDCE1FF)
    private val a1_200 = sys(android.R.color.system_accent1_200, 0xFFB7C4FF)
    private val a1_600 = sys(android.R.color.system_accent1_600, 0xFF3D5BA9)
    private val a1_700 = sys(android.R.color.system_accent1_700, 0xFF24428F)
    private val a1_800 = sys(android.R.color.system_accent1_800, 0xFF0B2C78)
    private val a1_900 = sys(android.R.color.system_accent1_900, 0xFF001849)
    private val a2_100 = sys(android.R.color.system_accent2_100, 0xFFDDE1F9)
    private val a2_700 = sys(android.R.color.system_accent2_700, 0xFF41465C)
    private val a2_900 = sys(android.R.color.system_accent2_900, 0xFF161B2C)
    private val n1_0 = sys(android.R.color.system_neutral1_0, 0xFFFFFFFF)
    private val n1_10 = sys(android.R.color.system_neutral1_10, 0xFFFBF8FF)
    private val n1_50 = sys(android.R.color.system_neutral1_50, 0xFFF2F0F7)
    private val n1_100 = sys(android.R.color.system_neutral1_100, 0xFFE4E1E9)
    private val n1_800 = sys(android.R.color.system_neutral1_800, 0xFF303036)
    private val n1_900 = sys(android.R.color.system_neutral1_900, 0xFF1B1B21)
    private val n1_1000 = sys(android.R.color.system_neutral1_1000, 0xFF000000)
    private val n2_200 = sys(android.R.color.system_neutral2_200, 0xFFC6C5D0)
    private val n2_400 = sys(android.R.color.system_neutral2_400, 0xFF90909A)
    private val n2_500 = sys(android.R.color.system_neutral2_500, 0xFF767680)
    private val n2_600 = sys(android.R.color.system_neutral2_600, 0xFF5E5E67)
    private val n2_700 = sys(android.R.color.system_neutral2_700, 0xFF46464F)

    // Material 3 roles.
    val background = if (dark) blend(n1_900, n1_1000, 0.45f) else n1_10
    val surfaceContainer = if (dark) n1_900 else n1_50
    val surfaceContainerHigh = if (dark) blend(n1_900, n1_800, 0.45f) else n1_100
    val onSurface = if (dark) n1_100 else n1_900
    val onSurfaceVariant = if (dark) n2_200 else n2_700
    val outline = if (dark) n2_400 else n2_500
    val outlineVariant = if (dark) n2_700 else n2_200
    val primary = if (dark) a1_200 else a1_600
    val onPrimary = if (dark) a1_800 else n1_0
    val primaryContainer = if (dark) a1_700 else a1_100
    val onPrimaryContainer = if (dark) a1_100 else a1_900
    val secondaryContainer = if (dark) a2_700 else a2_100
    val onSecondaryContainer = if (dark) a2_100 else a2_900

    /** Recording red: easy to read at a glance, but not alarming. */
    val record = if (dark) 0xFFFFB4AB.toInt() else 0xFFC4342D.toInt()
    val onRecord = if (dark) 0xFF690005.toInt() else 0xFFFFFFFF.toInt()
    val warn = if (dark) 0xFFFFB95C.toInt() else 0xFF8B5000.toInt()
    val warnContainer = if (dark) 0xFF3A2A10.toInt() else 0xFFFFEBD1.toInt()
    val good = if (dark) 0xFF7FD8A0.toInt() else 0xFF1B7A46.toInt()
    val ripple = if (dark) 0x33FFFFFF else 0x1F000000

    // Shorter names used across the screens.
    val surface get() = surfaceContainer
    val surfaceHigh get() = surfaceContainerHigh
    val text get() = onSurface
    val textMuted get() = onSurfaceVariant

    /** Hints and small captions. Still readable: never fainter than outline. */
    val textFaint get() = if (dark) n2_400 else n2_500
    val accent get() = primary
    val onAccent get() = onPrimary
    val divider get() = outlineVariant

    companion object {
        fun blend(a: Int, b: Int, t: Float): Int = Color.rgb(
            (Color.red(a) + (Color.red(b) - Color.red(a)) * t).toInt(),
            (Color.green(a) + (Color.green(b) - Color.green(a)) * t).toInt(),
            (Color.blue(a) + (Color.blue(b) - Color.blue(a)) * t).toInt(),
        )

        fun withAlpha(color: Int, alpha: Float): Int = (color and 0x00FFFFFF) or ((alpha.coerceIn(0f, 1f) * 255).toInt() shl 24)

        /** A shadow for something drawn in [color]: a darker shade of that color, not grey. */
        fun shadowOf(color: Int, alpha: Float = 0.3f): Int = withAlpha(blend(color, Color.BLACK, 0.45f), alpha)

        /** Smoothstep: an eased 0 to 1 ramp, for fades without a hard edge. */
        fun ease(t: Float): Float {
            val x = t.coerceIn(0f, 1f)
            return x * x * (3f - 2f * x)
        }
    }
}

fun View.dp(v: Number): Int = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v.toFloat(), resources.displayMetrics).toInt()

fun Context.dp(v: Number): Int = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v.toFloat(), resources.displayMetrics).toInt()

/** The type scale: one place for sizes and weights, so screens stay consistent. */
enum class Type(val sp: Float, val weight: Int, val tracking: Float = 0f, val lineMult: Float = 1.2f) {
    // Big headers: tighter letter spacing (-2% to -3%) and 110-120% line height.
    DISPLAY(30f, 400, -0.025f, 1.12f),
    HEADLINE(26f, 500, -0.02f, 1.15f),
    TITLE(20f, 500, -0.02f, 1.2f),
    TITLE_SMALL(16f, 500, 0.005f, 1.3f),
    TRANSCRIPT(20f, 400, 0f, 1.45f),
    BODY(16f, 400, 0.01f, 1.4f),
    BODY_SMALL(14f, 400, 0.01f, 1.4f),
    LABEL(14f, 500, 0.01f, 1.2f),
    CAPTION(12f, 500, 0.03f, 1.2f),
}

private val faces = HashMap<Int, Typeface>()
fun face(weight: Int): Typeface = faces.getOrPut(weight) { Typeface.create(Typeface.SANS_SERIF, weight, false) }

/** The medium weight of the system font. */
val MEDIUM: Typeface get() = face(500)

fun TextView.style(t: Type, color: Int? = null): TextView {
    textSize = t.sp
    typeface = face(t.weight)
    letterSpacing = t.tracking
    setLineSpacing(0f, t.lineMult)
    if (color != null) setTextColor(color)
    return this
}

/** In light mode, dark icons on the status and navigation bars, so they stay readable. */
fun Activity.matchSystemBars(p: Palette) {
    if (p.dark) return
    val light = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or
        WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
    window.insetsController?.setSystemBarsAppearance(light, light)
}

/** Calls [action] after each change to the text. */
fun TextView.afterTextChanged(action: (Editable?) -> Unit) {
    addTextChangedListener(object : TextWatcher {
        override fun beforeTextChanged(s: CharSequence?, start: Int, count: Int, after: Int) {}
        override fun onTextChanged(s: CharSequence?, start: Int, before: Int, count: Int) {}
        override fun afterTextChanged(s: Editable?) = action(s)
    })
}

fun Context.label(text: String, t: Type, color: Int): TextView = TextView(this).apply {
    this.text = text
    style(t, color)
}

/**
 * Sets text that may start with a quote mark: straight quotes become curly
 * ones, and an opening quote hangs in the margin so the words line up with
 * the text above.
 */
fun TextView.hangQuote(raw: String) {
    val curly = raw.replace(Regex("\"([^\"]*)\"")) { "\u201C${it.groupValues[1]}\u201D" }
        .replace(Regex("(\\w)'(\\w)")) { "${it.groupValues[1]}\u2019${it.groupValues[2]}" }
    if (!curly.startsWith("\u201C")) {
        text = curly
        translationX = 0f
        return
    }
    val w = paint.measureText("\u201C")
    val sp = SpannableString(curly)
    // Later lines start where the first line's words start, then the whole
    // view shifts left by the quote's width so the mark sits in the margin.
    sp.setSpan(LeadingMarginSpan.Standard(0, Math.round(w)), 0, sp.length, Spanned.SPAN_INCLUSIVE_INCLUSIVE)
    text = sp
    translationX = -w
}

fun rounded(color: Int, radius: Float, stroke: Int = 0, strokeColor: Int = 0) = GradientDrawable().apply {
    setColor(color)
    cornerRadius = radius
    if (stroke > 0) setStroke(stroke, strokeColor)
}

fun oval(color: Int) = GradientDrawable().apply {
    shape = GradientDrawable.OVAL
    setColor(color)
}

enum class ButtonKind { FILLED, TONAL, OUTLINED, TEXT }

/** A rounded, tappable label with an optional icon: Material 3 buttons and chips. */
fun Context.pill(
    p: Palette,
    label: String,
    icon: Int? = null,
    filled: Boolean = false,
    kind: ButtonKind = if (filled) ButtonKind.FILLED else ButtonKind.OUTLINED,
    onClick: () -> Unit,
): TextView = TextView(this).apply {
    text = label
    style(Type.LABEL)
    gravity = Gravity.CENTER_VERTICAL
    val fg = when (kind) {
        ButtonKind.FILLED -> p.onPrimary
        ButtonKind.TONAL -> p.onSecondaryContainer
        ButtonKind.OUTLINED -> p.onSurfaceVariant
        ButtonKind.TEXT -> p.primary
    }
    setTextColor(fg)
    // Labels never wrap onto a second line.
    maxLines = 1
    ellipsize = TextUtils.TruncateAt.END
    minHeight = dp(40)
    setPadding(dp(if (icon != null) 16 else 20), 0, dp(20), 0)
    if (icon != null) {
        val d = getDrawable(icon)!!.mutate()
        d.setTint(fg)
        d.setBounds(0, 0, dp(18), dp(18))
        setCompoundDrawablesRelative(d, null, null, null)
        compoundDrawablePadding = dp(8)
    }
    val r = dp(20).toFloat()
    val bg = when (kind) {
        ButtonKind.FILLED -> rounded(p.primary, r)
        ButtonKind.TONAL -> rounded(p.secondaryContainer, r)
        ButtonKind.OUTLINED -> rounded(Color.TRANSPARENT, r, dp(1), p.outlineVariant)
        ButtonKind.TEXT -> rounded(Color.TRANSPARENT, r)
    }
    background = RippleDrawable(ColorStateList.valueOf(p.ripple), bg, rounded(Color.WHITE, r))
    isClickable = true
    setOnClickListener { onClick() }
    pressGrow(1.04f)
}

/**
 * Grows the view a little while a finger is on it, then settles back, so
 * every tap feels answered. Wide buttons grow less than small round ones.
 */
@android.annotation.SuppressLint("ClickableViewAccessibility")
fun View.pressGrow(scale: Float) {
    setOnTouchListener { v, e ->
        when (e.actionMasked) {
            android.view.MotionEvent.ACTION_DOWN ->
                v.animate().scaleX(scale).scaleY(scale).setDuration(120)
                    .setInterpolator(android.view.animation.DecelerateInterpolator()).start()
            android.view.MotionEvent.ACTION_UP, android.view.MotionEvent.ACTION_CANCEL ->
                v.animate().scaleX(1f).scaleY(1f).setDuration(180)
                    .setInterpolator(android.view.animation.DecelerateInterpolator()).start()
        }
        false
    }
}

/** Slides a view a few dp and fades it in, on an ease-out curve. */
fun View.slideIn(dy: Float = 0f, dx: Float = 0f, delay: Long = 0) {
    alpha = 0f
    translationX = dx
    translationY = dy
    animate().alpha(1f).translationX(0f).translationY(0f).setStartDelay(delay).setDuration(220)
        .setInterpolator(android.view.animation.DecelerateInterpolator(1.6f)).start()
}

/** A round icon button. Tonal ones sit on a filled circle. */
fun Context.iconButton(p: Palette, icon: Int, description: String, tonal: Boolean = false, onClick: () -> Unit) = ImageView(this).apply {
    setImageResource(icon)
    imageTintList = ColorStateList.valueOf(if (tonal) p.onSecondaryContainer else p.onSurfaceVariant)
    contentDescription = description
    tooltipText = description
    scaleType = ImageView.ScaleType.CENTER
    background = RippleDrawable(
        ColorStateList.valueOf(p.ripple),
        if (tonal) oval(p.secondaryContainer) else null,
        oval(Color.WHITE),
    )
    isClickable = true
    setOnClickListener { onClick() }
    pressGrow(1.1f)
}

/** A thin rule between rows in a card. */
fun Context.divider(p: Palette, inset: Int = 16): View = View(this).apply {
    setBackgroundColor(p.outlineVariant)
    layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, max(1, dp(1) / 2)).apply {
        marginStart = dp(inset)
        marginEnd = dp(inset)
    }
}

/** A small rounded tag, for example a voice command you can say. */
fun Context.tag(p: Palette, text: String): TextView = TextView(this).apply {
    this.text = text
    style(Type.CAPTION, p.onSurfaceVariant)
    letterSpacing = 0.01f
    setPadding(dp(10), dp(6), dp(10), dp(6))
    background = rounded(p.surfaceContainerHigh, dp(8).toFloat())
}

/**
 * A damped spring, stepped once per frame. Used for the record button's
 * shape and size, so changes settle smoothly instead of snapping.
 */
class Spring(var value: Float, private val stiffness: Float = 420f, private val damping: Float = 0.82f) {
    var target = value
    private var velocity = 0f
    private var last = 0L

    /** Moves toward the target. Returns true while still moving. */
    fun step(now: Long = System.nanoTime()): Boolean {
        val dt = if (last == 0L) 1f / 60 else min(0.05f, (now - last) / 1e9f)
        last = now
        val c = 2f * damping * sqrt(stiffness)
        val a = -stiffness * (value - target) - c * velocity
        velocity += a * dt
        value += velocity * dt
        val moving = abs(value - target) > 0.001f || abs(velocity) > 0.001f
        if (!moving) snap(target)
        return moving
    }

    fun snap(v: Float) {
        value = v
        target = v
        velocity = 0f
        last = 0L
    }
}

/**
 * The big record button, in the middle of the bottom dock.
 *
 * - Ready: a circle in the theme color with a mic.
 * - Listening: morphs into a rounded red square with a stop icon, inside a
 *   soft halo that swells with your voice.
 * - Writing: shrinks a little, with a sweeping arc while the model works.
 * - Off (no model yet): greyed out.
 */
class RecordButton(context: Context, private val p: Palette) : View(context) {
    enum class Mode { IDLE, STARTING, LISTENING, WORKING, DISABLED }

    var mode = Mode.IDLE
        set(v) {
            val changed = field != v
            field = v
            contentDescription = when (v) {
                Mode.LISTENING -> "Stop and transcribe"
                Mode.WORKING -> "Transcribing"
                Mode.STARTING -> "Opening the mic"
                else -> "Start talking"
            }
            // 0 = circle, 1 = rounded square.
            corner.target = if (v == Mode.LISTENING || v == Mode.STARTING) 1f else 0f
            scale.target = if (v == Mode.WORKING) 0.86f else 1f
            if (changed && isAttachedToWindow) pop.value = 0.92f
            invalidate()
        }

    /** Current loudness, 0 to 1. */
    var level = 0f

    private val corner = Spring(0f)
    private val scale = Spring(1f)
    private val pop = Spring(1f, stiffness = 600f, damping = 0.5f)
    private var shown = 0f
    private var spin = 0f
    private val fill = Paint(Paint.ANTI_ALIAS_FLAG)
    private val ring = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeCap = Paint.Cap.ROUND
    }
    private val mic = context.getDrawable(R.drawable.ic_mic)!!.mutate()
    private val stop = context.getDrawable(R.drawable.ic_stop)!!.mutate()
    private val box = RectF()
    private val arc = RectF()
    private val focusRing = Paint(Paint.ANTI_ALIAS_FLAG).apply { style = Paint.Style.STROKE }

    init {
        isClickable = true
        // Reachable by keyboard and switch access, with a visible focus ring.
        isFocusable = true
        mode = Mode.IDLE
        settle()
    }

    /** Jumps straight to the current state's look (for previews). */
    fun settle() {
        corner.snap(corner.target)
        scale.snap(scale.target)
        pop.snap(1f)
        shown = level
        spin = 300f
    }

    override fun onMeasure(w: Int, h: Int) {
        val size = dp(120)
        setMeasuredDimension(resolveSize(size, w), resolveSize(size, h))
    }

    override fun onDraw(c: Canvas) {
        val moving = corner.step() or scale.step() or pop.step()
        val cx = width / 2f
        val cy = height / 2f
        val r = dp(40) * scale.value * pop.value
        shown += (level - shown) * 0.3f
        // A circle's corner radius is r; the listening square's is 0.42 r.
        val cr = r * (1f - 0.58f * corner.value)
        box.set(cx - r, cy - r, cx + r, cy + r)

        when (mode) {
            Mode.LISTENING, Mode.STARTING -> {
                val live = mode == Mode.LISTENING
                if (live) {
                    fill.color = Palette.withAlpha(p.record, 0.16f)
                    val hr = r * (1.08f + 0.22f * sqrt(shown.coerceIn(0f, 1f)))
                    val hcr = hr * (1f - 0.5f * corner.value)
                    c.drawRoundRect(cx - hr, cy - hr, cx + hr, cy + hr, hcr, hcr, fill)
                }
                fill.color = if (live) p.record else Palette.withAlpha(p.record, 0.55f)
                if (live) fill.setShadowLayer(dp(16).toFloat(), 0f, dp(6).toFloat(), Palette.shadowOf(p.record))
                c.drawRoundRect(box, cr, cr, fill)
                fill.clearShadowLayer()
                val icon = if (live) stop else mic
                icon.setTint(p.onRecord)
                drawIcon(c, icon, cx, cy, dp(30))
            }
            Mode.WORKING -> {
                fill.color = p.surfaceContainerHigh
                c.drawRoundRect(box, cr, cr, fill)
                ring.color = p.primary
                ring.strokeWidth = dp(4).toFloat()
                val rr = r + dp(9)
                arc.set(cx - rr, cy - rr, cx + rr, cy + rr)
                spin = (spin + 6f) % 360f
                val sweep = 80f + 50f * sin(Math.toRadians(spin * 2.0)).toFloat()
                c.drawArc(arc, spin, sweep, false, ring)
                mic.setTint(p.onSurfaceVariant)
                drawIcon(c, mic, cx, cy, dp(30))
            }
            Mode.IDLE, Mode.DISABLED -> {
                val on = mode == Mode.IDLE
                fill.color = if (on) p.primary else p.surfaceContainerHigh
                // The shadow is a deeper shade of the button's own color.
                if (on) fill.setShadowLayer(dp(16).toFloat(), 0f, dp(6).toFloat(), Palette.shadowOf(p.primary))
                c.drawRoundRect(box, cr, cr, fill)
                fill.clearShadowLayer()
                mic.setTint(if (on) p.onPrimary else p.textFaint)
                drawIcon(c, mic, cx, cy, dp(32))
            }
        }
        if (isFocused) {
            focusRing.color = p.primary
            focusRing.strokeWidth = dp(3).toFloat()
            val fr = r + dp(14)
            val fcr = fr * (1f - 0.5f * corner.value)
            c.drawRoundRect(cx - fr, cy - fr, cx + fr, cy + fr, fcr, fcr, focusRing)
        }
        if (moving || mode == Mode.LISTENING || mode == Mode.WORKING || mode == Mode.STARTING) postInvalidateOnAnimation()
    }

    override fun onFocusChanged(gainFocus: Boolean, direction: Int, previouslyFocusedRect: android.graphics.Rect?) {
        super.onFocusChanged(gainFocus, direction, previouslyFocusedRect)
        invalidate()
    }

    private fun drawIcon(c: Canvas, d: android.graphics.drawable.Drawable, cx: Float, cy: Float, size: Int) {
        val h = size / 2
        d.setBounds((cx - h).toInt(), (cy - h).toInt(), (cx + h).toInt(), (cy + h).toInt())
        d.draw(c)
    }
}

/**
 * The voice as a waveform: bars mirrored around the middle, newest on the
 * right, older ones fading toward the left. Flat bars while talking mean the
 * mic isn't hearing anything.
 *
 * Levels arrive about 16 times a second, but the bars glide left at the
 * screen's own frame rate, so the motion stays smooth instead of stepping.
 */
class LevelMeter(context: Context, private val p: Palette) : View(context) {
    private val slots = 40

    /** One more bar than slots: the newest slides in from the right edge. */
    private val bars = FloatArray(slots + 1)
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val rect = RectF()
    private var pushedAt = 0L
    private var interval = 60_000_000L
    var active = false
        set(v) {
            field = v
            if (!v) bars.fill(0f)
            invalidate()
        }

    fun push(level: Float) {
        val now = System.nanoTime()
        if (pushedAt != 0L) {
            val gap = (now - pushedAt).coerceIn(16_000_000L, 200_000_000L)
            interval = (interval * 3 + gap) / 4
        }
        pushedAt = now
        System.arraycopy(bars, 1, bars, 0, bars.size - 1)
        bars[bars.size - 1] = level
        invalidate()
    }

    /** Fills the meter with sample levels, for previews. */
    fun preview(levels: FloatArray) {
        for (i in bars.indices) bars[i] = levels[i % levels.size]
        pushedAt = 0L
        invalidate()
    }

    override fun onMeasure(w: Int, h: Int) {
        setMeasuredDimension(resolveSize(dp(240), w), resolveSize(dp(36), h))
    }

    override fun onDraw(c: Canvas) {
        val n = slots
        val gap = dp(3).toFloat()
        val barW = max(dp(2).toFloat(), min(dp(3.5f).toFloat(), (width - gap * (n - 1)) / n))
        val step = barW + gap
        val total = n * barW + (n - 1) * gap
        val left = (width - total) / 2
        val cy = height / 2f
        val minH = dp(4).toFloat()
        // How far the bars have slid since the last level came in, 0 to 1.
        val slide = if (active && pushedAt != 0L) {
            ((System.nanoTime() - pushedAt).toFloat() / interval).coerceIn(0f, 1f)
        } else {
            1f
        }
        for ((i, v) in bars.withIndex()) {
            val pos = i - slide // 0 = left edge, n - 1 = right edge
            if (pos < -1f || pos > n - 1f) continue
            // Eased so quiet speech still shows and loud speech doesn't clip.
            val h = minH + (height - minH) * sqrt(v.coerceIn(0f, 1f))
            // Recent bars are stronger; the oldest fade out on an eased curve.
            val age = Palette.ease(pos / (n - 1))
            val edge = Palette.ease((pos + 1f) / 3f)
            paint.color = if (active && v > 0.03f) {
                Palette.withAlpha(p.record, (0.3f + 0.7f * age) * edge)
            } else {
                Palette.withAlpha(p.outline, (0.3f + 0.3f * age) * edge)
            }
            val x = left + pos * step
            rect.set(x, cy - h / 2, x + barW, cy + h / 2)
            c.drawRoundRect(rect, barW / 2, barW / 2, paint)
        }
        if (active) postInvalidateOnAnimation()
    }
}

/**
 * Lays its children out in rows that wrap, each row centered (or starting at
 * the left edge when [center] is false). Use it instead of a sideways
 * scrolling row.
 */
class FlowRow(context: Context, private val hGap: Int, private val vGap: Int, private val center: Boolean = true) : ViewGroup(context) {
    private fun rows(maxW: Int): List<List<View>> {
        val rows = mutableListOf<MutableList<View>>(mutableListOf())
        var x = 0
        for (i in 0 until childCount) {
            val ch = getChildAt(i)
            if (ch.visibility == GONE) continue
            if (x > 0 && x + ch.measuredWidth > maxW) {
                rows += mutableListOf<View>()
                x = 0
            }
            rows.last() += ch
            x += ch.measuredWidth + hGap
        }
        return rows
    }

    override fun onMeasure(wSpec: Int, hSpec: Int) {
        val maxW = MeasureSpec.getSize(wSpec) - paddingLeft - paddingRight
        for (i in 0 until childCount) {
            getChildAt(i).measure(MeasureSpec.makeMeasureSpec(maxW, MeasureSpec.AT_MOST), MeasureSpec.UNSPECIFIED)
        }
        val rs = rows(maxW).filter { it.isNotEmpty() }
        val h = rs.sumOf { r -> r.maxOf { it.measuredHeight } } + vGap * (rs.size - 1).coerceAtLeast(0)
        val w = rs.maxOfOrNull { r -> r.sumOf { it.measuredWidth } + hGap * (r.size - 1) } ?: 0
        setMeasuredDimension(
            resolveSize(w + paddingLeft + paddingRight, wSpec),
            resolveSize(h + paddingTop + paddingBottom, hSpec),
        )
    }

    override fun onLayout(changed: Boolean, l: Int, t: Int, r: Int, b: Int) {
        val maxW = r - l - paddingLeft - paddingRight
        var y = paddingTop
        for (row in rows(maxW).filter { it.isNotEmpty() }) {
            val w = row.sumOf { it.measuredWidth } + hGap * (row.size - 1)
            var x = paddingLeft + if (center) (maxW - w) / 2 else 0
            for (ch in row) {
                ch.layout(x, y, x + ch.measuredWidth, y + ch.measuredHeight)
                x += ch.measuredWidth + hGap
            }
            y += row.maxOf { it.measuredHeight } + vGap
        }
    }
}
