import XCTest
@testable import DictationText

/// The same cases as textcore/src/test/.../DictationFormatterTest.kt, so the
/// phone and the Mac clean up text the same way. Add new cases to both.
final class DictationFormatterTests: XCTestCase {
    typealias W = DictationFormatter.Word
    let f = DictationFormatter()

    func testNewLineAndParagraph() {
        XCTAssertEqual("Dear Ana,\nThanks for dinner.\n\nSee you soon.",
            f.format("dear Ana comma new line thanks for dinner period new paragraph see you soon period"))
    }

    func testCommandsWithModelPunctuationAttached() {
        // Clean mode may punctuate the command words themselves.
        XCTAssertEqual("Hello.\nWorld.", f.format("Hello. New line. World."))
        XCTAssertEqual("Hello, world.", f.format("Hello, comma, world, period."))
    }

    func testSpokenMarkReplacesModelGuess() {
        XCTAssertEqual("Is it ready?", f.format("Is it ready. question mark"))
    }

    func testNewLineDropsModelComma() {
        XCTAssertEqual("First item\nSecond item", f.format("first item, new line second item"))
    }

    func testScratchThatRemovesCurrentSentence() {
        XCTAssertEqual("I'll be there at noon.", f.format("I'll be there at noon. I might be late scratch that"))
        XCTAssertEqual("Buy milk.", f.format("buy milk period buy eggs period scratch that"))
    }

    func testScratchThatItchIsLiteral() {
        XCTAssertEqual("I need to scratch that itch.", f.format("I need to scratch that itch."))
    }

    func testScratchThatWithPauseFromTimestamps() {
        let words = [
            W("send", 0, 200), W("it", 210, 300), W("Friday", 320, 700),
            W("scratch", 1200, 1500), W("that", 1500, 1700),
            W("send", 2300, 2500), W("it", 2510, 2600), W("Monday.", 2620, 3000),
        ]
        XCTAssertEqual("Send it Monday.", f.format(words: words))
    }

    func testAmbiguousWordsStayWords() {
        XCTAssertEqual("The period of history was short.", f.format("the period of history was short period"))
        XCTAssertEqual("Draw a new line under it.", f.format("draw a new line under it period"))
        XCTAssertEqual("The grace period ends Friday.", f.format("the grace period ends Friday period"))
    }

    func testLiteralEscape() {
        XCTAssertEqual("Say period out loud.", f.format("say literal period out loud period"))
    }

    func testFillersAndStutters() {
        XCTAssertEqual("I think we should go.", f.format("um I I think uh we should, um, go period"))
        XCTAssertEqual("And then.", f.format("and then um."))
        XCTAssertEqual("He had had enough.", f.format("he had had enough period"))
    }

    func testQuotesAndParens() {
        XCTAssertEqual("He said “hi” (twice).",
            f.format("he said open quote hi close quote open paren twice close paren period"))
    }

    func testCustomWordList() {
        let g = DictationFormatter(config: .init(replacements: [
            "avicenna": "Avicenna", "summa theologiae": "Summa Theologiae", "s t": "ST"]))
        XCTAssertEqual("Avicenna and the Summa Theologiae, see ST.",
            g.format("avicenna and the summa theologiae comma see s t period"))
    }

    func testCommandsOff() {
        let g = DictationFormatter(config: .init(voiceCommands: false))
        XCTAssertEqual("Type new line here", g.format("type new line here"))
    }

    func testCapitalizesStandaloneI() {
        XCTAssertEqual("Then I left.", f.format("then i left period"))
    }

    func testEmptyInput() {
        XCTAssertEqual("", f.format(""))
        XCTAssertEqual("", f.format("   "))
        XCTAssertEqual("", f.format("um uh"))
    }

    func testNoCapitalAfterAbbreviation() {
        XCTAssertEqual("Let's meet at 4 p.m. at the cafe on Main St. by the park.",
            f.format("let's meet at 4 p.m. at the cafe on Main St. by the park."))
        XCTAssertEqual("Done. Next one.", f.format("done. next one."))
    }
}
