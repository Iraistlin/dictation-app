package app.dictation

import android.Manifest
import android.app.Activity
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Typeface
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.text.Editable
import android.text.InputType
import android.text.TextWatcher
import android.text.format.DateUtils
import android.view.Gravity
import android.view.View
import android.view.ViewGroup.LayoutParams.MATCH_PARENT
import android.view.ViewGroup.LayoutParams.WRAP_CONTENT
import android.view.WindowInsets
import android.widget.Button
import android.widget.CheckBox
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import app.dictation.text.DictationFormatter
import java.io.File

class MainActivity : Activity() {

    private lateinit var engine: Engine
    private lateinit var history: History
    private val recorder = Recorder()
    private val main = Handler(Looper.getMainLooper())
    private val prefs by lazy { getSharedPreferences("settings", Context.MODE_PRIVATE) }

    private lateinit var status: TextView
    private lateinit var downloadBox: LinearLayout
    private lateinit var downloadButton: Button
    private lateinit var downloadBar: ProgressBar
    private lateinit var output: EditText
    private lateinit var recordButton: Button
    private lateinit var raw: TextView
    private lateinit var voiceCommands: CheckBox
    private lateinit var cleanMode: CheckBox
    private lateinit var autoCopy: CheckBox
    private lateinit var showRaw: CheckBox
    private lateinit var words: EditText
    private lateinit var search: EditText
    private lateinit var historyList: LinearLayout

    private var busy = false
    private var downloading = false

    private val tick = object : Runnable {
        override fun run() {
            if (recorder.isRecording) {
                val s = recorder.seconds.toInt()
                status.text = "Listening… %d:%02d".format(s / 60, s % 60)
                main.postDelayed(this, 250)
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        engine = Engine(this)
        history = History(this)
        setContentView(buildUi())
        refreshModelState()
        renderHistory()
    }

    // ---------- UI ----------

    private fun dp(v: Int) = (v * resources.displayMetrics.density).toInt()

    private fun buildUi(): View {
        val col = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(16), dp(12), dp(16), dp(24))
        }

        col.addView(TextView(this).apply {
            text = "Dictation"
            textSize = 26f
            typeface = Typeface.DEFAULT_BOLD
        })

        status = TextView(this).apply {
            textSize = 14f
            setPadding(0, dp(4), 0, dp(8))
        }
        col.addView(status)

        downloadBox = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        downloadButton = Button(this).apply {
            text = "Download speech model (481 MB)"
            setOnClickListener { startDownload() }
        }
        downloadBar = ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal).apply {
            max = 1000
            visibility = View.GONE
        }
        downloadBox.addView(downloadButton)
        downloadBox.addView(downloadBar)
        col.addView(downloadBox)

