package app.dictation

import android.Manifest
import android.app.Activity
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.pm.PackageManager
import android.media.MediaPlayer
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.WindowInsetsController
import android.widget.Toast
import java.io.File

class SettingsActivity : Activity(), SettingsScreen.TestActions {

    private lateinit var screen: SettingsScreen
    private lateinit var recorder: Recorder
    private val main = Handler(Looper.getMainLooper())
    private val prefs by lazy { getSharedPreferences("settings", Context.MODE_PRIVATE) }
    private val testFile by lazy { File(cacheDir, "mic-test.wav") }
    private var player: MediaPlayer? = null
    private var testing = false

    private val tick = object : Runnable {
        override fun run() {
            if (!testing) return
            screen.testMeter.push(recorder.level)
            val warn = recorder.seconds > 1.5 && recorder.peakDb < -70
            screen.testStatus.text = if (warn) "Not hearing anything yet" else "Listening… %.0f s".format(recorder.seconds)
            main.postDelayed(this, 60)
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        recorder = Recorder(this)
        val mics = runCatching { Mics.available(this) }.getOrDefault(emptyList())
        screen = SettingsScreen(this, prefs, mics) { finish() }
        screen.testActions = this
        setContentView(screen.page.root)
        if (!screen.page.p.dark) {
            val light = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or
                WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
            window.insetsController?.setSystemBarsAppearance(light, light)
        }
        val last = File(filesDir, "last-run.txt")
        if (last.exists()) screen.details.text = last.readText().trim()
    }

    override fun onTestToggle() {
        if (testing) {
            testing = false
            val take = recorder.stop(testFile)
            screen.testMeter.active = false
            screen.testButton.text = "Start test"
            screen.testStatus.text = when {
                take.silencedBySystem -> "Another app had the mic, so this one got silence."
                take.allSilent -> "${take.micName} sent pure silence."
                take.veryQuiet -> "${take.micName} heard you, but very faintly (%.0f dB).".format(take.peakDb)
                else -> "${take.micName} heard you fine (loudest %.0f dB). Tap Play to listen.".format(take.peakDb)
            }
            return
        }
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), 1)
            return
        }
        stopPlayback()
        val mic = Mics.resolve(this, prefs.getString("mic", Mics.AUTO) ?: Mics.AUTO)
        screen.testStatus.text = "Opening ${mic.label}…"
        screen.testButton.text = "Stop"
        testing = true
        recorder.start(mic, prefs.getString("source", "voice") ?: "voice", object : Recorder.Listener {
            override fun onStarted(micName: String) {
                main.post {
                    screen.testMeter.active = true
                    main.post(tick)
                }
            }

            override fun onFailed(message: String) {
                main.post {
                    testing = false
                    screen.testButton.text = "Start test"
                    screen.testStatus.text = message
                }
            }
        })
    }

    override fun onRequestPermissionsResult(code: Int, perms: Array<out String>, results: IntArray) {
        super.onRequestPermissionsResult(code, perms, results)
        if (results.firstOrNull() == PackageManager.PERMISSION_GRANTED) onTestToggle()
    }

    override fun onTestPlay() {
        if (player != null) return stopPlayback()
        if (testing) onTestToggle()
        if (!testFile.exists() || testFile.length() <= 44) {
            screen.testStatus.text = "Record a test first"
            return
        }
        player = MediaPlayer().apply {
            setDataSource(testFile.absolutePath)
            setOnCompletionListener { stopPlayback() }
            prepare()
            start()
        }
    }

    private fun stopPlayback() {
        player?.release()
        player = null
    }

    override fun onCopyDetails() {
        getSystemService(ClipboardManager::class.java)
            .setPrimaryClip(ClipData.newPlainText("Dictation details", screen.details.text))
        Toast.makeText(this, "Copied", Toast.LENGTH_SHORT).show()
    }

    override fun onPause() {
        if (testing) onTestToggle()
        stopPlayback()
        super.onPause()
    }
}
