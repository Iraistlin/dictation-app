import XCTest
@testable import DictationText

private final class FakeModel: HostedModel {
    let hostName: String
    let residentBytes: Int64
    private let loaded = LockedFlag()
    var isLoadedNow: Bool { loaded.value }

    init(_ name: String, gb: Double) {
        hostName = name
        residentBytes = Int64(gb * 1_000_000_000)
    }

    func load(in host: ModelHost) {
        host.makeRoom(for: self)
        loaded.value = true
    }

    func unloadSoon() { loaded.value = false }
}

final class ModelHostTests: XCTestCase {
    func testSpeechAndTextFitTogether() {
        let host = ModelHost(budgetBytes: 2_000_000_000)
        let speech = FakeModel("speech", gb: 0.5)
        let text = FakeModel("text", gb: 0.7)
        speech.load(in: host)
        text.load(in: host)
        XCTAssertTrue(speech.isLoadedNow)
        XCTAssertTrue(text.isLoadedNow)
    }

    func testBigModelPushesOutTheLeastRecentlyUsedFirst() {
        let host = ModelHost(budgetBytes: 2_000_000_000)
        let speech = FakeModel("speech", gb: 0.5)
        let text = FakeModel("text", gb: 0.7)
        let coder = FakeModel("coder", gb: 1.2)
        speech.load(in: host)
        text.load(in: host)
        host.used(speech)
        // 0.5 + 0.7 + 1.2 is over 2 GB; dropping the text model (used longest ago) is enough.
        XCTAssertEqual(host.makeRoom(for: coder), ["text"])
        XCTAssertTrue(speech.isLoadedNow)
        XCTAssertFalse(text.isLoadedNow)
    }

    func testModelBiggerThanTheBudgetPushesOutEverything() {
        let host = ModelHost(budgetBytes: 2_000_000_000)
        let speech = FakeModel("speech", gb: 0.5)
        let text = FakeModel("text", gb: 0.7)
        speech.load(in: host)
        text.load(in: host)
        XCTAssertEqual(Set(host.makeRoom(for: FakeModel("huge", gb: 3))), ["speech", "text"])
        XCTAssertFalse(speech.isLoadedNow)
        XCTAssertFalse(text.isLoadedNow)
    }

    func testOneAtATimeSwapsTheModels() {
        let host = ModelHost(budgetBytes: 2_000_000_000)
        host.oneAtATime = true
        let speech = FakeModel("speech", gb: 0.5)
        let text = FakeModel("text", gb: 0.7)
        speech.load(in: host)
        XCTAssertEqual(host.makeRoom(for: text), ["speech"])
        text.load(in: host)
        XCTAssertFalse(speech.isLoadedNow)
        XCTAssertEqual(host.makeRoom(for: speech), ["text"])
    }

    func testUnloadedModelsAreNotCounted() {
        let host = ModelHost(budgetBytes: 2_000_000_000)
        let speech = FakeModel("speech", gb: 0.5)
        speech.load(in: host)
        speech.unloadSoon()
        XCTAssertEqual(host.makeRoom(for: FakeModel("coder", gb: 1.8)), [])
    }

    func testBudgetIsAQuarterOfMemoryWithAFloor() {
        XCTAssertEqual(ModelHost.defaultBudget(physicalMemory: 8_000_000_000), 2_000_000_000)
        XCTAssertEqual(ModelHost.defaultBudget(physicalMemory: 4_000_000_000), 1_500_000_000)
    }
}
