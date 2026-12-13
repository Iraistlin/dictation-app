package app.dictation

import android.Manifest
import android.app.Activity
import android.app.AlertDialog
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.media.MediaPlayer
import android.os.Bundle
import android.os.SystemClock
import android.os.Handler
import android.os.Looper
import android.view.WindowInsetsController
import app.dictation.text.DictationFormatter
import java.io.File

class MainActivity : Activity(), DictationScreen.Actions {

    private lateinit var engine: Engine
    private lateinit var history: History
    private lateinit var recorder: Recorder
    private lateinit var screen: DictationScreen
    private val main = Handler(Looper.getMainLooper())
    private val prefs by lazy { getSharedPreferences("settings", Context.MODE_PRIVATE) }
    private val takeFile by lazy { File(cacheDir, "take.wav") }

    private var busy = false
    private var downloading = false
    private var player: MediaPlayer? = null
    private var mic: Mics.Mic? = null

    private val tick = object : Runnable {
        override fun run() {
            if (!recorder.isRecording || screen.record.mode != RecordButton.Mode.LISTENING) return
            val level = recorder.level
            screen.meter.push(level)
            screen.record.level = level
            val s = recorder.seconds
            val clock = "%d:%02d".format(s.toInt() / 60, s.toInt() % 60)
            val name = mic?.label ?: "the mic"
            when {
                recorder.isSilencedBySystem ->
                    screen.setStatus("Another app has the mic, so this one hears nothing", DictationScreen.Tone.WARN)
                s > 1.5 && recorder.peakDb < -70 ->
                    screen.setStatus("Not hearing anything from $name · $clock", DictationScreen.Tone.WARN)
                else -> screen.setStatus("Listening on $name · $clock", DictationScreen.Tone.LIVE)
            }
            main.postDelayed(this, 60)
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        engine = Engine(this)
        history = History(this)
        recorder = Recorder(this)
        screen = DictationScreen(this)
        screen.actions = this
        setContentView(screen.root)
        if (!screen.p.dark) {
            val light = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or
                WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
            window.insetsController?.setSystemBarsAppearance(light, light)
        }
        screen.text.setText(prefs.getString("draft", ""))
        screen.text.addTextChangedListener(object : android.text.TextWatcher {
            override fun beforeTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
            override fun onTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
            override fun afterTextChanged(s: android.text.Editable?) = screen.refreshTextActions()
        })
    }

    override fun onResume() {
        super.onResume()
        refreshMic()
        refreshModelState()
    }

    override fun onPause() {
        prefs.edit().putString("draft", screen.text.text.toString()).apply()
        super.onPause()
    }

    // ---------- model ----------

    private fun refreshModelState() {
        val ready = engine.hasModel()
        screen.showSetup(!ready)
        if (recorder.isRecording) return
        screen.record.mode = when {
            busy -> RecordButton.Mode.WORKING
            ready -> RecordButton.Mode.IDLE
            else -> RecordButton.Mode.DISABLED
        }
        when {
            !engine.hasBinary() -> screen.setStatus("The speech engine is missing from this build.", DictationScreen.Tone.WARN)
            !ready && !downloading -> screen.setStatus("")
            ready && !busy && screen.text.text.isNullOrEmpty() -> screen.setStatus("")
        }
    }

    /** ", about 2 min left", once there's enough to judge the speed. */
    private fun timeLeft(done: Long, total: Long, elapsedMs: Long): String {
        if (total <= 0 || done < 2_000_000 || elapsedMs < 2000) return ""
        val secs = ((total - done) / (done.toDouble() / elapsedMs) / 1000).toLong()
        return when {
            secs < 60 -> ", about ${maxOf(5, (secs + 4) / 5 * 5)} s left"
            else -> ", about ${(secs + 30) / 60} min left"
        }
    }

    override fun onDownload() {
        if (downloading) return
        downloading = true
        screen.setDownload("Starting the download…", 0f, "Downloading…", false)
        val started = SystemClock.elapsedRealtime()
        Thread {
            try {
                engine.downloadModel { done, total ->
                    main.post {
                        val mb = "%d of %d MB".format(done / 1_000_000, total / 1_000_000)
                        val left = timeLeft(done, total, SystemClock.elapsedRealtime() - started)
                        if (total > 0) screen.setDownload("Downloading the speech model. $mb$left", done.toFloat() / total, "Downloading…", false)
                        else screen.setDownload("Downloading the speech model. ${done / 1_000_000} MB", null, "Downloading…", false)
                    }
                }
                main.post {
                    downloading = false
                    refreshModelState()
                    screen.setStatus("Ready. Tap the mic and start talking.", DictationScreen.Tone.GOOD)
                }
            } catch (e: Exception) {
                main.post {
                    downloading = false
                    screen.setDownload("The download stopped (${e.message}). Tap to pick up where it left off.", null, "Resume download", true)
                }
            }
        }.start()
    }

    // ---------- mic ----------

    private fun refreshMic() {
        val m = Mics.resolve(this, prefs.getString("mic", Mics.AUTO) ?: Mics.AUTO)
        mic = m
        screen.setMic(m.label, m.kind)
    }

    override fun onPickMic() {
        if (recorder.isRecording) return
        val mics = Mics.available(this)
        val saved = prefs.getString("mic", Mics.AUTO)
        val labels = listOf("Automatic (a headset when one is connected)") + mics.map { it.label }
        val ids = listOf(Mics.AUTO) + mics.map { it.id }
        AlertDialog.Builder(this)
            .setTitle("Which mic?")
            .setSingleChoiceItems(labels.toTypedArray(), ids.indexOf(saved).coerceAtLeast(0)) { d, i ->
                prefs.edit().putString("mic", ids[i]).apply()
                refreshMic()
                screen.showProblem(null)
                d.dismiss()
            }
            .setNegativeButton("Cancel", null)
            .show()
    }

    // ---------- recording ----------

    override fun onRecord() {
        when (screen.record.mode) {
            RecordButton.Mode.LISTENING -> stopAndTranscribe()
            RecordButton.Mode.STARTING -> {
                recorder.stop(takeFile)
                screen.record.mode = RecordButton.Mode.IDLE
                screen.setStatus("Cancelled")
            }
            RecordButton.Mode.IDLE -> startRecording()
            RecordButton.Mode.DISABLED ->
                if (!engine.hasModel()) screen.setStatus("Download the speech model first", DictationScreen.Tone.WARN)
            RecordButton.Mode.WORKING -> {}
        }
    }

    private fun startRecording() {
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), 1)
            return
        }
        stopPlayback()
        refreshMic()
        val m = mic ?: return
        screen.showProblem(null)
        screen.record.mode = RecordButton.Mode.STARTING
        screen.setStatus("Opening ${m.label}…", DictationScreen.Tone.LIVE)
        recorder.start(m, prefs.getString("source", "voice") ?: "voice", object : Recorder.Listener {
            override fun onStarted(micName: String) = main.post {
                if (screen.record.mode != RecordButton.Mode.STARTING) return@post
                mic = m.copy(label = micName)
                screen.record.mode = RecordButton.Mode.LISTENING
                screen.meter.active = true
                main.post(tick)
            }.let { }

            override fun onFailed(message: String) = main.post {
                screen.record.mode = RecordButton.Mode.IDLE
                screen.meter.active = false
                screen.setStatus("")
                screen.showProblem(message)
            }.let { }
        })
    }

    override fun onRequestPermissionsResult(code: Int, perms: Array<out String>, results: IntArray) {
        super.onRequestPermissionsResult(code, perms, results)
        if (code == 1 && results.firstOrNull() == PackageManager.PERMISSION_GRANTED) startRecording()
        else screen.showProblem("Dictation needs the microphone. You can allow it in the app's settings under Permissions.")
    }

    private fun stopAndTranscribe() {
        val take = recorder.stop(takeFile)
        screen.meter.active = false
        screen.record.level = 0f
        saveDetails(take, null)
        when {
            take.seconds < 0.5 -> {
                screen.record.mode = RecordButton.Mode.IDLE
                screen.setStatus("That was too short. Tap, talk, then tap again.")
                return
            }
            take.silencedBySystem -> {
                screen.record.mode = RecordButton.Mode.IDLE
                screen.setStatus("")
                screen.showProblem(
                    "Another app had the mic while you talked, like a call or a voice assistant, " +
                        "so Android gave this app silence. Close that app and try again."
                )
                return
            }
            take.allSilent -> {
                screen.record.mode = RecordButton.Mode.IDLE
                screen.setStatus("")
                screen.showProblem(
                    "${take.micName} sent pure silence. If you're on a headset, try picking it by name, " +
                        "or switch to the phone mic. Also check that Mic access is on in Quick settings."
                )
                return
            }
        }

        busy = true
        screen.record.mode = RecordButton.Mode.WORKING
        screen.setStatus("Transcribing %.1f seconds…".format(take.seconds))
        val clean = prefs.getBoolean("clean", true)
        val commands = prefs.getBoolean("voice", true)
        val wordList = (prefs.getString("words", "") ?: "").split(",").map { it.trim() }.filter { it.isNotEmpty() }
        Thread {
            try {
                val r = engine.transcribe(takeFile, take.seconds, clean = clean, hotwords = wordList)
                val formatter = DictationFormatter(
                    DictationFormatter.Config(
                        voiceCommands = commands,
                        replacements = wordList.associateBy { it.lowercase() },
                    )
                )
                val text = formatter.format(r.text)
                saveDetails(take, r)
                main.post { deliver(text, r, take) }
            } catch (e: Exception) {
                saveDetails(take, null, e.message)
                main.post {
                    busy = false
                    refreshModelState()
                    screen.setStatus("")
                    screen.showProblem("The speech engine hit a problem: ${e.message?.lineSequence()?.firstOrNull()}. Details are in Settings.")
                }
            }
        }.start()
    }

    private fun deliver(text: String, r: Engine.Result, take: Recorder.Take) {
        busy = false
        refreshModelState()
        if (text.isBlank()) {
            screen.setStatus("")
            val loudness = if (take.veryQuiet) "very quiet" else "loud enough"
            screen.showProblem(
                "No words came back. ${take.micName} was $loudness (loudest moment %.0f dB). ".format(take.peakDb) +
                    "Play the recording to hear what the mic caught."
            )
            return
        }
        val speed = if (r.elapsedMs > 0) r.audioSeconds * 1000 / r.elapsedMs else 0.0
        screen.setStatus("%.1f s of speech in %.1f s · %.0fx real time".format(r.audioSeconds, r.elapsedMs / 1000.0, speed))
        if (take.veryQuiet) screen.showProblem("${take.micName} sounded very quiet, so some words may be missing.")
        val current = screen.text.text.toString()
        val joined = when {
            current.isEmpty() -> text.trimStart('\n')
            text.startsWith("\n") || current.endsWith("\n") -> current + text
            else -> "$current $text"
        }
        screen.text.setText(joined)
        screen.text.setSelection(joined.length)
        history.add(text)
        if (prefs.getBoolean("autocopy", true)) {
            copy(joined, quiet = true)
            screen.flashCopied()
        }
    }

    /** Keeps what the last take and the engine did, for Settings > Last transcription. */
    private fun saveDetails(take: Recorder.Take, r: Engine.Result?, error: String? = null) {
        val sb = StringBuilder()
        sb.appendLine("Mic: ${take.micName}")
        sb.appendLine("Length: %.1f s".format(take.seconds))
        sb.appendLine("Loudest moment: %.0f dB".format(take.peakDb))
        sb.appendLine("Silenced by another app: ${if (take.silencedBySystem) "yes" else "no"}")
        sb.appendLine("Source: ${prefs.getString("source", "voice")}")
        if (r != null) {
            sb.appendLine("Engine time: ${r.elapsedMs} ms")
            sb.appendLine("Model text: ${r.text.ifBlank { "(none)" }}")
            sb.appendLine()
            sb.appendLine(r.log)
        }
        if (error != null) sb.appendLine("Engine error: $error")
        runCatching { File(filesDir, "last-run.txt").writeText(sb.toString()) }
    }

    // ---------- playback ----------

    override fun onPlayLast() {
        if (player != null) {
            stopPlayback()
            return
        }
        if (!takeFile.exists() || takeFile.length() <= 44) {
            screen.setStatus("There's no recording yet")
            return
        }
        player = MediaPlayer().apply {
            setDataSource(takeFile.absolutePath)
            setOnCompletionListener { stopPlayback() }
            prepare()
            start()
        }
        screen.setStatus("Playing your last recording. Tap Play again to stop.")
    }

    private fun stopPlayback() {
        player?.release()
        player = null
    }

    // ---------- text ----------

    override fun onCopy() = copy(screen.text.text.toString())

    override fun onShare() {
        val text = screen.text.text.toString()
        if (text.isBlank()) return
        startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, text)
        }, "Share"))
    }

    override fun onClear() {
        screen.text.setText("")
        screen.showProblem(null)
        screen.setStatus("")
    }

    private fun copy(text: String, quiet: Boolean = false) {
        if (text.isBlank()) return
        val cm = getSystemService(ClipboardManager::class.java)
        cm.setPrimaryClip(ClipData.newPlainText("Dictation", text))
        if (!quiet) screen.flashCopied()
    }

    override fun onHistory() = startActivity(Intent(this, HistoryActivity::class.java))

    override fun onSettings() = startActivity(Intent(this, SettingsActivity::class.java))

    override fun onDestroy() {
        if (recorder.isRecording) recorder.stop(takeFile)
        stopPlayback()
        super.onDestroy()
    }
}
