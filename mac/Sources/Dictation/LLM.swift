import Foundation
import DictationText

/// The small language model (MiniCPM5 1B, trained for this app) that cleans
/// up dictation and does the in-app rewrites, run with llama.cpp.
///
/// Memory: the model file is memory-mapped and only loaded when it's needed.
/// It is unloaded after a few idle minutes, so the speech model and this one
/// are both in memory only while you're dictating.
///
/// Like the speech engine, llama.cpp is a set of dylibs (in Frameworks/llm,
/// built by mac/scripts/build-llm.sh) loaded with dlopen at run time.
final class LLM {
    enum LLMError: LocalizedError {
        case libraryMissing(String)
        case modelMissing
        case openFailed
        case generateFailed

        var errorDescription: String? {
            switch self {
            case .libraryMissing(let why): return "The text model engine couldn't load (\(why))."
            case .modelMissing: return "The text model isn't downloaded yet."
            case .openFailed: return "The text model couldn't be opened."
            case .generateFailed: return "The text model couldn't finish."
            }
        }
    }

    /// What the model was trained to do. Each instruction must match
    /// tools/cleanup-train/tasks.json word for word (the build checks this).
    enum Task: String, CaseIterable {
        case cleanup, summary, keypoints, formal, short, long, rephrase, friendly, casual, instruct

        var instruction: String {
            switch self {
            case .cleanup: return "Clean up this dictation. Remove filler words, repeated words, false starts and words the speaker corrected. Fix punctuation and capitals, write money, times, dates and percentages in digits, and put spoken lists on separate lines. Keep every other word and every line break exactly as they are."
            case .summary: return "Summarize this dictation in one or two sentences. Keep the names, numbers and dates that matter. Do not add anything."
            case .keypoints: return "Turn this dictation into key points: a short list with one point per line, each line starting with \"- \". Keep every name, number and date. Do not add anything."
            case .formal: return "Rewrite this dictation in a formal, professional tone. Keep every fact, name, number and date. Do not add anything."
            case .short: return "Rewrite this dictation to be much shorter. Keep every fact, name, number and date. Do not add anything."
            case .long: return "Rewrite this dictation as a fuller, well organized version with complete sentences. Keep every fact, name, number and date, and do not add new facts."
            case .rephrase: return "Rewrite this dictation so it reads clearly and naturally. Keep the meaning and every fact, name, number and date. Do not add anything."
            case .friendly: return "Rewrite this dictation in a warmer, friendlier tone. Keep every fact, name, number and date. Do not add anything."
            case .casual: return "Rewrite this dictation in a relaxed, casual tone, like a message to a friend. Keep every fact, name, number and date. Do not add anything."
            case .instruct: return "Edit the text the way the request asks. Keep every fact, name, number and date unless the request says otherwise, and do not add new facts. Output only the edited text."
            }
        }
    }

    private typealias Open = @convention(c) (UnsafePointer<CChar>?, Int32, Int32, Int32) -> OpaquePointer?
    private typealias Generate = @convention(c) (OpaquePointer?, UnsafePointer<CChar>?, Int32) -> UnsafeMutablePointer<CChar>?
    private typealias FreeString = @convention(c) (UnsafeMutablePointer<CChar>?) -> Void
    private typealias Close = @convention(c) (OpaquePointer?) -> Void

    private struct API {
        let open: Open
        let generate: Generate
        let freeString: FreeString
        let close: Close
    }

    static let shared = LLM()
    static let modelName = "dictation-text-q5_k_m.gguf"

    let queue = DispatchQueue(label: "dictation.llm", qos: .userInitiated)
    private var api: API?
    private var handle: OpaquePointer?
    private var idleUnload: DispatchWorkItem?
    /// Shorter than the speech model's 15 minutes: rewrites are occasional.
    private let idleSeconds: Double = 5 * 60
    private(set) var isLoaded = false

    var modelURL: URL {
        if let p = ProcessInfo.processInfo.environment["DICTATION_LLM_PATH"] { return URL(fileURLWithPath: p) }
        return ModelStore.supportDir.appendingPathComponent(Self.modelName)
    }

    var hasModel: Bool {
        let size = (try? FileManager.default.attributesOfItem(atPath: modelURL.path)[.size] as? NSNumber)?.int64Value ?? 0
        return size > 100_000_000
    }

