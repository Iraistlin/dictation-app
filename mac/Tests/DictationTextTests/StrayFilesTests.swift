import XCTest
@testable import DictationText

final class StrayFilesTests: XCTestCase {
    func testReleaseZips() {
        XCTAssertEqual(StrayFiles.kind(of: "Dictation-mac-31.zip"), .releaseZip)
        XCTAssertEqual(StrayFiles.kind(of: "Nook-mac-51.zip"), .releaseZip)
        XCTAssertEqual(StrayFiles.kind(of: "Nook-mac-51 (1).zip"), .releaseZip)
        XCTAssertEqual(StrayFiles.kind(of: "Dictation-mac-31 (2).zip"), .releaseZip)
        XCTAssertEqual(StrayFiles.kind(of: "screens-mac-29.zip"), .releaseZip)
        XCTAssertNil(StrayFiles.kind(of: "Dictation-mac-.zip"))
        XCTAssertNil(StrayFiles.kind(of: "Dictation-mac-31 notes.zip"))
        XCTAssertNil(StrayFiles.kind(of: "Dictation notes.zip"))
    }

    func testModelCopies() {
        XCTAssertEqual(StrayFiles.kind(of: "cohere-transcribe-2-nano-q8_0.gguf"), .model)
        XCTAssertEqual(StrayFiles.kind(of: "cohere-transcribe-2-nano-q8_0 (1).gguf"), .model)
        XCTAssertEqual(StrayFiles.kind(of: "cohere-transcribe-2-nano-q8_0.gguf.download"), .model)
        XCTAssertEqual(StrayFiles.kind(of: "dictation-text-q4_k_m.gguf"), .model)
        XCTAssertEqual(StrayFiles.kind(of: "MiniCPM5-1B-Q4_K_M.gguf"), .model)
    }

    func testLeavesOtherFilesAlone() {
        XCTAssertNil(StrayFiles.kind(of: "llama-3-8b.gguf"))
        XCTAssertNil(StrayFiles.kind(of: "cohere-notes.pdf"))
        XCTAssertNil(StrayFiles.kind(of: "Thesis draft.docx"))
    }
}
