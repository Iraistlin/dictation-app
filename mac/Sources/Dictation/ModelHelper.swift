import DictationText
import Foundation

/// The model helper: a second copy of Nook's own program, started as
/// `Dictation --model-helper`, that loads the speech and text models while you
/// dictate.
///
/// Why: freeing a model's memory inside a process never gives all of it back.
/// Allocators and Metal keep about 50 MB after the first dictation, and that
/// stayed in Nook for good. In a helper, the models live in their own process,
/// and once both are let go (30 idle seconds after a dictation) Nook tells the
/// helper to quit, so macOS takes back every byte.
///
/// The helper reads requests on standard input and answers on standard output
/// (see HelperFrame and ModelClient). It quits when its input closes, which also
/// happens if Nook quits or crashes, so it can never be left running alone.
enum ModelHelper {
    /// Guards `busy`, `seen` and every write, so each state report is current when it goes out.
    private static let lock = NSLock()
    private static var busy = 0
    private static var seen = 0
    private static var out: Int32 = 1

    static func serve() -> Int32 {
        signal(SIGPIPE, SIG_IGN)
        // Answers get a private copy of standard output; anything the engines print goes to standard error.
        out = dup(1)
        dup2(2, 1)
        Engine.onUnload = { report() }
        LLM.onUnload = { report() }
        while let frame = PipeIO.readFrame(0) {
            let (h, payload) = frame
            guard let id = h["id"] as? Int, let op = h["op"] as? String else { continue }
            if let one = h["oneAtATime"] as? Bool { ModelHost.shared.oneAtATime = one }
            lock.lock()
            busy += 1
            seen = max(seen, id)
            lock.unlock()
            handle(op, id: id, h, payload)
        }
        return 0
    }

    // swiftlint:disable:next cyclomatic_complexity
    private static func handle(_ op: String, id: Int, _ h: [String: Any], _ payload: Data) {
        let engine = Engine.shared
        let llm = LLM.shared
        let hold = h["hold"] as? Bool ?? false
        switch op {
        case "preload":
            engine.queue.async { finish(id, Result { try engine.preloadNow(hold: hold); return [:] }) }
        case "warmText":
            llm.queue.async { finish(id, Result { try llm.warmUpNow(hold: hold); return [:] }) }
        case "speechRelease":
            engine.releaseSoon()
            finish(id, .success([:]))
        case "textRelease":
            llm.releaseSoon()
            finish(id, .success([:]))
        case "transcribe":
            let pcm = HelperFrame.samples(payload)
            let clean = h["clean"] as? Bool ?? true
            let hotwords = h["hotwords"] as? [String] ?? []
            let language = h["language"] as? String ?? "en"
            engine.queue.async {
                finish(id, Result {
                    let r = try engine.transcribe(pcm, clean: clean, hotwords: hotwords, language: language)
                    return ["text": r.text, "audioSeconds": r.audioSeconds, "elapsedMs": r.elapsedMs, "loadMs": r.loadMs]
                })
            }
        case "run", "rewrite":
            let task = LLM.Task(rawValue: h["task"] as? String ?? "") ?? .cleanup
            let text = h["text"] as? String ?? ""
            let request = h["request"] as? String
            let maxTokens = h["maxTokens"] as? Int ?? 400
            llm.queue.async {
                finish(id, Result {
                    let reply = try (op == "run"
                        ? llm.run(task, text: text, request: request, maxTokens: maxTokens)
                        : llm.rewrite(task, text: text, request: request))
                    return ["text": reply]
                })
            }
        case "cleanup":
            let text = h["text"] as? String ?? ""
            // cleanup() waits on the text model's queue itself, so it runs off that queue.
            DispatchQueue.global(qos: .userInitiated).async {
                let c = llm.cleanup(text)
                finish(id, .success(["text": c.text, "note": c.note]))
            }
        case "unload":
            let which = h["which"] as? String ?? "both"
            engine.queue.async {
                if which != "text" { engine.unloadNow() }
                llm.queue.async {
                    if which != "speech" { llm.unload() }
                    finish(id, .success([:]))
                }
            }
        case "stats":
            finish(id, .success(["footprintMB": SelfCheck.footprintMB(), "peakMB": SelfCheck.peakFootprintMB()]))
        default:
            finish(id, .success(["unknown": op]))
        }
    }

    private static func finish(_ id: Int, _ result: Result<[String: Any], Error>) {
        var h: [String: Any]
        switch result {
        case .success(let fields):
            h = fields
            h["ok"] = true
        case .failure(let error):
            h = ["ok": false, "error": error.localizedDescription]
        }
        h["id"] = id
        lock.lock()
        busy -= 1
        write(h)
        writeStateLocked()
        lock.unlock()
    }

    /// Tells Nook which models are loaded and whether any request is still being worked on.
    static func report() {
        lock.lock()
        writeStateLocked()
        lock.unlock()
    }

    private static func writeStateLocked() {
        write(["event": "state", "speech": Engine.shared.isLoaded, "text": LLM.shared.isLoaded,
               "busy": busy, "seen": seen])
    }

    private static func write(_ h: [String: Any]) {
        guard let frame = try? HelperFrame.encode(h) else { return }
        _ = PipeIO.writeAll(out, frame)
    }
}

/// Whole-frame reads and writes on a pipe.
enum PipeIO {
    static func readExactly(_ fd: Int32, _ count: Int) -> Data? {
        if count == 0 { return Data() }
        var data = Data(count: count)
        var got = 0
        while got < count {
            let n = data.withUnsafeMutableBytes { buf in read(fd, buf.baseAddress! + got, count - got) }
            if n > 0 {
                got += n
            } else if n < 0 && errno == EINTR {
                continue
            } else {
                return nil
            }
        }
        return data
    }

    static func readFrame(_ fd: Int32) -> ([String: Any], Data)? {
        guard let prefix = readExactly(fd, HelperFrame.prefixSize),
              let lengths = HelperFrame.lengths(prefix),
              let json = readExactly(fd, lengths.header),
              let payload = readExactly(fd, lengths.payload),
              let header = try? HelperFrame.header(json) else { return nil }
        return (header, payload)
    }

    static func writeAll(_ fd: Int32, _ data: Data) -> Bool {
        var sent = 0
        while sent < data.count {
            let n = data.withUnsafeBytes { buf in Darwin.write(fd, buf.baseAddress! + sent, data.count - sent) }
            if n > 0 {
                sent += n
            } else if n < 0 && errno == EINTR {
                continue
            } else {
                return false
            }
        }
        return true
    }
}
