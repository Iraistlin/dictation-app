import XCTest
@testable import DictationText

final class NameFixerTests: XCTestCase {
    private let terms = ["Okafor", "Siobhan", "Kubernetes", "Grant", "Iraistlin"]

    func testNearMissIsFixed() {
        XCTAssertEqual(NameFixer.fix("I talked to Okafore about it.", terms: terms), "I talked to Okafor about it.")
        XCTAssertEqual(NameFixer.fix("Ask Siobahn first.", terms: terms), "Ask Siobhan first.")
        XCTAssertEqual(NameFixer.fix("We moved to Kubernettes.", terms: terms), "We moved to Kubernetes.")
    }

    func testPossessiveKeepsItsEnding() {
        XCTAssertEqual(NameFixer.fix("That was Okafore's idea.", terms: terms), "That was Okafor's idea.")
    }

    func testSplitWordsAreJoined() {
        XCTAssertEqual(NameFixer.fix("Send it to Oka for today.", terms: terms), "Send it to Okafor today.")
    }

    func testOrdinaryWordsStay() {
        // Lower case, a common word, or too far off: no change.
        XCTAssertEqual(NameFixer.fix("We need a grand plan.", terms: terms), "We need a grand plan.")
        XCTAssertEqual(NameFixer.fix("Grand Canyon trip.", terms: terms), "Grand Canyon trip.")
        XCTAssertEqual(NameFixer.fix("okafore said hi.", terms: terms), "okafore said hi.")
        XCTAssertEqual(NameFixer.fix("Ask Oliver.", terms: terms), "Ask Oliver.")
    }

    func testShortNamesAreNotStretched() {
        XCTAssertEqual(NameFixer.fix("Mike called.", terms: ["Mikel"]), "Mike called.")
    }

    func testExactNameIsUntouched() {
        XCTAssertEqual(NameFixer.fix("Okafor and Siobhan, then Iraistlin.", terms: terms),
                       "Okafor and Siobhan, then Iraistlin.")
    }

    func testShortOrPhraseTermsAreIgnored() {
        XCTAssertEqual(NameFixer.fix("Ask Annn.", terms: ["Ann", "New York"]), "Ask Annn.")
    }

    func testLineBreaksAndPunctuationKept() {
        XCTAssertEqual(NameFixer.fix("Hi Okafore,\n\nThanks!", terms: terms), "Hi Okafor,\n\nThanks!")
    }

    func testDistance() {
        XCTAssertEqual(NameFixer.distance("kitten", "sitting"), 3)
        XCTAssertEqual(NameFixer.distance("", "abc"), 3)
        XCTAssertEqual(NameFixer.distance("same", "same"), 0)
        XCTAssertEqual(NameFixer.distance("siobahn", "siobhan"), 1)
    }
}

final class WordLearnerTests: XCTestCase {
    private func entries(_ a: String, _ b: String, known: Set<String> = []) -> [String] {
        WordLearner.suggestions(original: a, edited: b, known: known).map(\.entry)
    }

    func testMisheardNameIsSuggested() {
        XCTAssertEqual(entries("Send it to oak a four by Friday.", "Send it to Okafor by Friday."),
                       ["oak a four = Okafor"])
    }

    func testCapitalsOnlyGivesTheWord() {
        XCTAssertEqual(entries("I met siobhan today.", "I met Siobhan today."), ["Siobhan"])
    }

    func testOrdinaryRewordingSuggestsNothing() {
        XCTAssertEqual(entries("I think we should go now.", "I think we should leave now."), [])
        XCTAssertEqual(entries("The report is due friday.", "The report is due Monday."), [])
    }

    func testBigRewritesSuggestNothing() {
        XCTAssertEqual(entries("Can you send me the numbers from last week please.",
                               "Please share the figures from Quarterly Review Board meeting notes."), [])
    }

    func testKnownWordsAreSkipped() {
        XCTAssertEqual(entries("Send it to oak a four.", "Send it to Okafor.", known: ["okafor"]), [])
    }

    func testProductNames() {
        XCTAssertEqual(entries("Open the eye phone app.", "Open the iPhone app."), ["eye phone = iPhone"])
    }
}

final class FormatterNamesTests: XCTestCase {
    func testFormatterFixesNearMissNames() {
        let f = DictationFormatter(config: .init(names: ["Okafor"]))
        let plain = DictationFormatter(config: .init())
        XCTAssertEqual(f.format("um send it to Okafore today"), plain.format("um send it to Okafor today"))
        XCTAssertEqual(f.format("we need a grand plan"), plain.format("we need a grand plan"))
    }
}
