package app.dictation

import android.content.Context
import app.dictation.text.CleanupGuard
import app.dictation.text.RewriteCheck
import app.dictation.text.TextTask
import java.io.BufferedInputStream
import java.io.File
import java.io.OutputStream
import java.util.concurrent.TimeUnit

/**
 * The trained MiniCPM5 1B text model, for smart cleanup and rewrites.
 *
 * The same GGUF file the Mac app uses is downloaded once from the project's
 * GitHub release. It runs in a small helper program (libdictllm.so, built in
 * CI) that the app starts the first time it needs the model. The helper keeps
 * the model loaded between dictations and quits by itself after a few idle
 * minutes, and the app stops it when it goes to the background, so the model
 * only holds memory while you're using it.
 */
class TextModel(private val context: Context) {

    companion object {
        const val URL = "https://github.com/Iraistlin/dictation-app/releases/download/text-model-r8r10dpofs2/dictation-text-q4_k_m.gguf"
        const val FILE_NAME = "dictation-text-r8r10dpofs2-q4_k_m.gguf"
        const val OLD_PREFIX = "dictation-text-"
        const val APPROX_BYTES = 688_067_200L
        private const val CONTEXT = 2048
        private const val IDLE_SECONDS = 300
        private const val THREADS = 6

        /** True while a download runs, so a second Settings page doesn't start another one. */
        @Volatile var downloading = false
            private set

        /** The latest download progress (bytes done, bytes total), for a Settings page opened mid-download. */
        @Volatile var progress: Pair<Long, Long> = 0L to APPROX_BYTES
            private set
    }

    class Failed(message: String) : Exception(message)

    val file: File get() = File(context.filesDir, FILE_NAME)
    /** Where a download in progress is kept until it's complete. */
    val partFile: File get() = File(file.path + ".part")
    private val binary: File get() = File(context.applicationInfo.nativeLibraryDir, "libdictllm.so")

    fun hasModel(): Boolean = file.exists() && file.length() > 300_000_000
    fun hasBinary(): Boolean = binary.exists()
    val ready: Boolean get() = hasModel() && hasBinary()

    /** Downloads the model and removes any older version of it. */
    fun download(onProgress: (Long, Long) -> Unit) {
        synchronized(TextModel::class.java) {
            if (downloading) throw Failed("A download is already running")
            downloading = true
        }
        try {
            Download.file(URL, file) { done, total ->
                progress = done to total
                onProgress(done, total)
            }
            removeOldVersions()
        } finally {
            downloading = false
        }
    }

    fun delete() {
        stop()
        file.delete()
        partFile.delete()
    }

    private fun removeOldVersions() {
        context.filesDir.listFiles()?.forEach {
            if (it.name.startsWith(OLD_PREFIX) && it.name != FILE_NAME && it.name != "$FILE_NAME.part") it.delete()
        }
    }

    private val lock = Any()
    // Set as soon as the helper starts, so stop() can reach it even while the model loads.
    @Volatile private var proc: Process? = null
    @Volatile private var stops = 0
    private var input: BufferedInputStream? = null
    private var output: OutputStream? = null

    /**
     * Quits the helper, which hands all of the model's memory back. It doesn't take the lock: a
     * running generate() holds it, and killing the helper is what ends that run (it then fails
     * with "stopped"), so the screen never waits on the model.
     */
    fun stop() {
        stops++
        proc?.destroy()
        proc = null
    }

    private fun readLine(ins: BufferedInputStream): String {
        val sb = StringBuilder()
        while (true) {
            val c = ins.read()
            if (c < 0) throw Failed("The text model stopped")
            if (c == '\n'.code) return sb.toString()
            sb.append(c.toChar())
        }
    }

