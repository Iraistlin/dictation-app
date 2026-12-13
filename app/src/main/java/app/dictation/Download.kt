package app.dictation

import java.io.File
import java.io.RandomAccessFile
import java.net.HttpURLConnection
import java.net.URL

/**
 * Downloads a model file into the app's storage, picking up where a stopped
 * download left off. Used for both the speech model and the text model.
 */
object Download {
    /** Saves [url] to [dest] via [dest].part. Calls [progress] with (bytesDone, bytesTotal or -1). */
    fun file(url: String, dest: File, progress: (Long, Long) -> Unit) {
        val part = File(dest.path + ".part")
        var u = URL(url)
        var done = if (part.exists()) part.length() else 0L
        var conn: HttpURLConnection
        var redirects = 0
        while (true) {
            conn = u.openConnection() as HttpURLConnection
            conn.instanceFollowRedirects = false
            conn.connectTimeout = 20_000
            conn.readTimeout = 60_000
            conn.setRequestProperty("User-Agent", "dictation-app")
            if (done > 0) conn.setRequestProperty("Range", "bytes=$done-")
            val code = conn.responseCode
            if (code in 300..399) {
                val loc = conn.getHeaderField("Location") ?: throw IllegalStateException("Redirect without a location")
                u = URL(u, loc)
                conn.disconnect()
                if (++redirects > 8) throw IllegalStateException("Too many redirects")
                continue
            }
            if (code == 416) {
                // Already complete.
                conn.disconnect()
                part.renameTo(dest)
                return
            }
            if (code != 200 && code != 206) throw IllegalStateException("Download failed: HTTP $code")
            if (code == 200) done = 0
            break
        }
        val len = conn.contentLengthLong
        val total = if (len > 0) done + len else -1L
        conn.inputStream.use { input ->
            RandomAccessFile(part, "rw").use { out ->
                out.setLength(done)
                out.seek(done)
                val buf = ByteArray(1 shl 16)
                var lastReport = 0L
                while (true) {
                    val n = input.read(buf)
                    if (n < 0) break
                    out.write(buf, 0, n)
                    done += n
                    if (done - lastReport > 2_000_000) {
                        lastReport = done
                        progress(done, total)
                    }
                }
            }
        }
        conn.disconnect()
        if (total > 0 && done < total) throw IllegalStateException("Download stopped early")
        if (!part.renameTo(dest)) throw IllegalStateException("Could not save the model")
        progress(done, total)
    }
}
