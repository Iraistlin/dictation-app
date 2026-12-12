import XCTest
@testable import DictationText

final class SnippetsTests: XCTestCase {
    private let s = Snippets.parse("""
    my address = 12 Oak Street\\nSpringfield
    my work address = 400 Main Street
    my signature = Thanks,\\nZach
    no text =
    """)

    func testParse() {
        XCTAssertEqual(s.entries.count, 3)
        XCTAssertEqual(s.entries[0].text, "12 Oak Street\nSpringfield")
    }

    func testWholeDictationIsTheCue() {
        XCTAssertEqual(s.expand("My address."), "12 Oak Street\nSpringfield")
        XCTAssertEqual(s.expand("my work address"), "400 Main Street")
    }

    func testInsertInsideADictation() {
        XCTAssertEqual(s.expand("See you then. Insert my signature."), "See you then. Thanks,\nZach")
        XCTAssertEqual(s.expand("Ship it to, paste my work address, please"), "Ship it to, 400 Main Street please")
    }

    func testOtherwiseNothing() {
        XCTAssertNil(s.expand("Send it to my address."))
        XCTAssertNil(s.expand("I'll insert the photo later."))
        XCTAssertNil(Snippets().expand("my address"))
    }
}
