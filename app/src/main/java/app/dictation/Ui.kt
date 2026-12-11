package app.dictation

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
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.widget.ImageView
import android.widget.TextView
import kotlin.math.max
import kotlin.math.min

/** Colors for the app, light or dark to match the phone. */
class Palette(context: Context) {
    val dark = (context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
        Configuration.UI_MODE_NIGHT_YES

    val background = if (dark) 0xFF0F1012.toInt() else 0xFFF7F7F8.toInt()
    val surface = if (dark) 0xFF1B1C1F.toInt() else 0xFFFFFFFF.toInt()
    val surfaceHigh = if (dark) 0xFF26272B.toInt() else 0xFFECECEF.toInt()
    val text = if (dark) 0xFFEDEDEF.toInt() else 0xFF16171A.toInt()
    val textMuted = if (dark) 0xFF9A9BA1.toInt() else 0xFF62636A.toInt()
    val textFaint = if (dark) 0xFF5E5F66.toInt() else 0xFFA4A5AB.toInt()
    val accent = if (dark) 0xFF8AB4FF.toInt() else 0xFF2F5BEA.toInt()
    val onAccent = if (dark) 0xFF0B1A3A.toInt() else 0xFFFFFFFF.toInt()
    val record = 0xFFFF4D57.toInt()
    val onRecord = 0xFFFFFFFF.toInt()
    val warn = if (dark) 0xFFFFB454.toInt() else 0xFFB25E00.toInt()
    val good = if (dark) 0xFF6FD49B.toInt() else 0xFF1E8A50.toInt()
    val divider = if (dark) 0x1FFFFFFF else 0x1F000000
}

fun View.dp(v: Number): Int =
    TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v.toFloat(), resources.displayMetrics).toInt()

fun Context.dp(v: Number): Int =
    TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v.toFloat(), resources.displayMetrics).toInt()

val MEDIUM: Typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)

fun rounded(color: Int, radius: Float, stroke: Int = 0, strokeColor: Int = 0) = GradientDrawable().apply {
    setColor(color)
    cornerRadius = radius
    if (stroke > 0) setStroke(stroke, strokeColor)
}

/** A rounded, tappable label with an optional icon, like a Material chip. */
fun Context.pill(
    p: Palette,
    label: String,
    icon: Int? = null,
    filled: Boolean = false,
    onClick: () -> Unit,
): TextView = TextView(this).apply {
    text = label
    textSize = 14f
    typeface = MEDIUM
    gravity = Gravity.CENTER_VERTICAL
    val fg = if (filled) p.onAccent else p.text
    setTextColor(fg)
    minHeight = dp(40)
    setPadding(dp(if (icon != null) 12 else 16), 0, dp(16), 0)
    if (icon != null) {
        val d = getDrawable(icon)!!.mutate()
        d.setTint(if (filled) p.onAccent else p.textMuted)
        d.setBounds(0, 0, dp(18), dp(18))
        setCompoundDrawablesRelative(d, null, null, null)
        compoundDrawablePadding = dp(8)
    }
    val bg = if (filled) rounded(p.accent, dp(20).toFloat())
    else rounded(p.surface, dp(20).toFloat(), dp(1), p.divider)
    background = RippleDrawable(ColorStateList.valueOf(p.divider), bg, null)
    isClickable = true
    setOnClickListener { onClick() }
}

/** A round icon button for the top bar. */
fun Context.iconButton(p: Palette, icon: Int, description: String, onClick: () -> Unit) =
    ImageView(this).apply {
        setImageResource(icon)
        imageTintList = ColorStateList.valueOf(p.textMuted)
        contentDescription = description
        scaleType = ImageView.ScaleType.CENTER
        background = RippleDrawable(ColorStateList.valueOf(p.divider), null, rounded(Color.WHITE, dp(24).toFloat()))
        isClickable = true
        setOnClickListener { onClick() }
    }

/**
 * The big round record button. It glows with the voice while listening and
 * spins while the model works, so it's always clear what the app is doing.
 */
class RecordButton(context: Context, private val p: Palette) : View(context) {
    enum class Mode { IDLE, STARTING, LISTENING, WORKING, DISABLED }

    var mode = Mode.IDLE
        set(v) {
            field = v
            contentDescription = when (v) {
                Mode.LISTENING -> "Stop and transcribe"
                Mode.WORKING -> "Transcribing"
                Mode.STARTING -> "Opening the mic"
                else -> "Start talking"
            }
            invalidate()
        }

    /** Current loudness, 0 to 1. */
    var level = 0f

