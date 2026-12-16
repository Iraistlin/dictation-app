import DictationText
import Foundation

/// Nook's side of the model helper (see ModelHelper): starts it when a model is
/// needed, sends it requests, and tells it to quit once it reports that both
/// models are let go and nothing is left to do. Nook itself never loads a model.
final class ModelClient {
    static let shared = ModelClient()

    enum ClientError: LocalizedError {
        case stopped
        case failed(String)

        var errorDescription: String? {
            switch self {
            case .stopped: return "The speech helper stopped. Try again."
            case .failed(let why): return why
            }
        }
    }

    typealias Reply = Result<([String: Any], Data), Error>

    /// Whether each model is loaded in the helper now, as it last said. Safe from any thread.
    let speechLoaded = LockedFlag()
    let textLoaded = LockedFlag()

    private let lock = NSLock()
    /// Keeps two requests' bytes from mixing on the pipe.
    private let writeLock = NSLock()
    private var process: Process?
    private var toHelper: FileHandle?
    /// Counts helpers started, so a reply from an old one is never taken for the new one's.
    private var generation = 0
    private var lastID = 0
    private var pending: [Int: (Reply) -> Void] = [:]

    private init() {
        // A write to a helper that just quit must fail, not stop Nook.
        signal(SIGPIPE, SIG_IGN)
    }

    var isRunning: Bool {
        lock.lock()
        defer { lock.unlock() }
        return process != nil
    }

    /// Sends a request and waits for the answer. Don't call on the main thread for model work.
    func call(_ op: String, _ args: [String: Any] = [:], payload: Data = Data()) throws -> [String: Any] {
        let done = DispatchSemaphore(value: 0)
        var reply: Reply = .failure(ClientError.stopped)
        send(op, args, payload: payload, start: true) { r in
            reply = r
            done.signal()
        }
        done.wait()
        return try reply.get().0
    }

    /// Like `call`, but only if the helper is running; returns nil otherwise.
    @discardableResult
    func callIfRunning(_ op: String, _ args: [String: Any] = [:]) -> [String: Any]? {
        guard isRunning else { return nil }
        return try? call(op, args)
    }

    /// Sends a request without waiting. With `start` false, it is dropped when no
    /// helper is running (letting go of a model that isn't loaded needs no helper).
    func send(_ op: String, _ args: [String: Any] = [:], payload: Data = Data(), start: Bool = true,
              done: ((Reply) -> Void)? = nil) {
        lock.lock()
        if process == nil {
            if !start {
                lock.unlock()
                done?(.success(([:], Data())))
                return
            }
            do {
                try launchLocked()
            } catch {
                lock.unlock()
                done?(.failure(ClientError.failed("The speech helper couldn't start (\(error.localizedDescription)).")))
                return
            }
        }
        lastID += 1
        let id = lastID
        var header = args
        header["id"] = id
        header["op"] = op
        header["oneAtATime"] = ModelHost.shared.oneAtATime
        pending[id] = done ?? { _ in }
        let fd = toHelper?.fileDescriptor
        lock.unlock()
        // Written outside `lock`, so replies keep flowing while a long recording goes out.
        // The helper can't be told to quit meanwhile: it hasn't seen this request yet.
        var sent = false
        if let fd, let frame = try? HelperFrame.encode(header, payload: payload) {
            writeLock.lock()
            sent = PipeIO.writeAll(fd, frame)
            writeLock.unlock()
        }
        if !sent {
            lock.lock()
            let failed = pending.removeValue(forKey: id)
            lock.unlock()
            failed?(.failure(ClientError.stopped))
        }
    }

    /// Waits until the helper has been told to quit and has quit. For the build's check.
    func waitUntilStopped(timeout: TimeInterval) -> Bool {
        let deadline = Date().addingTimeInterval(timeout)
        while Date() < deadline {
            if !isRunning, lastProcess.map({ !$0.isRunning }) ?? true { return true }
            Thread.sleep(forTimeInterval: 0.1)
        }
        return false
    }

    private var lastProcess: Process? {
        lock.lock()
        defer { lock.unlock() }
        return lastLaunched
    }
    private var lastLaunched: Process?

    private func launchLocked() throws {
        guard let exe = Bundle.main.executableURL else { throw ClientError.stopped }
        let p = Process()
        p.executableURL = exe
        p.arguments = ["--model-helper"]
        let input = Pipe()
        let output = Pipe()
        p.standardInput = input
        p.standardOutput = output
        p.standardError = FileHandle.standardError
        try p.run()
        // Our copies of the helper's ends, so its exit reads as the end of its replies.
        try? output.fileHandleForWriting.close()
        try? input.fileHandleForReading.close()
        generation += 1
        let gen = generation
        process = p
        lastLaunched = p
        toHelper = input.fileHandleForWriting
        speechLoaded.value = false
        textLoaded.value = false
        let reader = output.fileHandleForReading
        let thread = Thread { [weak self] in self?.readLoop(reader, generation: gen) }
        thread.name = "Nook model helper replies"
        thread.start()
    }

