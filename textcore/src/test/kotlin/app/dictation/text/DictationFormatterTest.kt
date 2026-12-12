package app.dictation.text

import app.dictation.text.DictationFormatter.Word
import kotlin.test.Test
import kotlin.test.assertEquals

class DictationFormatterTest {
    private val f = DictationFormatter()

    @Test fun newLineAndParagraph() {
        assertEquals("Dear Ana,\nThanks for dinner.\n\nSee you soon.",
            f.format("dear Ana comma new line thanks for dinner period new paragraph see you soon period"))
    }

    @Test fun commandsWithModelPunctuationAttached() {
        // Clean mode may punctuate the command words themselves.
        assertEquals("Hello.\nWorld.", f.format("Hello. New line. World."))
        assertEquals("Hello, world.", f.format("Hello, comma, world, period."))
    }

    @Test fun spokenMarkReplacesModelGuess() {
        assertEquals("Is it ready?", f.format("Is it ready. question mark"))
    }

    @Test fun newLineDropsModelComma() {
        assertEquals("First item\nSecond item", f.format("first item, new line second item"))
    }

    @Test fun scratchThatRemovesCurrentSentence() {
        assertEquals("I'll be there at noon.", f.format("I'll be there at noon. I might be late scratch that"))
        assertEquals("Buy milk.", f.format("buy milk period buy eggs period scratch that"))
    }

    @Test fun scratchThatItchIsLiteral() {
        assertEquals("I need to scratch that itch.", f.format("I need to scratch that itch."))
    }

    @Test fun scratchThatWithPauseFromTimestamps() {
        val words = listOf(
            Word("send", 0, 200), Word("it", 210, 300), Word("Friday", 320, 700),
            Word("scratch", 1200, 1500), Word("that", 1500, 1700),
            Word("send", 2300, 2500), Word("it", 2510, 2600), Word("Monday.", 2620, 3000),
        )
        assertEquals("Send it Monday.", f.format(words))
    }

    @Test fun ambiguousWordsStayWords() {
        assertEquals("The period of history was short.", f.format("the period of history was short period"))
        assertEquals("Draw a new line under it.", f.format("draw a new line under it period"))
        assertEquals("The grace period ends Friday.", f.format("the grace period ends Friday period"))
    }

    @Test fun literalEscape() {
        assertEquals("Say period out loud.", f.format("say literal period out loud period"))
    }

    @Test fun fillersAndStutters() {
        assertEquals("I think we should go.", f.format("um I I think uh we should, um, go period"))
        assertEquals("And then.", f.format("and then um."))
        assertEquals("He had had enough.", f.format("he had had enough period"))
    }

    @Test fun quotesAndParens() {
        assertEquals("He said “hi” (twice).",
            f.format("he said open quote hi close quote open paren twice close paren period"))
    }

    @Test fun customWordList() {
        val g = DictationFormatter(DictationFormatter.Config(replacements = mapOf(
            "avicenna" to "Avicenna", "summa theologiae" to "Summa Theologiae", "s t" to "ST")))
        assertEquals("Avicenna and the Summa Theologiae, see ST.",
            g.format("avicenna and the summa theologiae comma see s t period"))
    }

    @Test fun commandsOff() {
        val g = DictationFormatter(DictationFormatter.Config(voiceCommands = false))
        assertEquals("Type new line here", g.format("type new line here"))
    }

    @Test fun capitalizesStandaloneI() {
        assertEquals("Then I left.", f.format("then i left period"))
    }

    @Test fun noCapitalAfterAbbreviation() {
        assertEquals("Let's meet at 4 p.m. at the cafe on Main St. by the park.",
            f.format("let's meet at 4 p.m. at the cafe on Main St. by the park."))
        assertEquals("Done. Next one.", f.format("done. next one."))
    }
}
