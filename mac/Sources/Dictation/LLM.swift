import Foundation
import DictationText

/// The small language model (MiniCPM5 1B, trained for this app) that cleans
/// up dictation and does the in-app rewrites, run with llama.cpp.
///
/// Memory: the model file is memory-mapped and only loaded when it's needed.
/// It is unloaded after 30 idle seconds, so the speech model and this one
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

        /// The rewrites offered in the Dictation window, in menu order.
        static let rewrites: [Task] = [.summary, .keypoints, .formal, .short, .long, .rephrase, .friendly, .casual]

        var label: String {
            switch self {
            case .cleanup: return "Clean up"
            case .summary: return "Summary"
            case .keypoints: return "Key points"
            case .formal: return "More professional"
            case .short: return "Shorter"
            case .long: return "Longer"
            case .rephrase: return "Rephrase"
            case .friendly: return "Friendlier"
            case .casual: return "More casual"
            case .instruct: return "Ask for an edit"
            }
        }

        var symbol: String {
            switch self {
            case .summary: return "text.alignleft"
            case .keypoints: return "list.bullet"
            case .formal: return "briefcase"
            case .short: return "arrow.down.right.and.arrow.up.left"
            case .long: return "arrow.up.left.and.arrow.down.right"
            case .rephrase: return "arrow.triangle.2.circlepath"
            case .friendly: return "face.smiling"
            case .casual: return "bubble.left"
            default: return "wand.and.stars"
            }
        }

        /// Room for the answer, from the length of the text (about 4 characters a token).
        func budget(for text: String) -> Int {
            let c = text.count
            switch self {
            case .summary: return 160
            case .keypoints: return min(800, c / 3 + 100)
            case .short: return min(800, c / 4 + 64)
            case .long: return min(1500, c / 2 + 200)
            case .instruct: return min(1500, max(200, c / 2 + 150))
            default: return min(1500, c / 3 + 100)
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

    let queue = DispatchQueue(label: "dictation.llm", qos: .userInitiated)
    private var api: API?
    private var handle: OpaquePointer?
    private var idleUnload: DispatchWorkItem?
    /// True from the hotkey press to the end of the dictation. Touched only on `queue`.
    private var held = false
    /// Thirty seconds, like the speech model: it warms up when you press the
    /// hotkey (with smart cleanup on) or pick a rewrite.
    private let idleSeconds: Double = 30
    /// Whether the model is in memory now. Safe to read from any thread.
    var isLoaded: Bool { loaded.value }
    private let loaded = LockedFlag()

    /// The file lives with ModelStore.text, which downloads it.
    var modelURL: URL { ModelStore.text.modelURL }

    var hasModel: Bool { ModelStore.text.hasModel }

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
        ModelHost.shared.makeRoom(for: self)
        let gpu: Int32 = ProcessInfo.processInfo.environment["DICTATION_LLM_CPU"] == nil ? 1 : 0
        guard let h = modelURL.path.withCString({ a.open($0, 2048, gpu, 4) }) else { throw LLMError.openFailed }
        handle = h
        loaded.value = true
        return (a, h)
    }

    private func scheduleUnload() {
        idleUnload?.cancel()
        if held { return } // a dictation is going on
        let work = DispatchWorkItem { [weak self] in self?.unload() }
        idleUnload = work
        queue.asyncAfter(deadline: .now() + idleSeconds, execute: work)
    }

    /// Frees the model's memory. Call on `queue`.
    func unload() {
        if let a = api, let h = handle { a.close(h) }
        handle = nil
        loaded.value = false
        MemoryRelief.now()
    }

    /// Starts loading in the background, e.g. when the user starts talking.
    func warmUp(hold: Bool = false) {
        guard hasModel else { return }
        queue.async { [weak self] in
            _ = try? self?.ensureLoaded()
            if hold { self?.held = true }
            self?.scheduleUnload()
        }
    }

    /// Starts the idle countdown once a dictation is over. Safe from any thread.
    func releaseSoon() {
        queue.async { [weak self] in
            guard let self = self else { return }
            self.held = false
            if self.isLoaded { self.scheduleUnload() }
        }
    }

    /// The chat format MiniCPM5 was trained with, thinking turned off.
    static func prompt(system: String, user: String) -> String {
        "<s><|im_start|>system\n\(system)<|im_end|>\n<|im_start|>user\n\(user)<|im_end|>\n<|im_start|>assistant\n<think>\n\n</think>\n\n"
    }

    /// Runs one task. Blocking: call on `queue`.
    /// `extra` goes on a new line after the task's instruction (the summary's second try).
    func run(_ task: Task, text: String, request: String? = nil, extra: String? = nil, maxTokens: Int = 400) throws -> String {
        let (a, h) = try ensureLoaded()
        ModelHost.shared.used(self)
        defer { scheduleUnload() }
        let user = request.map { "Request: \($0)\n\nText:\n\(text)" } ?? text
        let p = Self.prompt(system: extra.map { "\(task.instruction)\n\($0)" } ?? task.instruction, user: user)
        guard let out = p.withCString({ a.generate(h, $0, Int32(maxTokens)) }) else { throw LLMError.generateFailed }
        defer { a.freeString(out) }
        return String(cString: out).trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// An in-app rewrite of the Dictation window's text. Blocking: call on `queue`.
    ///
    /// When the first try is the wrong length or shape for its task, or drops
    /// a number, it asks once more as an edit request that says what to fix,
    /// and keeps the second try only if that one passes the same check. The
    /// model is greedy, so asking the same way twice would give the same text.
    ///
    /// A summary that leaves out a name or runs long is asked for again with
    /// the summary instruction plus what to fix, and the try with fewer faults
    /// is kept (rewrite_eval.py --retry scores the same thing).
    func rewrite(_ task: Task, text: String, request: String? = nil) throws -> String {
        let first = try run(task, text: text, request: request, maxTokens: task.budget(for: text))
        if task == .summary, request == nil {
            guard let hint = RewriteCheck.summaryHint(source: text, output: first),
                  let second = try? run(task, text: text, extra: hint, maxTokens: task.budget(for: text))
            else { return first }
            return RewriteCheck.summaryFaults(source: text, output: second)
                < RewriteCheck.summaryFaults(source: text, output: first) ? second : first
        }
        guard task != .instruct,
              RewriteCheck.problem(task: task.rawValue, source: text, output: first) != nil,
              let ask = RewriteCheck.retryRequest(task: task.rawValue, source: text, output: first),
              let second = try? run(.instruct, text: text, request: ask, maxTokens: task.budget(for: text)),
              RewriteCheck.problem(task: task.rawValue, source: text, output: second) == nil
        else { return first }
        return second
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

extension LLM: HostedModel {
    var hostName: String { "text" }
    var residentBytes: Int64 { ModelStore.text.fileSize }
    var isLoadedNow: Bool { isLoaded }
    func unloadSoon() { queue.async { [weak self] in self?.unload() } }
}