    private var shown = 0f
    private var spin = 0f
    private val fill = Paint(Paint.ANTI_ALIAS_FLAG)
    private val ring = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeCap = Paint.Cap.ROUND
    }
    private val mic = context.getDrawable(R.drawable.ic_mic)!!.mutate()
    private val stop = context.getDrawable(R.drawable.ic_stop)!!.mutate()
    private val arc = RectF()

    init {
        isClickable = true
        mode = Mode.IDLE
    }

    override fun onMeasure(w: Int, h: Int) {
        val size = dp(136)
        setMeasuredDimension(resolveSize(size, w), resolveSize(size, h))
    }

    override fun onDraw(c: Canvas) {
        val cx = width / 2f
        val cy = height / 2f
        val r = dp(40).toFloat()
        shown += (level - shown) * 0.35f

        when (mode) {
            Mode.LISTENING -> {
                fill.color = p.record
                fill.alpha = 50
                c.drawCircle(cx, cy, r * (1.18f + 0.48f * shown), fill)
                fill.alpha = 255
                c.drawCircle(cx, cy, r, fill)
                stop.setTint(p.onRecord)
                drawIcon(c, stop, cx, cy, dp(30))
            }
            Mode.STARTING -> {
                fill.color = p.record
                fill.alpha = 120
                c.drawCircle(cx, cy, r, fill)
                fill.alpha = 255
                mic.setTint(p.onRecord)
                drawIcon(c, mic, cx, cy, dp(36))
            }
            Mode.WORKING -> {
                fill.color = p.surfaceHigh
                c.drawCircle(cx, cy, r, fill)
                ring.color = p.accent
                ring.strokeWidth = dp(4).toFloat()
                val rr = r + dp(7)
                arc.set(cx - rr, cy - rr, cx + rr, cy + rr)
                spin = (spin + 7f) % 360f
                c.drawArc(arc, spin, 100f, false, ring)
                mic.setTint(p.textMuted)
                drawIcon(c, mic, cx, cy, dp(36))
            }
            Mode.IDLE, Mode.DISABLED -> {
                fill.color = if (mode == Mode.IDLE) p.accent else p.surfaceHigh
                c.drawCircle(cx, cy, r, fill)
                mic.setTint(if (mode == Mode.IDLE) p.onAccent else p.textFaint)
                drawIcon(c, mic, cx, cy, dp(36))
            }
        }
        if (mode == Mode.LISTENING || mode == Mode.WORKING || mode == Mode.STARTING) postInvalidateOnAnimation()
    }

    private fun drawIcon(c: Canvas, d: android.graphics.drawable.Drawable, cx: Float, cy: Float, size: Int) {
        val h = size / 2
        d.setBounds((cx - h).toInt(), (cy - h).toInt(), (cx + h).toInt(), (cy + h).toInt())
        d.draw(c)
    }
}

/**
 * A row of bars that rises and falls with the voice, newest on the right.
 * Flat bars while talking mean the mic isn't hearing anything.
 */
class LevelMeter(context: Context, private val p: Palette) : View(context) {
    private val bars = FloatArray(36)
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val rect = RectF()
    var active = false
        set(v) {
            field = v
            if (!v) bars.fill(0f)
            invalidate()
        }

    fun push(level: Float) {
        System.arraycopy(bars, 1, bars, 0, bars.size - 1)
        bars[bars.size - 1] = level
        invalidate()
    }

    /** Fills the meter with sample levels, for previews. */
    fun preview(levels: FloatArray) {
        for (i in bars.indices) bars[i] = levels[i % levels.size]
        invalidate()
    }

    override fun onMeasure(w: Int, h: Int) {
        setMeasuredDimension(resolveSize(dp(220), w), resolveSize(dp(36), h))
    }

    override fun onDraw(c: Canvas) {
        val n = bars.size
        val gap = dp(3).toFloat()
        val barW = max(dp(2).toFloat(), min(dp(4).toFloat(), (width - gap * (n - 1)) / n))
        val total = n * barW + (n - 1) * gap
        var x = (width - total) / 2
        val cy = height / 2f
        val minH = dp(3).toFloat()
        for (v in bars) {
            val h = minH + (height - minH) * v
            paint.color = when {
                !active -> p.textFaint
                v > 0.04f -> p.record
                else -> p.textFaint
            }
            rect.set(x, cy - h / 2, x + barW, cy + h / 2)
            c.drawRoundRect(rect, barW / 2, barW / 2, paint)
            x += barW + gap
        }
    }
}