    private fun start() {
        val pb = ProcessBuilder(
            binary.absolutePath, file.absolutePath, THREADS.toString(), CONTEXT.toString(), IDLE_SECONDS.toString(),
        ).directory(context.cacheDir).redirectErrorStream(false)
        pb.environment()["TMPDIR"] = context.cacheDir.absolutePath
        val p = pb.start()
        proc = p
        // Drain the helper's log so it can never block on a full pipe.
        Thread { runCatching { val b = ByteArray(4096); while (p.errorStream.read(b) >= 0) Unit } }.apply { isDaemon = true }.start()
        val ins = BufferedInputStream(p.inputStream)
        val first = readLine(ins)
        if (first != "READY") {
            p.destroy()
            throw Failed(first.removePrefix("ERR ").ifBlank { "The text model didn't start" })
        }
        input = ins
        output = p.outputStream
    }

    /** Runs one prompt through the model. Starts the helper if needed, and once more if it had quit. */
    private fun generate(prompt: String, maxTokens: Int): String = synchronized(lock) {
        if (!ready) throw Failed("The text model isn't downloaded")
        val stopsAtStart = stops
        for (attempt in 0..1) {
            if (proc?.isAlive != true) { proc?.destroy(); start() }
            try {
                val out = output!!
                val ins = input!!
                val bytes = prompt.toByteArray(Charsets.UTF_8)
                out.write("GEN $maxTokens ${bytes.size}\n".toByteArray())
                out.write(bytes)
                out.flush()
                val head = readLine(ins)
                if (head.startsWith("ERR")) throw Failed(head.removePrefix("ERR ").trim())
                val n = head.removePrefix("OK ").trim().toInt()
                val buf = ByteArray(n)
                var got = 0
                while (got < n) {
                    val k = ins.read(buf, got, n - got)
                    if (k < 0) throw Failed("The text model stopped")
                    got += k
                }
                return String(buf, Charsets.UTF_8).trim()
            } catch (e: Failed) {
                throw e
            } catch (e: Exception) {
                // The helper quit after being idle: start it again once. If stop() ended it, don't.
                proc?.destroy()
                proc = null
                if (attempt == 1 || stops != stopsAtStart) throw Failed("The text model stopped: ${e.message}")
            }
        }
        throw Failed("The text model stopped")
    }

    private fun run(task: TextTask, text: String, request: String? = null, extra: String? = null): String =
        generate(TextTask.prompt(task, text, request, extra), task.budget(text))

    /**
     * A rewrite, with one retry when the result is the wrong length or drops a number (same as the Mac app).
     * A summary that leaves out a name or runs long is asked for again with the summary instruction
     * plus what to fix, and the try with fewer faults is kept.
     */
    fun rewrite(task: TextTask, text: String, request: String? = null): String {
        val first = run(task, text, request)
        if (task == TextTask.SUMMARY && request == null) {
            val hint = RewriteCheck.summaryHint(text, first) ?: return first
            val second = runCatching { run(task, text, extra = hint) }.getOrNull() ?: return first
            return if (RewriteCheck.summaryFaults(text, second) < RewriteCheck.summaryFaults(text, first)) second else first
        }
        if (task == TextTask.INSTRUCT || RewriteCheck.problem(task, text, first) == null) return first
        val ask = RewriteCheck.retryRequest(task, text, first) ?: return first
        val second = runCatching { run(TextTask.INSTRUCT, text, ask) }.getOrNull() ?: return first
        return if (RewriteCheck.problem(task, text, second) == null) second else first
    }

    /** Smart cleanup with the safety check: if the model changed or added a word, the rules' text comes back. */
    fun cleanup(rulesText: String): Pair<String, String> {
        if (!ready || rulesText.isBlank()) return rulesText to ""
        val started = System.nanoTime()
        return try {
            val reply = run(TextTask.CLEANUP, rulesText)
            val ms = TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - started)
            val (text, why) = CleanupGuard.choose(rulesText, reply)
            if (why != null) rulesText to "smart cleanup skipped (${why.why}), $ms ms" else text to "smart cleanup $ms ms"
        } catch (e: Exception) {
            rulesText to "smart cleanup off: ${e.message}"
        }
    }
}
