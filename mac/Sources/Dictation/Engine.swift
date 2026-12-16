import Foundation
import DictationText

/// Runs Cohere Transcribe 2 Nano through CrispASR, inside the app.
///
/// The engine is a set of dylibs in the app's Frameworks folder (built by
/// .github/workflows/mac.yml with Metal on). They are loaded with dlopen at
/// run time, so the Swift build doesn't depend on the C++ build. The model
/// loads when you start dictating (while you talk), stays loaded between
/// dictations and is unloaded after 30 idle seconds, to give the memory
/// back on an 8 GB Mac. It isn't loaded at launch.
final class Engine {
    enum EngineError: LocalizedError {
        case libraryMissing(String)
        case symbolMissing(String)
        case modelMissing
        case openFailed
        case transcribeFailed

        var errorDescription: String? {
            switch self {
            case .libraryMissing(let why): return "The speech engine couldn't load (\(why))."
            case .symbolMissing(let name): return "The speech engine is missing \(name)."
            case .modelMissing: return "The speech model isn't downloaded yet."
            case .openFailed: return "The speech model couldn't be opened. Try downloading it again in Settings."
            case .transcribeFailed: return "The speech engine couldn't transcribe that."
            }
        }
    }

    struct Result {
        var text: String
        var audioSeconds: Double
        var elapsedMs: Int
        var loadMs: Int
    }

    private typealias SetGPU = @convention(c) (UnsafePointer<CChar>?) -> Void
    private typealias Open = @convention(c) (UnsafePointer<CChar>?, Int32) -> OpaquePointer?
    private typealias Close = @convention(c) (OpaquePointer?) -> Void
    private typealias SetString = @convention(c) (OpaquePointer?, UnsafePointer<CChar>?) -> Int32
    private typealias SetInt = @convention(c) (OpaquePointer?, Int32) -> Int32
    private typealias SetHotwords = @convention(c) (OpaquePointer?, UnsafePointer<CChar>?, Float) -> Int32
    private typealias TranscribeLang = @convention(c) (OpaquePointer?, UnsafePointer<Float>?, Int32, UnsafePointer<CChar>?) -> OpaquePointer?
    private typealias Count = @convention(c) (OpaquePointer?) -> Int32
    private typealias SegText = @convention(c) (OpaquePointer?, Int32) -> UnsafePointer<CChar>?
    private typealias FreeResult = @convention(c) (OpaquePointer?) -> Void

    private struct API {
        let setGPU: SetGPU
        let open: Open
        let close: Close
        let setMode: SetString
        let setWordTimestamps: SetInt
        let setHotwords: SetHotwords
        let transcribe: TranscribeLang
        let nSegments: Count
        let segmentText: SegText
        let freeResult: FreeResult
    }

    static let shared = Engine()

    /// All engine work runs here, one call at a time.
    let queue = DispatchQueue(label: "dictation.engine", qos: .userInitiated)
    private var api: API?
    private var session: OpaquePointer?
    private var loadedPath: String?
    private var idleUnload: DispatchWorkItem?
    /// True from the hotkey press to the end of the dictation. Touched only on `queue`.
    private var held = false
    /// Thirty seconds: loading again takes about a second and starts the moment
    /// you press the hotkey, while you talk, so holding it longer only costs memory.
    /// DICTATION_IDLE_SECONDS shortens it for the build's check of the model helper.
    private let idleSeconds = Double(ProcessInfo.processInfo.environment["DICTATION_IDLE_SECONDS"] ?? "") ?? 30
    /// Called after every unload, on `queue`. The model helper uses it to say the model is gone.
    static var onUnload: (() -> Void)?

    /// Whether the model is in memory now. Safe to read from any thread.
    var isLoaded: Bool { loaded.value }
    private let loaded = LockedFlag()

    private func library() throws -> API {
        if let api = api { return api }
        // DICTATION_ENGINE_DIR lets the build's self-check run the engine outside the app bundle.
        let frameworks = ProcessInfo.processInfo.environment["DICTATION_ENGINE_DIR"].map { URL(fileURLWithPath: $0) }
            ?? Bundle.main.privateFrameworksURL
            ?? Bundle.main.bundleURL.appendingPathComponent("Contents/Frameworks")
        let path = frameworks.appendingPathComponent("libcrispasr.dylib").path
        guard let handle = dlopen(path, RTLD_NOW | RTLD_LOCAL) else {
            let why = dlerror().map { String(cString: $0) } ?? "not found"
            throw EngineError.libraryMissing(why)
        }
        func sym<T>(_ name: String, _: T.Type) throws -> T {
            guard let p = dlsym(handle, name) else { throw EngineError.symbolMissing(name) }
            return unsafeBitCast(p, to: T.self)
        }
        let a = API(
            setGPU: try sym("crispasr_set_gpu_backend", SetGPU.self),
            open: try sym("crispasr_session_open", Open.self),
            close: try sym("crispasr_session_close", Close.self),
            setMode: try sym("crispasr_session_set_transcript_mode", SetString.self),
            setWordTimestamps: try sym("crispasr_session_set_word_timestamps", SetInt.self),
            setHotwords: try sym("crispasr_session_set_hotwords", SetHotwords.self),
            transcribe: try sym("crispasr_session_transcribe_lang", TranscribeLang.self),
            nSegments: try sym("crispasr_session_result_n_segments", Count.self),
            segmentText: try sym("crispasr_session_result_segment_text", SegText.self),
            freeResult: try sym("crispasr_session_result_free", FreeResult.self)
        )
        api = a
        return a
    }

