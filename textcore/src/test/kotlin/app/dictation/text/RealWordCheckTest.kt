package app.dictation.text

import java.io.File
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.fail

/**
 * Runs every case in testdata/strict-guard-cases.txt, made from
 * tools/cleanup-train/strict_guard.py. The Mac app's Swift tests run the same
 * file. Add new cases to that file, not here.
 */
class RealWordCheckTest {

    private fun casesFile(): File {
        var dir: File? = File("").absoluteFile
        while (dir != null) {
            val f = File(dir, "testdata/strict-guard-cases.txt")
            if (f.exists()) return f
            dir = dir.parentFile
        }
        fail("Can't find testdata/strict-guard-cases.txt")
    }

    private fun unescape(s: String) = s.replace("\\n", "\n")

    @Test fun sharedCases() {
        val blocks = casesFile().readText().split("\n\n").map { b -> b.lines().filter { it.isNotBlank() && !it.startsWith("#") } }
            .filter { it.isNotEmpty() }
        var failed = 0
        for (b in blocks) {
            val f = b.associate { it.substringBefore(": ") to unescape(it.substringAfter(": ")) }
            val got = RealWordCheck.apply(f.getValue("source"), f.getValue("reply"))
            if (got != f.getValue("want")) {
                failed++
                println("FAIL\n  source: ${f["source"]}\n  reply:  ${f["reply"]}\n  want:   ${f["want"]}\n  got:    $got")
            }
        }
        assertEquals(0, failed, "$failed of ${blocks.size} shared cases failed")
        println("All ${blocks.size} shared word-check cases passed")
    }

    @Test fun throughChoose() {
        assertEquals(
            "We could just order pizza tonight.",
            CleanupGuard.choose("We could, you know, just order pizza tonight.", "Just order pizza tonight.").first,
        )
        assertEquals("Call me.", CleanupGuard.choose("Um, call me.", " Call me. ").first)
    }
}