        output = EditText(this).apply {
            hint = "Tap Talk and start speaking. Say \"new line\", \"new paragraph\", \"period\" or \"scratch that\"."
            minLines = 6
            gravity = Gravity.TOP or Gravity.START
            textSize = 18f
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_MULTI_LINE or
                InputType.TYPE_TEXT_FLAG_CAP_SENTENCES
        }
        col.addView(output, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT))

        recordButton = Button(this).apply {
            text = "Talk"
            textSize = 22f
            minHeight = dp(72)
            setOnClickListener { toggleRecording() }
        }
        col.addView(recordButton, LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply {
            topMargin = dp(8)
        })

        val row = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL }
        fun small(label: String, action: () -> Unit) = Button(this).apply {
            text = label
            setOnClickListener { action() }
        }.also { row.addView(it, LinearLayout.LayoutParams(0, WRAP_CONTENT, 1f)) }
        small("Copy") { copy(output.text.toString()) }
        small("Share") { share(output.text.toString()) }
        small("Clear") { output.setText(""); raw.text = "" }
        col.addView(row)

        raw = TextView(this).apply {
            textSize = 13f
            setTextIsSelectable(true)
            visibility = View.GONE
            setPadding(0, dp(6), 0, dp(6))
        }
        col.addView(raw)

        col.addView(header("Settings"))
        voiceCommands = checkbox("Voice commands (new line, period, scratch that…)", "voice", true)
        cleanMode = checkbox("Clean mode (model removes ums and repeats)", "clean", true)
        autoCopy = checkbox("Copy each transcript automatically", "autocopy", true)
        showRaw = checkbox("Show the model's raw output", "raw", false) {
            raw.visibility = if (it && raw.text.isNotEmpty()) View.VISIBLE else View.GONE
        }
        listOf(voiceCommands, cleanMode, autoCopy, showRaw).forEach { col.addView(it) }

        words = EditText(this).apply {
            hint = "Your words, comma separated (names, terms)"
            setText(prefs.getString("words", ""))
            inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_MULTI_LINE
            addTextChangedListener(after { prefs.edit().putString("words", it).apply() })
        }
        col.addView(words)

        col.addView(header("History"))
        search = EditText(this).apply {
            hint = "Search history"
            inputType = InputType.TYPE_CLASS_TEXT
            addTextChangedListener(after { renderHistory() })
        }
        col.addView(search)
        historyList = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        col.addView(historyList)

        return ScrollView(this).apply {
            isFillViewport = true
            addView(col)
            setOnApplyWindowInsetsListener { v, insets ->
                val b = insets.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.ime())
                v.setPadding(b.left, b.top, b.right, b.bottom)
                insets
            }
        }
    }

    private fun header(t: String) = TextView(this).apply {
        text = t
        textSize = 18f
        typeface = Typeface.DEFAULT_BOLD
        setPadding(0, dp(20), 0, dp(4))
    }

    private fun checkbox(label: String, key: String, def: Boolean, onChange: (Boolean) -> Unit = {}) =
        CheckBox(this).apply {
            text = label
            isChecked = prefs.getBoolean(key, def)
            setOnCheckedChangeListener { _, on ->
                prefs.edit().putBoolean(key, on).apply()
                onChange(on)
            }
        }

    private fun after(f: (String) -> Unit) = object : TextWatcher {
        override fun beforeTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
        override fun onTextChanged(s: CharSequence?, a: Int, b: Int, c: Int) {}
        override fun afterTextChanged(s: Editable?) = f(s?.toString() ?: "")
    }

    // ---------- model ----------

    private fun refreshModelState() {
        val ready = engine.hasModel()
        downloadBox.visibility = if (ready) View.GONE else View.VISIBLE
        recordButton.isEnabled = ready && !busy
        status.text = when {
            !engine.hasBinary() -> "The speech engine is missing from this build."
            downloading -> status.text
            !ready -> "One-time setup: download the speech model. It runs fully offline after that."
            else -> "Ready. Everything stays on your phone."
        }
    }

    private fun startDownload() {
        if (downloading) return
        downloading = true
        downloadButton.isEnabled = false
        downloadBar.visibility = View.VISIBLE
        status.text = "Downloading the speech model…"
        Thread {
            try {
                engine.downloadModel { done, total ->
                    main.post {
                        if (total > 0) {
                            downloadBar.progress = (done * 1000 / total).toInt()
                            status.text = "Downloading the speech model… %d of %d MB"
                                .format(done / 1_000_000, total / 1_000_000)
                        } else {
                            status.text = "Downloading the speech model… %d MB".format(done / 1_000_000)
                        }
                    }
                }
                main.post {
                    downloading = false
                    refreshModelState()
                }
            } catch (e: Exception) {
                main.post {
                    downloading = false
                    downloadButton.isEnabled = true
                    downloadButton.text = "Resume download"
                    status.text = "Download stopped: ${e.message}. Tap to resume."
                }
            }
        }.start()
    }

    // ---------- recording ----------

    private fun toggleRecording() {
        if (recorder.isRecording) {
            stopAndTranscribe()
            return
        }
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), 1)
            return
        }
        try {
            recorder.start()
            recordButton.text = "Stop"
            main.post(tick)
        } catch (e: Exception) {
            status.text = e.message
        }
    }

    override fun onRequestPermissionsResult(code: Int, perms: Array<out String>, results: IntArray) {
        super.onRequestPermissionsResult(code, perms, results)
        if (code == 1 && results.firstOrNull() == PackageManager.PERMISSION_GRANTED) toggleRecording()
        else status.text = "Dictation needs the microphone to work."
    }

    private fun stopAndTranscribe() {
        val wav = File(cacheDir, "take.wav")
        val seconds = recorder.stop(wav)
        recordButton.text = "Talk"
        if (seconds < 0.3) {
            status.text = "That was too short to hear anything."
            return
        }
        busy = true
        recordButton.isEnabled = false
        status.text = "Transcribing %.1f s…".format(seconds)
        val clean = cleanMode.isChecked
        val wordList = words.text.toString().split(",").map { it.trim() }.filter { it.isNotEmpty() }
        Thread {
            try {
                val r = engine.transcribe(wav, seconds, clean = clean, hotwords = wordList)
                val formatter = DictationFormatter(
                    DictationFormatter.Config(
                        voiceCommands = voiceCommands.isChecked,
                        replacements = wordList.associateBy { it.lowercase() },
                    )
                )
                val text = formatter.format(r.text)
                main.post { deliver(text, r) }
            } catch (e: Exception) {
                main.post {
                    busy = false
                    refreshModelState()
                    status.text = "Something went wrong: ${e.message}"
                }
            }
        }.start()
    }

    private fun deliver(text: String, r: Engine.Result) {
        busy = false
        refreshModelState()
        val speed = if (r.elapsedMs > 0) r.audioSeconds * 1000 / r.elapsedMs else 0.0
        status.text = "%.1f s of speech in %.1f s (%.0fx real time)".format(
            r.audioSeconds, r.elapsedMs / 1000.0, speed
        )
        raw.text = "Model output: " + r.text
        raw.visibility = if (showRaw.isChecked) View.VISIBLE else View.GONE
        if (text.isBlank()) {
            status.text = status.text.toString() + ". No words heard."
            return
        }
        val current = output.text.toString()
        val joined = when {
            current.isEmpty() -> text.trimStart('\n')
            text.startsWith("\n") || current.endsWith("\n") -> current + text
            else -> "$current $text"
        }
        output.setText(joined)
        output.setSelection(joined.length)
        history.add(text)
        renderHistory()
        if (autoCopy.isChecked) copy(joined, quiet = true)
    }

    // ---------- copy, share, history ----------

    private fun copy(text: String, quiet: Boolean = false) {
        if (text.isBlank()) return
        val cm = getSystemService(ClipboardManager::class.java)
        cm.setPrimaryClip(ClipData.newPlainText("Dictation", text))
        if (!quiet) Toast.makeText(this, "Copied", Toast.LENGTH_SHORT).show()
    }

    private fun share(text: String) {
        if (text.isBlank()) return
        startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, text)
        }, "Share"))
    }

    private fun renderHistory() {
        historyList.removeAllViews()
        val q = search.text.toString().trim().lowercase()
        val items = history.all().filter { q.isEmpty() || it.text.lowercase().contains(q) }
        if (items.isEmpty()) {
            historyList.addView(TextView(this).apply {
                text = if (q.isEmpty()) "Your transcripts will show up here." else "No matches."
                setPadding(0, dp(8), 0, dp(8))
            })
            return
        }
        items.take(100).forEach { e ->
            historyList.addView(TextView(this).apply {
                val time = DateUtils.getRelativeTimeSpanString(e.time)
                text = "$time\n${e.text}"
                textSize = 15f
                setPadding(0, dp(10), 0, dp(10))
                setOnClickListener { copy(e.text) }
                setOnLongClickListener {
                    history.delete(e)
                    renderHistory()
                    Toast.makeText(this@MainActivity, "Deleted", Toast.LENGTH_SHORT).show()
                    true
                }
            })
        }
        historyList.addView(TextView(this).apply {
            text = "Tap an entry to copy it. Long-press to delete it."
            textSize = 12f
            setPadding(0, dp(8), 0, 0)
        })
    }

    override fun onDestroy() {
        if (recorder.isRecording) recorder.stop(File(cacheDir, "take.wav"))
        super.onDestroy()
    }
}