    /// Loads the model if it isn't loaded. Call on `queue`. Returns how long the load took.
    @discardableResult
    func loadIfNeeded() throws -> Int {
        let path = ModelStore.shared.modelURL.path
        if session != nil && loadedPath == path { return 0 }
        guard ModelStore.shared.hasModel else { throw EngineError.modelMissing }
        let api = try library()
        unloadNow()
        ModelHost.shared.makeRoom(for: self)
        let start = Date()
        api.setGPU("metal")
        // Metal does the heavy work; a few CPU threads cover the rest.
        let threads = Int32(max(2, min(4, ProcessInfo.processInfo.activeProcessorCount / 2)))
        guard let s = path.withCString({ api.open($0, threads) }) else { throw EngineError.openFailed }
        _ = api.setWordTimestamps(s, 0) // not needed, and about 15% faster without
        session = s
        loadedPath = path
        loaded.value = true
        return Int(Date().timeIntervalSince(start) * 1000)
    }

    /// Transcribes 16 kHz mono samples. Call on `queue`.
    func transcribe(_ pcm: [Float], clean: Bool, hotwords: [String], language: String = "en") throws -> Result {
        cancelIdleUnload()
        defer { scheduleIdleUnload() }
        let loadMs = try loadIfNeeded()
        ModelHost.shared.used(self)
        guard let api = api, let s = session else { throw EngineError.openFailed }
        _ = api.setMode(s, clean ? "clean" : "verbatim")
        let hw = hotwords.map { $0.replacingOccurrences(of: ",", with: " ") }.joined(separator: ",")
        _ = api.setHotwords(s, hw, 1.5)

        let start = Date()
        let result: OpaquePointer? = pcm.withUnsafeBufferPointer { buf in
            language.withCString { lang in api.transcribe(s, buf.baseAddress, Int32(buf.count), lang) }
        }
        guard let r = result else { throw EngineError.transcribeFailed }
        defer { api.freeResult(r) }
        var parts: [String] = []
        for i in 0..<max(api.nSegments(r), 0) {
            guard let c = api.segmentText(r, i) else { continue }
            let t = String(cString: c).trimmingCharacters(in: .whitespacesAndNewlines)
            if !t.isEmpty { parts.append(t) }
        }
        return Result(
            text: parts.joined(separator: " "),
            audioSeconds: Double(pcm.count) / 16_000,
            elapsedMs: Int(Date().timeIntervalSince(start) * 1000),
            loadMs: loadMs
        )
    }

    /// Warms the model up ahead of a dictation, off the main thread. With `hold`,
    /// it stays loaded until `releaseSoon()` (the dictation is over).
    func preload(hold: Bool = false) {
        queue.async { [weak self] in
            do {
                try self?.preloadNow(hold: hold)
            } catch {
                NSLog("Dictation: preload failed: \(error.localizedDescription)")
            }
        }
    }

    /// `preload`, done now. Call on `queue`.
    func preloadNow(hold: Bool) throws {
        try loadIfNeeded()
        if hold { held = true }
        scheduleIdleUnload()
    }

    /// Starts the idle countdown (after a dictation ends). Safe from any thread.
    func releaseSoon() {
        queue.async { [weak self] in
            guard let self = self else { return }
            self.held = false
            if self.session != nil { self.scheduleIdleUnload() }
        }
    }

    /// Frees the model. Safe from any thread.
    func unload() {
        queue.async { [weak self] in self?.unloadNow() }
    }

    /// Frees the model now. Call on `queue`.
    func unloadNow() {
        if let s = session { api?.close(s) }
        session = nil
        loadedPath = nil
        loaded.value = false
        MemoryRelief.now()
        Self.onUnload?()
    }

    private func cancelIdleUnload() {
        idleUnload?.cancel()
        idleUnload = nil
    }

    private func scheduleIdleUnload() {
        cancelIdleUnload()
        if held { return } // a dictation is going on
        let item = DispatchWorkItem { [weak self] in self?.unloadNow() }
        idleUnload = item
        queue.asyncAfter(deadline: .now() + idleSeconds, execute: item)
    }
}

extension Engine: HostedModel {
    var hostName: String { "speech" }
    var residentBytes: Int64 { ModelStore.shared.fileSize }
    var isLoadedNow: Bool { isLoaded }
    func unloadSoon() { unload() }
}
