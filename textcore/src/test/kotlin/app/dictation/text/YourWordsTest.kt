package app.dictation.text

import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertNull

/** The same checks as the Mac's SnippetsTests and YourWordsTests. */
class SnippetsTest {
    private val s = Snippets.parse(
        "my address = 12 Oak Street\\nSpringfield\n" +
            "my work address = 400 Main Street\n" +
            "my signature = Thanks,\\nZach\n" +
            "no text =\n"
    )

    @Test fun parse() {
        assertEquals(3, s.entries.size)
        assertEquals("12 Oak Street\nSpringfield", s.entries[0].text)
    }

    @Test fun wholeDictationIsTheCue() {
        assertEquals("12 Oak Street\nSpringfield", s.expand("My address."))
        assertEquals("400 Main Street", s.expand("my work address"))
    }

    @Test fun insertInsideADictation() {
        assertEquals("See you then. Thanks,\nZach", s.expand("See you then. Insert my signature."))
        assertEquals("Ship it to, 400 Main Street please", s.expand("Ship it to, paste my work address, please"))
    }

    @Test fun otherwiseNothing() {
        assertNull(s.expand("Send it to my address."))
        assertNull(s.expand("I'll insert the photo later."))
        assertNull(Snippets().expand("my address"))
    }
}

class NameFixerTest {
    private val terms = listOf("Okafor", "Siobhan", "Kubernetes", "Grant", "Iraistlin")

    @Test fun nearMissIsFixed() {
        assertEquals("I talked to Okafor about it.", NameFixer.fix("I talked to Okafore about it.", terms))
        assertEquals("Ask Siobhan first.", NameFixer.fix("Ask Siobahn first.", terms))
        assertEquals("We moved to Kubernetes.", NameFixer.fix("We moved to Kubernettes.", terms))
    }

    @Test fun possessiveKeepsItsEnding() {
        assertEquals("That was Okafor's idea.", NameFixer.fix("That was Okafore's idea.", terms))
    }

    @Test fun splitWordsAreJoined() {
        assertEquals("Send it to Okafor today.", NameFixer.fix("Send it to Oka for today.", terms))
    }

    @Test fun ordinaryWordsStay() {
        assertEquals("We need a grand plan.", NameFixer.fix("We need a grand plan.", terms))
        assertEquals("Grand Canyon trip.", NameFixer.fix("Grand Canyon trip.", terms))
        assertEquals("okafore said hi.", NameFixer.fix("okafore said hi.", terms))
        assertEquals("Ask Oliver.", NameFixer.fix("Ask Oliver.", terms))
    }

    @Test fun shortNamesAreNotStretched() {
        assertEquals("Mike called.", NameFixer.fix("Mike called.", listOf("Mikel")))
    }

    @Test fun exactNameIsUntouched() {
        assertEquals("Okafor and Siobhan, then Iraistlin.", NameFixer.fix("Okafor and Siobhan, then Iraistlin.", terms))
    }

    @Test fun shortOrPhraseTermsAreIgnored() {
        assertEquals("Ask Annn.", NameFixer.fix("Ask Annn.", listOf("Ann", "New York")))
    }

    @Test fun lineBreaksAndPunctuationKept() {
        assertEquals("Hi Okafor,\n\nThanks!", NameFixer.fix("Hi Okafore,\n\nThanks!", terms))
    }

    @Test fun distance() {
        assertEquals(3, NameFixer.distance("kitten", "sitting"))
        assertEquals(3, NameFixer.distance("", "abc"))
        assertEquals(0, NameFixer.distance("same", "same"))
        assertEquals(1, NameFixer.distance("siobahn", "siobhan"))
    }
}

class WordLearnerTest {
    private fun entries(a: String, b: String, known: Set<String> = emptySet()) =
        WordLearner.suggestions(a, b, known).map { it.entry }

    @Test fun misheardNameIsSuggested() {
        assertEquals(listOf("oak a four = Okafor"), entries("Send it to oak a four by Friday.", "Send it to Okafor by Friday."))
    }

    @Test fun capitalsOnlyGivesTheWord() {
        assertEquals(listOf("Siobhan"), entries("I met siobhan today.", "I met Siobhan today."))
    }

    @Test fun ordinaryRewordingSuggestsNothing() {
        assertEquals(emptyList(), entries("I think we should go now.", "I think we should leave now."))
        assertEquals(emptyList(), entries("The report is due friday.", "The report is due Monday."))
    }

    @Test fun bigRewritesSuggestNothing() {
        assertEquals(
            emptyList(),
            entries(
                "Can you send me the numbers from last week please.",
                "Please share the figures from Quarterly Review Board meeting notes."
            )
        )
    }

    @Test fun knownWordsAreSkipped() {
        assertEquals(emptyList(), entries("Send it to oak a four.", "Send it to Okafor.", known = setOf("okafor")))
    }

    @Test fun productNames() {
        assertEquals(listOf("eye phone = iPhone"), entries("Open the eye phone app.", "Open the iPhone app."))
    }

    @Test fun formatterFixesNearMissNames() {
        val f = DictationFormatter(DictationFormatter.Config(names = listOf("Okafor")))
        val plain = DictationFormatter(DictationFormatter.Config())
        assertEquals(plain.format("um send it to Okafor today"), f.format("um send it to Okafore today"))
        assertEquals(plain.format("we need a grand plan"), f.format("we need a grand plan"))
    }
}
