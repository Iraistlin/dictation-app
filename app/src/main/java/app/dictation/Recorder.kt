package app.dictation

import android.annotation.SuppressLint
import android.media.AudioFormat
import android.media.AudioRecord
import android.media.MediaRecorder
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileOutputStream
import java.nio.ByteBuffer
import java.nio.ByteOrder

/** Records 16 kHz mono 16-bit audio, the format the model expects, and saves it as WAV. */
class Recorder {
    private val rate = 16_000
    @Volatile private var running = false
    private var thread: Thread? = null
    private val pcm = ByteArrayOutputStream()

    val isRecording: Boolean get() = running

    /** Seconds recorded so far. */
    val seconds: Double get() = synchronized(pcm) { pcm.size() / 2.0 / rate }

    @SuppressLint("MissingPermission")
    fun start() {
        if (running) return
        val minBuf = AudioRecord.getMinBufferSize(rate, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT)
        val bufSize = maxOf(minBuf, rate) // at least half a second
        val rec = AudioRecord(
            MediaRecorder.AudioSource.VOICE_RECOGNITION,
            rate,
            AudioFormat.CHANNEL_IN_MONO,
            AudioFormat.ENCODING_PCM_16BIT,
            bufSize,
        )
        if (rec.state != AudioRecord.STATE_INITIALIZED) {
            rec.release()
            throw IllegalStateException("The microphone could not be opened")
        }
        synchronized(pcm) { pcm.reset() }
        running = true
        rec.startRecording()
        thread = Thread {
            val buf = ByteArray(3200) // 100 ms
            try {
                while (running) {
                    val n = rec.read(buf, 0, buf.size)
                    if (n > 0) synchronized(pcm) { pcm.write(buf, 0, n) }
                }
            } finally {
                rec.stop()
                rec.release()
            }
        }.apply { start() }
    }

    /** Stops recording and writes the WAV file. Returns its length in seconds. */
    fun stop(out: File): Double {
        running = false
        thread?.join(2_000)
        thread = null
        val data = synchronized(pcm) { pcm.toByteArray() }
        writeWav(out, data)
        return data.size / 2.0 / rate
    }

    private fun writeWav(file: File, data: ByteArray) {
        val header = ByteBuffer.allocate(44).order(ByteOrder.LITTLE_ENDIAN).apply {
            put("RIFF".toByteArray())
            putInt(36 + data.size)
            put("WAVE".toByteArray())
            put("fmt ".toByteArray())
            putInt(16)
            putShort(1) // PCM
            putShort(1) // mono
            putInt(rate)
            putInt(rate * 2)
            putShort(2)
            putShort(16)
            put("data".toByteArray())
            putInt(data.size)
        }
        FileOutputStream(file).use {
            it.write(header.array())
            it.write(data)
        }
    }
}