    private func readLoop(_ reader: FileHandle, generation gen: Int) {
        let fd = reader.fileDescriptor
        while let frame = PipeIO.readFrame(fd) {
            let (h, payload) = frame
            if (h["event"] as? String) == "state" {
                handleState(h, generation: gen)
            } else if let id = h["id"] as? Int {
                lock.lock()
                let done = pending.removeValue(forKey: id)
                lock.unlock()
                if h["ok"] as? Bool == true {
                    done?(.success((h, payload)))
                } else {
                    done?(.failure(ClientError.failed(h["error"] as? String ?? "The speech helper couldn't finish.")))
                }
            }
        }
        // The helper quit: after we told it to, or on its own (a crash). Anything still waiting fails.
        lock.lock()
        var orphans: [(Reply) -> Void] = []
        if gen == generation {
            process = nil
            toHelper = nil
            speechLoaded.value = false
            textLoaded.value = false
            orphans = Array(pending.values)
            pending.removeAll()
        }
        lock.unlock()
        orphans.forEach { $0(.failure(ClientError.stopped)) }
        try? reader.close()
    }

    private func handleState(_ h: [String: Any], generation gen: Int) {
        let speech = h["speech"] as? Bool ?? false
        let text = h["text"] as? Bool ?? false
        let busy = h["busy"] as? Int ?? 1
        let seen = h["seen"] as? Int ?? -1
        lock.lock()
        defer { lock.unlock() }
        guard gen == generation, process != nil else { return }
        speechLoaded.value = speech
        textLoaded.value = text
        // Quit only when the helper has seen every request we sent, finished them all,
        // and holds no model. Closing its input is the signal; it exits at once.
        if !speech && !text && busy == 0 && seen == lastID && pending.isEmpty {
            try? toHelper?.close()
            toHelper = nil
            process = nil
            NSLog("Dictation: models let go; the model helper quit")
        }
    }
}

/// The speech model, as Nook sees it: every call goes to the model helper.
final class SpeechClient {
    static let shared = SpeechClient()
    /// Where the app runs its speech work, one call at a time.
    let queue = DispatchQueue(label: "dictation.speech.client", qos: .userInitiated)
    private let client = ModelClient.shared

    var isLoaded: Bool { client.speechLoaded.value }

    /// Loads the model ahead of a dictation. With `hold`, it stays until `releaseSoon()`.
    func preload(hold: Bool = false) {
        client.send("preload", ["hold": hold]) { reply in
            if case .failure(let error) = reply { NSLog("Dictation: preload failed: \(error.localizedDescription)") }
        }
    }

    /// Starts the 30-second countdown to letting go of the model.
    func releaseSoon() { client.send("speechRelease", start: false) }

    func unload() { client.send("unload", ["which": "speech"], start: false) }

    /// Transcribes 16 kHz mono samples. Blocking: call on `queue`.
    func transcribe(_ pcm: [Float], clean: Bool, hotwords: [String], language: String = "en") throws -> Engine.Result {
        let h = try client.call("transcribe", ["clean": clean, "hotwords": hotwords, "language": language],
                                payload: HelperFrame.payload(pcm))
        return Engine.Result(text: h["text"] as? String ?? "",
                             audioSeconds: h["audioSeconds"] as? Double ?? Double(pcm.count) / 16_000,
                             elapsedMs: h["elapsedMs"] as? Int ?? 0,
                             loadMs: h["loadMs"] as? Int ?? 0)
    }
}

/// The text model (smart cleanup and rewrites), as Nook sees it: every call goes to the model helper.
final class TextClient {
    static let shared = TextClient()
    /// Where the app runs its rewrites, one at a time.
    let queue = DispatchQueue(label: "dictation.text.client", qos: .userInitiated)
    private let client = ModelClient.shared

    var hasModel: Bool { ModelStore.text.hasModel }
    var isLoaded: Bool { client.textLoaded.value }

    func warmUp(hold: Bool = false) {
        guard hasModel else { return }
        client.send("warmText", ["hold": hold])
    }

    func releaseSoon() { client.send("textRelease", start: false) }

    /// Lets go of the model and waits, so its file can be replaced.
    func unload() { client.callIfRunning("unload", ["which": "text"]) }

    /// Runs one task. Blocking.
    func run(_ task: LLM.Task, text: String, request: String? = nil, maxTokens: Int = 400) throws -> String {
        var args: [String: Any] = ["task": task.rawValue, "text": text, "maxTokens": maxTokens]
        if let request { args["request"] = request }
        return try client.call("run", args)["text"] as? String ?? ""
    }

    /// An in-app rewrite, with the helper's length and number checks. Blocking.
    func rewrite(_ task: LLM.Task, text: String, request: String? = nil) throws -> String {
        var args: [String: Any] = ["task": task.rawValue, "text": text]
        if let request { args["request"] = request }
        return try client.call("rewrite", args)["text"] as? String ?? ""
    }

    /// Cleanup with the safety check (run in the helper). Never throws.
    func cleanup(_ rulesText: String) -> (text: String, note: String) {
        guard hasModel, !rulesText.isEmpty else { return (rulesText, "") }
        do {
            let h = try client.call("cleanup", ["text": rulesText])
            return (h["text"] as? String ?? rulesText, h["note"] as? String ?? "")
        } catch {
            return (rulesText, "smart cleanup off: \(error.localizedDescription)")
        }
    }
}
