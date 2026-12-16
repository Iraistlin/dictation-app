import DictationText
import XCTest

final class HelperFrameTests: XCTestCase {
    func testRoundTrip() throws {
        let samples: [Float] = [0, 0.25, -0.5, 1]
        let frame = try HelperFrame.encode(["id": 7, "op": "transcribe", "clean": true],
                                           payload: HelperFrame.payload(samples))
        let lengths = try XCTUnwrap(HelperFrame.lengths(frame.prefix(HelperFrame.prefixSize)))
        XCTAssertEqual(lengths.payload, samples.count * 4)
        let start = HelperFrame.prefixSize
        let header = try HelperFrame.header(frame.subdata(in: start..<(start + lengths.header)))
        XCTAssertEqual(header["id"] as? Int, 7)
        XCTAssertEqual(header["op"] as? String, "transcribe")
        XCTAssertEqual(header["clean"] as? Bool, true)
        let payload = frame.subdata(in: (start + lengths.header)..<frame.count)
        XCTAssertEqual(HelperFrame.samples(payload), samples)
    }

    func testRejectsOversizedLengths() {
        let bad = Data([0xff, 0xff, 0xff, 0x7f, 0, 0, 0, 0])
        XCTAssertNil(HelperFrame.lengths(bad))
        XCTAssertNil(HelperFrame.lengths(Data([1, 2, 3])))
    }

    func testEmptyPayloadGivesNoSamples() {
        XCTAssertEqual(HelperFrame.samples(Data()), [])
    }
}