    private func library() throws -> API {
        if let api = api { return api }
        let frameworks = ProcessInfo.processInfo.environment["DICTATION_LLM_DIR"].map { URL(fileURLWithPath: $0) }
            ?? (Bundle.main.privateFrameworksURL ?? Bundle.main.bundleURL.appendingPathComponent("Contents/Frameworks"))
                .appendingPathComponent("llm")
        let path = frameworks.appendingPathComponent("libdictllm.dylib").path
        guard let h = dlopen(path, RTLD_NOW | RTLD_LOCAL) else {
            throw LLMError.libraryMissing(String(cString: dlerror()))
        }
        func sym<T>(_ name: String, _: T.Type) throws -> T {
            guard let p = dlsym(h, name) else { throw LLMError.libraryMissing("no \(name)") }
            return unsafeBitCast(p, to: T.self)
        }
        let a = API(open: try sym("dictllm_open", Open.self),
                    generate: try sym("dictllm_generate", Generate.self),
                    freeString: try sym("dictllm_free_string", FreeString.self),
                    close: try sym("dictllm_close", Close.self))
        api = a
        return a
    }

    /// Loads the model if it isn't loaded. Call on `queue`.
    private func ensureLoaded() throws -> (API, OpaquePointer) {
        let a = try library()
        if let h = handle { return (a, h) }
        guard hasModel else { throw LLMError.modelMissing }
        let gpu: Int32 = ProcessInfo.processInfo.environment["DICTATION_LLM_CPU"] == nil ? 1 : 0
        guard let h = modelURL.path.withCString({ a.open($0, 2048, gpu, 4) }) else { throw LLMError.openFailed }
        handle = h
        isLoaded = true
        return (a, h)
    }

    private func scheduleUnload() {
        idleUnload?.cancel()
        let work = DispatchWorkItem { [weak self] in self?.unload() }
        idleUnload = work
        queue.asyncAfter(deadline: .now() + idleSeconds, execute: work)
    }

    /// Frees the model's memory. Call on `queue`.
    func unload() {
        if let a = api, let h = handle { a.close(h) }
        handle = nil
        isLoaded = false
    }

    /// Starts loading in the background, e.g. when the user starts talking.
    func warmUp() {
        guard hasModel else { return }
        queue.async { [weak self] in
            _ = try? self?.ensureLoaded()
            self?.scheduleUnload()
        }
    }

    /// The chat format MiniCPM5 was trained with, thinking turned off.
    static func prompt(system: String, user: String) -> String {
        "<s><|im_start|>system\n\(system)<|im_end|>\n<|im_start|>user\n\(user)<|im_end|>\n<|im_start|>assistant\n<think>\n\n</think>\n\n"
    }

    /// Runs one task. Blocking: call on `queue`.
    func run(_ task: Task, text: String, request: String? = nil, maxTokens: Int = 400) throws -> String {
        let (a, h) = try ensureLoaded()
        defer { scheduleUnload() }
        let user = request.map { "Request: \($0)\n\nText:\n\(text)" } ?? text
        let p = Self.prompt(system: task.instruction, user: user)
        guard let out = p.withCString({ a.generate(h, $0, Int32(maxTokens)) }) else { throw LLMError.generateFailed }
        defer { a.freeString(out) }
        return String(cString: out).trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Cleanup with the safety check: if the model changed or added a word,
    /// the rules' text comes back unchanged. Never throws.
    func cleanup(_ rulesText: String) -> (text: String, note: String) {
        guard hasModel, !rulesText.isEmpty else { return (rulesText, "") }
        let started = Date()
        do {
            // Cleanup answers are about as long as the input; leave some room.
            let budget = min(1024, rulesText.count / 2 + 64)
            let reply = try queue.sync { try run(.cleanup, text: rulesText, maxTokens: budget) }
            let ms = Int(Date().timeIntervalSince(started) * 1000)
            let chosen = CleanupGuard.choose(source: rulesText, reply: reply)
            if let why = chosen.rejection { return (rulesText, "smart cleanup skipped (\(why.rawValue)), \(ms) ms") }
            return (chosen.text, "smart cleanup \(ms) ms")
        } catch {
            return (rulesText, "smart cleanup off: \(error.localizedDescription)")
        }
    }
}
