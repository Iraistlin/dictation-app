package app.dictation

import android.annotation.SuppressLint
import android.content.Context
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioRecord
import android.media.AudioRecordingConfiguration
import android.media.MediaRecorder
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileOutputStream
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.util.concurrent.Executors
import kotlin.math.log10
import kotlin.math.max
import kotlin.math.sqrt

/**
 * Records 16 kHz mono 16-bit audio, the format the model expects, from the
 * mic the user picked, and keeps enough numbers about the take to say
 * plainly what went wrong when nothing was heard.
 */
class Recorder(private val context: Context) {

    interface Listener {
        /** Called on the recording thread once audio is flowing. */
        fun onStarted(micName: String)
        /** Called on the recording thread when the mic can't be opened. */
        fun onFailed(message: String)
    }

    /** What one recording captured. Loudness is in dB below full scale. */
    data class Take(
        val seconds: Double,
        val peakDb: Double,
        val micName: String,
        val silencedBySystem: Boolean,
    ) {
        /** Every sample was zero: the mic was off or blocked, not just quiet. */
        val allSilent: Boolean get() = peakDb <= SILENT_DB
        /** Something came through, but too faint to be speech up close. */
        val veryQuiet: Boolean get() = !allSilent && peakDb < QUIET_DB
    }

    companion object {
        const val RATE = 16_000
        const val SILENT_DB = -90.0
        const val QUIET_DB = -45.0

        /** The audio sources offered in settings. Voice is tuned for speech. */
        val SOURCES = linkedMapOf(
            "voice" to MediaRecorder.AudioSource.VOICE_RECOGNITION,
            "raw" to MediaRecorder.AudioSource.UNPROCESSED,
            "mic" to MediaRecorder.AudioSource.MIC,
        )

        fun dbOf(amplitude: Double): Double =
            if (amplitude <= 0.0) -120.0 else 20 * log10(amplitude / 32768.0)
    }

    private val am = context.getSystemService(AudioManager::class.java)
    private val pcm = ByteArrayOutputStream()
    private var thread: Thread? = null
    @Volatile private var active: AudioRecord? = null

    @Volatile private var running = false
    @Volatile private var silenced = false
    @Volatile private var peak = 0
    @Volatile private var micName = ""

    /** Loudness of the last tenth of a second, from 0 (silence) to 1 (loud). */
    @Volatile var level = 0f
        private set

    val isRecording: Boolean get() = running

    /** Seconds recorded so far. */
    val seconds: Double get() = synchronized(pcm) { pcm.size() / 2.0 / RATE }

    /** Loudest moment so far, in dB below full scale. */
    val peakDb: Double get() = dbOf(peak.toDouble())

    /** True once the system has said another app has the mic. */
    val isSilencedBySystem: Boolean get() = silenced

    /**
     * Opens [mic] and starts recording on a background thread. [sourceKey]
     * is one of [SOURCES]; a Bluetooth headset always uses the call source,
     * since that is the only one Android routes to it.
     */
    fun start(mic: Mics.Mic, sourceKey: String, listener: Listener) {
        if (running) return
        // A take that is still shutting down must let go of the mic and the
        // headset link before the next one opens them.
        thread?.join(3_000)
        running = true
        silenced = false
        peak = 0
        level = 0f
        micName = mic.label
        synchronized(pcm) { pcm.reset() }
        thread = Thread({ record(mic, sourceKey, listener) }, "recorder").apply { start() }
    }

