package app.dictation.text

import app.dictation.text.DictationFormatter.Config
import app.dictation.text.DictationFormatter.Word
import java.io.File
import kotlin.test.Test
import kotlin.test.assertTrue
import kotlin.test.fail

/**
 * Runs every case in testdata/formatter-cases.txt. The Mac app's Swift tests
 * run the same file, so the phone and the Mac clean up text the same way.
 * Add new cases to that file, not here.
 */
class DictationFormatterTest {

    private class Case(
        val name: String,
        val text: String?,
        val words: List<Word>?,
        val expected: String,
        val config: Config,
    )

    private fun casesFile(): File {
        System.getProperty("casesFile")?.let { return File(it) }
        // Fallback when run outside Gradle: walk up to the repo root.
        var dir: File? = File("").absoluteFile
        while (dir != null) {
            val f = File(dir, "testdata/formatter-cases.txt")
            if (f.exists()) return f
            dir = dir.parentFile
        }
        fail("Can't find testdata/formatter-cases.txt")
    }

    private fun unescape(s: String) = s.replace("\\n", "\n").replace("\\t", "\t")

    private fun parse(file: File): List<Case> {
        val cases = ArrayList<Case>()
        var fields = LinkedHashMap<String, String>()
        var replacements = LinkedHashMap<String, String>()

        fun flush() {
            if (fields.isEmpty()) return
            val name = fields["name"] ?: fail("A case has no name: $fields")
            val out = fields["out"] ?: fail("Case '$name' has no out:")
            val words = fields["words"]?.split("|")?.map { part ->
                val bits = part.trim().split(Regex("\\s+"))
                require(bits.size == 3) { "Case '$name': bad word '$part'" }
                Word(bits[0], bits[1].toLong(), bits[2].toLong())
            }
            val text = fields["in"]
            if ((text == null) == (words == null)) fail("Case '$name' needs exactly one of in: or words:")
            val config = Config(
                voiceCommands = fields["voiceCommands"]?.toBooleanStrict() ?: true,
                replacements = replacements,
            )
            cases += Case(name, text?.let(::unescape), words, unescape(out), config)
            fields = LinkedHashMap()
            replacements = LinkedHashMap()
        }

        for (raw in file.readLines()) {
            val line = raw.trimEnd()
            if (line.isEmpty()) { flush(); continue }
            if (line.startsWith("#")) continue
            val colon = line.indexOf(':')
            require(colon > 0) { "Bad line in ${file.name}: $line" }
            val key = line.substring(0, colon).trim()
            val value = line.substring(colon + 1).removePrefix(" ")
            if (key == "replace") {
                val eq = value.indexOf('=')
                require(eq > 0) { "Bad replace line: $line" }
                replacements[value.substring(0, eq).trim()] = value.substring(eq + 1).trim()
            } else {
                require(key !in fields) { "Case has '$key' twice: $line" }
                fields[key] = value
            }
        }
        flush()
        return cases
    }

    @Test fun sharedCases() {
        val cases = parse(casesFile())
        assertTrue(cases.size >= 23, "Expected at least 23 cases, found ${cases.size}")
        val names = cases.map { it.name }
        assertTrue(names.size == names.toSet().size, "Two cases share a name")

        val failures = cases.mapNotNull { c ->
            val f = DictationFormatter(c.config)
            val got = if (c.words != null) f.format(c.words) else f.format(c.text!!)
            if (got == c.expected) null
            else "${c.name}\n  expected: ${c.expected.show()}\n  got:      ${got.show()}"
        }
        if (failures.isNotEmpty()) {
            fail("${failures.size} of ${cases.size} cases failed:\n" + failures.joinToString("\n"))
        }
        println("All ${cases.size} shared cases passed")
    }

    private fun String.show() = "\"" + replace("\n", "\\n").replace("\t", "\\t") + "\""
}
