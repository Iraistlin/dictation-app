package app.dictation

import android.content.Context
import java.io.File
import java.util.concurrent.TimeUnit

/**
 * Runs Cohere Transcribe 2 Nano on the phone through CrispASR.
 *
 * The engine is a command-line program built for arm64 in CI and shipped
 * inside the app as libcrispasr.so. The model (a 481 MB Q8_0 GGUF file) is
 * downloaded once, on first launch, and kept in the app's private storage.
 */
class Engine(private val context: Context) {

    companion object {
        const val MODEL_URL =
            "https://huggingface.co/cstr/cohere-transcribe-2.0-nano-GGUF/resolve/main/cohere-transcribe-2-nano-q8_0.gguf"
        const val MODEL_NAME = "cohere-transcribe-2-nano-q8_0.gguf"
    }

    data class Result(
        val text: String,
        val audioSeconds: Double,
        val elapsedMs: Long,
        val log: String,
    )

    val modelFile: File get() = File(context.filesDir, MODEL_NAME)
    private val binary: File get() = File(context.applicationInfo.nativeLibraryDir, "libcrispasr.so")

    fun hasModel(): Boolean = modelFile.exists() && modelFile.length() > 100_000_000

    fun hasBinary(): Boolean = binary.exists()

    /** Downloads the model, resuming a partial download. Calls [progress] with (bytesDone, bytesTotal or -1). */
    fun downloadModel(progress: (Long, Long) -> Unit) = Download.file(MODEL_URL, modelFile, progress)

    /**
     * Transcribes a 16 kHz mono WAV file.
     * [clean] uses the model's clean mode (drops fillers, tidies punctuation).
     * [hotwords] nudges the model toward words on the user's list.
     */
    fun transcribe(
        wav: File,
        audioSeconds: Double,
        language: String = "en",
        clean: Boolean = true,
        hotwords: List<String> = emptyList(),
        threads: Int = 6,
    ): Result {
        val txtBase = File(context.cacheDir, "transcript")
        val txtFile = File(context.cacheDir, "transcript.txt")
        txtFile.delete()
        val cmd = mutableListOf(
            binary.absolutePath,
            "-m", modelFile.absolutePath,
            "-f", wav.absolutePath,
            "-l", language,
            "-t", threads.toString(),
            "--transcript-mode", if (clean) "clean" else "verbatim",
            "--no-timestamps",
            // Also write the transcript to a file, so reading it doesn't
            // depend on how the engine formats its screen output.
            "-otxt", "-of", txtBase.absolutePath,
        )
        if (hotwords.isNotEmpty()) {
            cmd += listOf("--hotwords", hotwords.joinToString(","))
        }
        val pb = ProcessBuilder(cmd)
            .directory(context.cacheDir)
            .redirectErrorStream(false)
        pb.environment()["HOME"] = context.filesDir.absolutePath
        pb.environment()["TMPDIR"] = context.cacheDir.absolutePath

        val start = System.nanoTime()
        val proc = pb.start()
        // Read both outputs on their own threads so the timeout below always
        // applies, even if the engine hangs with its output still open.
        val errBuf = StringBuilder()
        val outBuf = StringBuilder()
        val errThread = Thread {
            proc.errorStream.bufferedReader().forEachLine { synchronized(errBuf) { errBuf.appendLine(it) } }
        }.apply { start() }
        val outThread = Thread {
            proc.inputStream.bufferedReader().forEachLine { synchronized(outBuf) { outBuf.appendLine(it) } }
        }.apply { start() }
        val finished = proc.waitFor(10, TimeUnit.MINUTES)
        if (!finished) proc.destroyForcibly()
        outThread.join(2_000)
        errThread.join(2_000)
        val out = synchronized(outBuf) { outBuf.toString() }
        val elapsed = (System.nanoTime() - start) / 1_000_000
        if (!finished) {
            throw IllegalStateException("Transcription timed out")
        }
        val err = synchronized(errBuf) { errBuf.toString() }
        if (proc.exitValue() != 0) {
            throw IllegalStateException("Engine exited with ${proc.exitValue()}:\n" + err.takeLast(1500))
        }
        val fromFile = if (txtFile.exists()) txtFile.readText() else ""
        val source = fromFile.ifBlank { out }
        val text = source.lines()
            .map { it.trim().replace(Regex("^\\[[^\\]]*\\]\\s*"), "") }
            .filter { it.isNotEmpty() && !it.startsWith("crispasr") }
            .joinToString(" ")
        val log = "exit 0, text file ${if (txtFile.exists()) "written" else "missing"}\n" +
            "stdout:\n" + out.takeLast(1500) + "\nstderr:\n" + err.takeLast(3000)
        return Result(text, audioSeconds, elapsed, log)
    }
}
