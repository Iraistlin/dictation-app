package app.dictation

import android.app.Activity
import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.view.View
import android.view.View.MeasureSpec
import android.widget.FrameLayout
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import java.io.File
import java.io.FileOutputStream

/**
 * Draws the app's screens in a few states and saves them as pictures, so a
 * new design can be looked at before it goes on a phone. Sized like a
 * Galaxy S26 Ultra held upright.
 */
@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = [34], qualifiers = "w412dp-h915dp-xxhdpi")
class ScreenshotTest {

    private val out = File(System.getProperty("screenshots.dir") ?: "build/screenshots").apply { mkdirs() }

    private val sampleText = "Here's the plan for Saturday. We'll meet at the shop at ten, then drive up together.\n\n" +
        "Bring the notes from last week, and the list of questions for the editor."

    private val speech = floatArrayOf(
        0.05f, 0.1f, 0.35f, 0.6f, 0.8f, 0.55f, 0.7f, 0.9f, 0.65f, 0.4f, 0.2f, 0.08f,
        0.3f, 0.55f, 0.75f, 0.5f, 0.35f, 0.6f, 0.85f, 0.7f, 0.45f, 0.25f, 0.1f, 0.05f,
    )

    private fun activity(night: Boolean): Activity {
        RuntimeEnvironment.setQualifiers(if (night) "+night" else "+notnight")
        return Robolectric.buildActivity(Activity::class.java).setup().get()
    }

