package app.dictation.text

import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertNull

/** The same cases as the Mac app's CleanupGuardTests. */
class CleanupGuardTest {
    private fun check(s: String, r: String) = CleanupGuard.check(s, r)?.why

    @Test fun fillersOut() {
        assertNull(check("Um, so I was, like, thinking we could push the launch to Friday.",
            "So I was thinking we could push the launch to Friday."))
    }

    @Test fun numbersWrittenAsDigits() {
        assertNull(check("The tickets were twenty five dollars each.", "The tickets were \$25 each."))
        assertNull(check("Let's meet at three thirty pm.", "Let's meet at 3:30 PM."))
        assertNull(check("The house sold for four hundred fifty thousand dollars.", "The house sold for \$450,000."))
        assertNull(check("The deadline is December fifth.", "The deadline is December 5th."))
        assertNull(check("Sales went up twelve percent last quarter.", "Sales went up 12% last quarter."))
        assertNull(check("I’ll call you at nine am", "I'll call you at 9 AM."))
    }

    @Test fun correctionMayCutMoreThanHalf() {
        assertNull(check("Turn left on Main, wait, turn right on Main.", "Turn right on Main."))
        assertEquals("cut too much", check("We should get pizza for the whole team tonight.", "Pizza."))
    }

    @Test fun falseStartsMayCutMoreThanHalf() {
        assertNull(check("So I was, the thing we, we need more folding chairs.", "We need more folding chairs."))
        assertEquals("cut too much", check("The thing is, you know, nobody read the email.", "Nobody read the email."))
    }

    @Test fun correctedWordsMayMoveUp() {
        assertNull(check("We need two dozen eggs, wait, make that three dozen.", "We need 3 dozen eggs."))
        assertEquals("changed words", check("Send it to Ann.", "Ann to send it."))
    }

    @Test fun andAfterNumbers() {
        val plumber = "um so the plumber is coming tomorrow at ten and he said it'll be like two hours"
        assertNull(check(plumber, "So the plumber is coming tomorrow at 10 and he said it'll be like 2 hours."))
        assertNull(check("It cost one hundred and five dollars.", "It cost \$105."))
        assertEquals("changed words", check("The repair was like four hundred dollars.", "The repair was \$4,000."))
    }

    @Test fun rejections() {
        assertEquals("changed words", check("Send it to Mark.", "Send it to Mike."))
        assertEquals("dropped a line break", check("Dear Sam\nThanks for the update.", "Dear Sam, thanks for the update."))
        assertEquals("empty", check("I need the report by Friday.", "   "))
        assertEquals("dropped a symbol", check("As he argues (Rasmussen 2019, 40).", "As he argues Rasmussen 2019, 40."))
        assertNull(check("Um, see (Rasmussen 2019).", "See (Rasmussen 2019)."))
    }

    @Test fun words() {
        assertEquals(listOf("the", "house", "sold", "for", "450000", "dollars"), CleanupGuard.words("The house sold for \$450,000."))
        assertEquals(listOf("let's", "meet", "at", "3", "30", "pm"), CleanupGuard.words("Let's meet at 3:30 PM."))
        assertEquals(listOf("i'll", "call", "you", "at", "9", "am"), CleanupGuard.words("I'll call you at 9 AM."))
    }

    @Test fun chooseFallsBackToRules() {
        assertEquals("Send it to Mark.", CleanupGuard.choose("Send it to Mark.", "Send it to Mike.").first)
        assertEquals("Call me.", CleanupGuard.choose("Um, call me.", " Call me. ").first)
    }
}

class HistoryToolsTest {
    private val day = 24L * 3600 * 1000

    @Test fun search() {
        val i = HistoryTools.Item(0, "Lunch at the Café on Friday")
        kotlin.test.assertTrue(HistoryTools.matches(i, "cafe friday"))
        kotlin.test.assertFalse(HistoryTools.matches(i, "cafe monday"))
    }

    @Test fun stats() {
        val now = 100 * day + 12 * 3600 * 1000
        val zone = java.time.ZoneOffset.UTC
        val items = listOf(
            HistoryTools.Item(now - 1000, "one two three four", 6.0),
            HistoryTools.Item(now - day, "five six", 6.0),
            HistoryTools.Item(now - 30 * day, "seven", 0.0),
        )
        val s = HistoryTools.stats(items, now, zone)
        assertEquals(3, s.dictations)
        assertEquals(7, s.words)
        assertEquals(6, s.wordsThisWeek)
        assertEquals(2, s.streakDays)
        assertEquals(35, s.wordsPerMinute)
    }

    @Test fun countWords() {
        assertEquals(3, HistoryTools.countWords("Hello, world - again!"))
    }
}
