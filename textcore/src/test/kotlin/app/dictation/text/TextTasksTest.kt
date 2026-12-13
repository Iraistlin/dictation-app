package app.dictation.text

import java.io.File
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertNull
import kotlin.test.fail

class TextTasksTest {
    private fun repoFile(path: String): File {
        var dir: File? = File("").absoluteFile
        while (dir != null) {
            val f = File(dir, path)
            if (f.exists()) return f
            dir = dir.parentFile
        }
        fail("Can't find $path")
    }

    /** Reads a flat JSON object of strings, which is all these files are. */
    private fun stringMap(file: File): Map<String, String> {
        val s = file.readText()
        val out = linkedMapOf<String, String>()
        var i = s.indexOf('{') + 1
        fun str(): String {
            while (s[i] != '"') i++
            i++
            val sb = StringBuilder()
            while (s[i] != '"') {
                if (s[i] == '\\') {
                    i++
                    sb.append(when (s[i]) { 'n' -> '\n'; 't' -> '\t'; else -> s[i] })
                } else sb.append(s[i])
                i++
            }
            i++
            return sb.toString()
        }
        while (true) {
            while (i < s.length && s[i] != '"' && s[i] != '}') i++
            if (i >= s.length || s[i] == '}') break
            val k = str()
            while (s[i] != ':') i++
            out[k] = str()
        }
        return out
    }

    @Test fun instructionsMatchTraining() {
        val tasks = stringMap(repoFile("tools/cleanup-train/tasks.json"))
        assertEquals(tasks.keys.toList(), TextTask.entries.map { it.key })
        for (t in TextTask.entries) assertEquals(tasks[t.key], t.instruction, t.key)
    }

    @Test fun retryMatchesEval() {
        assertEquals(stringMap(repoFile("tools/cleanup-train/retry.json")), RewriteCheck.retry)
    }

    @Test fun promptFormat() {
        val p = TextTask.prompt(TextTask.INSTRUCT, "hi", "make it loud")
        kotlin.test.assertTrue(p.contains("<|im_start|>user\nRequest: make it loud\n\nText:\nhi<|im_end|>"))
        kotlin.test.assertTrue(p.endsWith("<think>\n\n</think>\n\n"))
    }

    // The same cases as the Mac app's RewriteCheckTests.
    @Test fun findsDroppedNumbers() {
        val src = "Ship 14 boxes by March 3 for \$245.50, about 12% over."
        val out = "Ship the boxes by March 3, about 12% over budget."
        assertEquals(listOf("14", "\$245.50"), RewriteCheck.missingNumbers(src, out))
        assertEquals(emptyList(), RewriteCheck.missingNumbers("meet at 4:30", "Let's meet at 4.30."))
        assertEquals(emptyList(), RewriteCheck.missingNumbers("costs \$1,200", "It costs 1200 dollars."))
    }

    @Test fun shapeProblems() {
        val src = "So I talked to Dana about the launch and we agreed to push it to March 3 because the vendor needs two more weeks and the budget is still \$4,000 so nothing changes there."
        assertEquals("not shorter", RewriteCheck.problem(TextTask.SHORT, src, src))
        assertNull(RewriteCheck.problem(TextTask.SHORT, src, "Launch moves to March 3; the vendor needs two more weeks. Budget stays \$4,000."))
        assertEquals("lost numbers", RewriteCheck.problem(TextTask.SHORT, src, "Launch moves to March 3. Budget unchanged."))
        assertEquals("not longer", RewriteCheck.problem(TextTask.LONG, src, "Launch moves to March 3."))
        assertEquals("not a list", RewriteCheck.problem(TextTask.KEYPOINTS, src, "Launch moves to March 3, budget \$4,000."))
        assertNull(RewriteCheck.problem(TextTask.SUMMARY, src, "The launch moves to March 3 for the vendor."))
        assertEquals("too long", RewriteCheck.problem(TextTask.SUMMARY, src, "One. Two. Three."))
        assertNull(RewriteCheck.problem(TextTask.SUMMARY, src, "Meet Dr. Lee at 4 p.m. today."))
    }

    @Test fun retryRequestNamesMissingNumbers() {
        assertEquals(
            "Make this much shorter, about half as long. Keep these exactly: \$200, 4:30.",
            RewriteCheck.retryRequest(TextTask.SHORT, "Pay \$200 by 4:30", "Pay soon."),
        )
    }
}