    private fun save(view: View, name: String, heightDp: Int? = 915) {
        val d = view.resources.displayMetrics.density
        val w = (412 * d).toInt()
        val hSpec = if (heightDp == null) {
            MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED)
        } else {
            MeasureSpec.makeMeasureSpec((heightDp * d).toInt(), MeasureSpec.EXACTLY)
        }
        view.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), hSpec)
        view.layout(0, 0, view.measuredWidth, view.measuredHeight)
        val bmp = Bitmap.createBitmap(view.measuredWidth, view.measuredHeight, Bitmap.Config.ARGB_8888)
        view.draw(Canvas(bmp))
        FileOutputStream(File(out, "$name.png")).use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }

    private fun main(a: Activity): DictationScreen {
        val s = DictationScreen(a)
        a.setContentView(s.root)
        return s
    }

    @Test
    fun mainScreens() {
        val a = activity(night = true)

        main(a).apply {
            setMic("Galaxy Buds3 Pro", Mics.Kind.BLUETOOTH)
            text.setText(sampleText)
            refreshTextActions()
            setStatus("6.2 s of speech in 0.5 s · 12x real time")
            flashCopied()
            save(root, "1-ready-with-text-dark")
        }

        main(a).apply {
            setMic("Galaxy Buds3 Pro", Mics.Kind.BLUETOOTH)
            text.setText("Here's the plan for Saturday.")
            refreshTextActions()
            record.mode = RecordButton.Mode.LISTENING
            record.level = 0.7f
            record.settle()
            meter.active = true
            meter.preview(speech)
            setStatus("Listening on Galaxy Buds3 Pro · 0:07", DictationScreen.Tone.LIVE)
            save(root, "2-listening-dark")
        }

        main(a).apply {
            setMic("Galaxy Buds3 Pro", Mics.Kind.BLUETOOTH)
            text.setText("Here's the plan for Saturday.")
            refreshTextActions()
            record.mode = RecordButton.Mode.WORKING
            record.settle()
            setStatus("Transcribing 7.4 seconds…")
            save(root, "3-transcribing-dark")
        }

        main(a).apply {
            setMic("Galaxy Buds3 Pro", Mics.Kind.BLUETOOTH)
            setStatus("")
            showProblem(
                "Galaxy Buds3 Pro sent pure silence. If you're on a headset, try picking it by name, " +
                    "or switch to the phone mic. Also check that Mic access is on in Quick settings.",
            )
            save(root, "4-mic-problem-dark")
        }

        // A long transcript: the text scrolls and the record button stays put.
        main(a).apply {
            setMic("Phone mic", Mics.Kind.PHONE)
            text.setText(List(6) { sampleText }.joinToString("\n\n"))
            refreshTextActions()
            setStatus("48.0 s of speech in 3.6 s · 13x real time")
            save(root, "4b-long-transcript-dark")
        }

        main(a).apply {
            showSetup(true)
            record.mode = RecordButton.Mode.DISABLED
            record.settle()
            setDownload("Downloading the speech model. 212 of 481 MB", 0.44f, "Downloading…", false)
            save(root, "5-first-run-download-dark")
        }
    }

    @Test
    fun emptyDark() {
        val a = activity(night = true)
        main(a).apply {
            setMic("Phone mic", Mics.Kind.PHONE)
            save(root, "0-empty-dark")
        }
    }

    @Test
    fun historyScreen() {
        RuntimeEnvironment.setQualifiers("+night")
        val ctx = RuntimeEnvironment.getApplication()
        val now = System.currentTimeMillis()
        val items = org.json.JSONArray()
        listOf(
            now - 5 * 60_000L to "Here's the plan for Saturday. We'll meet at the shop at ten, then drive up together.",
            now - 2 * 3_600_000L to "Remind me to send the revised draft to the editor before Friday.",
            now - 26 * 3_600_000L to "The argument from degrees needs a maximum, but not necessarily God. That's the point of the paper.",
        ).forEach { (t, x) -> items.put(org.json.JSONObject().put("t", t).put("x", x)) }
        ctx.getSharedPreferences("history", Context.MODE_PRIVATE).edit().putString("items", items.toString()).commit()
        val a = Robolectric.buildActivity(HistoryActivity::class.java).setup().get()
        save(a.findViewById(android.R.id.content), "10-history-dark")
    }

    @Test
    fun appIcon() {
        val a = activity(night = false)
        val d = a.getDrawable(R.mipmap.ic_launcher)!!
        val size = 432
        val bmp = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        d.setBounds(0, 0, size, size)
        d.draw(Canvas(bmp))
        FileOutputStream(File(out, "11-app-icon.png")).use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }

    @Test
    fun lightMode() {
        val a = activity(night = false)
        main(a).apply {
            setMic("Phone mic", Mics.Kind.PHONE)
            save(root, "6-empty-light")
        }
        main(a).apply {
            setMic("Phone mic", Mics.Kind.PHONE)
            text.setText(sampleText)
            refreshTextActions()
            setRewrites(listOf("Key points", "Formal", "Short", "Long")) {}
            setStatus("6.2 s of speech in 0.5 s · 12x real time")
            save(root, "6b-ready-with-rewrites-light")
        }
        main(a).apply {
            setMic("Phone mic", Mics.Kind.PHONE)
            text.setText(sampleText)
            refreshTextActions()
            record.mode = RecordButton.Mode.LISTENING
            record.level = 0.5f
            record.settle()
            meter.active = true
            meter.preview(speech)
            setStatus("Listening on Phone mic · 0:04", DictationScreen.Tone.LIVE)
            save(root, "7-listening-light")
        }
    }

    @Test
    fun settingsScreen() {
        val a = activity(night = true)
        val prefs = a.getSharedPreferences("preview", Context.MODE_PRIVATE)
        prefs.edit().clear().putString("mic", Mics.AUTO).apply()
        val mics = listOf(
            Mics.Mic(Mics.PHONE, "Phone mic", Mics.Kind.PHONE),
            Mics.Mic("bluetooth:AA", "Galaxy Buds3 Pro", Mics.Kind.BLUETOOTH),
        )
        val s = SettingsScreen(a, prefs, mics) {}
        s.testMeter.active = true
        s.testMeter.preview(speech)
        s.testStatus.text = "Galaxy Buds3 Pro heard you fine (loudest -12 dB). Tap Play to listen."
        s.details.text = "Mic: Galaxy Buds3 Pro\nLength: 7.4 s\nLoudest moment: -12 dB\nSilenced by another app: no"
        a.setContentView(s.page.root)
        save(s.page.root, "8-settings-dark")
        // The whole settings list, top to bottom.
        val frame = FrameLayout(a).apply { setBackgroundColor(Palette(a).background) }
        (s.page.content.parent as android.view.ViewGroup).removeView(s.page.content)
        frame.addView(s.page.content)
        a.setContentView(frame)
        save(frame, "9-settings-full-dark", heightDp = null)
    }
}