    @SuppressLint("MissingPermission")
    private fun record(mic: Mics.Mic, sourceKey: String, listener: Listener) {
        val callDevice = Mics.bluetoothCallDevice(context, mic)
        val oldMode = am.mode
        var rec: AudioRecord? = null
        val callbacks = Executors.newSingleThreadExecutor()
        try {
            if (mic.kind == Mics.Kind.BLUETOOTH) {
                if (callDevice == null) {
                    listener.onFailed("${mic.label} isn't connected anymore")
                    return
                }
                // Switch the headset into call mode so its mic turns on.
                am.mode = AudioManager.MODE_IN_COMMUNICATION
                if (!am.setCommunicationDevice(callDevice)) {
                    listener.onFailed("Android wouldn't switch to ${mic.label}'s mic")
                    return
                }
                val deadline = System.currentTimeMillis() + 3_000
                while (running && am.communicationDevice?.id != callDevice.id &&
                    System.currentTimeMillis() < deadline
                ) Thread.sleep(50)
                if (am.communicationDevice?.id != callDevice.id) {
                    if (running) listener.onFailed("${mic.label}'s mic didn't turn on. Try again, or pick the phone mic.")
                    return
                }
                Thread.sleep(250) // the headset link takes a moment to carry audio
            }
            if (!running) return

            val source = if (mic.kind == Mics.Kind.BLUETOOTH) {
                MediaRecorder.AudioSource.VOICE_COMMUNICATION
            } else {
                SOURCES[sourceKey] ?: MediaRecorder.AudioSource.VOICE_RECOGNITION
            }
            val format = AudioFormat.Builder()
                .setSampleRate(RATE)
                .setChannelMask(AudioFormat.CHANNEL_IN_MONO)
                .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                .build()
            val minBuf = AudioRecord.getMinBufferSize(RATE, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT)
            val r = AudioRecord.Builder()
                .setAudioSource(source)
                .setAudioFormat(format)
                .setBufferSizeInBytes(max(minBuf, RATE * 2))
                // Asks Android to keep the mic for this app while it's on screen,
                // rather than handing it to a voice assistant listening in the
                // background.
                .setPrivacySensitive(true)
                .build()
            rec = r
            active = r
            if (r.state != AudioRecord.STATE_INITIALIZED) {
                listener.onFailed("The microphone could not be opened")
                return
            }
            Mics.inputDevice(context, mic)?.let { r.setPreferredDevice(it) }
            r.registerAudioRecordingCallback(callbacks, object : AudioManager.AudioRecordingCallback() {
                override fun onRecordingConfigChanged(configs: MutableList<AudioRecordingConfiguration>) {
                    configs.firstOrNull { it.clientAudioSessionId == r.audioSessionId }
                        ?.let { if (it.isClientSilenced) silenced = true }
                }
            })
            r.startRecording()
            if (r.recordingState != AudioRecord.RECORDSTATE_RECORDING) {
                listener.onFailed("Another app is using the microphone")
                return
            }
            if (r.activeRecordingConfiguration?.isClientSilenced == true) silenced = true
            micName = r.routedDevice?.let { Mics.describe(it) } ?: mic.label
            listener.onStarted(micName)

            val shorts = ShortArray(RATE / 10) // 100 ms
            val bytes = ByteBuffer.allocate(shorts.size * 2).order(ByteOrder.LITTLE_ENDIAN)
            while (running) {
                val n = r.read(shorts, 0, shorts.size)
                if (n <= 0) {
                    if (n < 0) Thread.sleep(20)
                    continue
                }
                var sum = 0.0
                var top = 0
                bytes.clear()
                for (i in 0 until n) {
                    val s = shorts[i].toInt()
                    val a = if (s < 0) -s else s
                    if (a > top) top = a
                    sum += s.toDouble() * s
                    bytes.putShort(shorts[i])
                }
                if (top > peak) peak = top
                val db = dbOf(sqrt(sum / n))
                level = ((db + 55) / 45).toFloat().coerceIn(0f, 1f)
                synchronized(pcm) { pcm.write(bytes.array(), 0, n * 2) }
            }
        } catch (e: Exception) {
            listener.onFailed(e.message ?: "The microphone stopped working")
        } finally {
            running = false
            level = 0f
            active = null
            rec?.let {
                runCatching { it.stop() }
                it.release()
            }
            callbacks.shutdown()
            if (mic.kind == Mics.Kind.BLUETOOTH) {
                am.clearCommunicationDevice()
                am.mode = oldMode
            }
        }
    }

    /** Stops recording, writes the WAV file and returns what the take captured. */
    fun stop(out: File): Take {
        running = false
        // Stopping the recorder wakes a read that is still waiting for audio,
        // so the worker finishes, releases the mic and undoes the headset
        // routing before we hand back the take.
        active?.let { runCatching { it.stop() } }
        thread?.join(3_000)
        if (thread?.isAlive != true) thread = null
        val data = synchronized(pcm) { pcm.toByteArray() }
        writeWav(out, data)
        return Take(data.size / 2.0 / RATE, peakDb, micName, silenced)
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
            putInt(RATE)
            putInt(RATE * 2)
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
