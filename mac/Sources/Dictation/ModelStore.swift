import Foundation

/// A model file the app downloads once: where it lives, and the download.
/// `shared` is the speech model (Cohere Transcribe 2 Nano, the same file as the
/// phone app). `text` is the trained MiniCPM5 1B for smart cleanup and rewrites.
final class ModelStore: NSObject, ObservableObject, URLSessionDownloadDelegate {
    static let shared = ModelStore(
        fileName: "cohere-transcribe-2-nano-q8_0.gguf",
        url: "https://huggingface.co/cstr/cohere-transcribe-2.0-nano-GGUF/resolve/main/cohere-transcribe-2-nano-q8_0.gguf",
        pathEnv: "DICTATION_MODEL_PATH",
        oldFilesPrefix: "cohere-transcribe-",
        beforeReplace: { SpeechClient.shared.unload() },
        whenReady: { SpeechClient.shared.preload() })

    /// Each training round gets its own file name, so a new round downloads
    /// fresh and the old file is removed once the new one is in place.
    static let text = ModelStore(
        fileName: "dictation-text-r8-q4_k_m.gguf",
        url: "https://github.com/Iraistlin/dictation-app/releases/download/text-model-r8/dictation-text-q4_k_m.gguf",
        pathEnv: "DICTATION_LLM_PATH",
        oldFilesPrefix: "dictation-text-",
        beforeReplace: { TextClient.shared.queue.sync { TextClient.shared.unload() } },
        whenReady: {})

    enum State: Equatable {
        case missing
        case downloading(done: Int64, total: Int64)
        case ready
        case failed(String)
    }

    @Published private(set) var state: State = .missing

    let fileName: String
    private let urlString: String
    private let pathEnv: String
    private let oldFilesPrefix: String?
    private let beforeReplace: () -> Void
    private let whenReady: () -> Void

    /// ~/Library/Application Support/Dictation
    static var supportDir: URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let dir = base.appendingPathComponent("Dictation", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    var modelURL: URL {
        // The environment path is for the build's self-checks; the app uses Application Support.
        if let p = ProcessInfo.processInfo.environment[pathEnv] { return URL(fileURLWithPath: p) }
        return Self.supportDir.appendingPathComponent(fileName)
    }

    var fileSize: Int64 {
        (try? FileManager.default.attributesOfItem(atPath: modelURL.path)[.size] as? NSNumber)?.int64Value ?? 0
    }

    var hasModel: Bool { fileSize > 100_000_000 }

    var isDownloading: Bool { task != nil }

    var modelSizeText: String { ByteCountFormatter.string(fromByteCount: fileSize, countStyle: .file) }

    var progress: Double? {
        if case .downloading(let done, let total) = state, total > 0 { return Double(done) / Double(total) }
        return nil
    }

    private var session: URLSession?
    private var task: URLSessionDownloadTask?

    private init(fileName: String, url: String, pathEnv: String, oldFilesPrefix: String? = nil,
                 beforeReplace: @escaping () -> Void, whenReady: @escaping () -> Void) {
        self.fileName = fileName
        self.urlString = url
        self.pathEnv = pathEnv
        self.oldFilesPrefix = oldFilesPrefix
        self.beforeReplace = beforeReplace
        self.whenReady = whenReady
        super.init()
        state = hasModel ? .ready : .missing
    }

    func download() {
        if case .downloading = state { return }
        state = .downloading(done: 0, total: 0)
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 60
        config.timeoutIntervalForResource = 60 * 60
        let s = URLSession(configuration: config, delegate: self, delegateQueue: .main)
        session = s
        var req = URLRequest(url: URL(string: urlString)!)
        req.setValue("dictation-app", forHTTPHeaderField: "User-Agent")
        let t = s.downloadTask(with: req)
        task = t
        t.resume()
    }

    func cancel() {
        task?.cancel()
        task = nil
        state = hasModel ? .ready : .missing
    }

    func delete() {
        beforeReplace()
        try? FileManager.default.removeItem(at: modelURL)
        state = .missing
    }

    /// Earlier rounds' files, left behind when a newer round downloaded.
    private func removeOldFiles() {
        guard let prefix = oldFilesPrefix else { return }
        let fm = FileManager.default
        let names = (try? fm.contentsOfDirectory(atPath: Self.supportDir.path)) ?? []
        for n in names where n.hasPrefix(prefix) && n != fileName {
            try? fm.removeItem(at: Self.supportDir.appendingPathComponent(n))
        }
    }

    /// Run at launch: drops model files no build uses any more (an older
    /// training round, a download that never finished), so space doesn't pile
    /// up across builds. Leaves a file given by the self-check path alone.
    func removeLeftovers() {
        guard ProcessInfo.processInfo.environment[pathEnv] == nil, task == nil else { return }
        removeOldFiles()
        try? FileManager.default.removeItem(at: modelURL.appendingPathExtension("part"))
    }

    // MARK: URLSessionDownloadDelegate

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask,
                    didWriteData bytesWritten: Int64, totalBytesWritten: Int64,
                    totalBytesExpectedToWrite: Int64) {
        state = .downloading(done: totalBytesWritten, total: max(totalBytesExpectedToWrite, 0))
    }

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo location: URL) {
        let code = (downloadTask.response as? HTTPURLResponse)?.statusCode ?? 0
        guard code == 200 else {
            state = .failed("The download stopped (HTTP \(code)).")
            return
        }
        // The temporary file is deleted when this method returns, so move it now.
        let fm = FileManager.default
        let part = modelURL.appendingPathExtension("part")
        try? fm.removeItem(at: part)
        do {
            try fm.moveItem(at: location, to: part)
            beforeReplace()
            try? fm.removeItem(at: modelURL)
            try fm.moveItem(at: part, to: modelURL)
        } catch {
            state = .failed("Couldn't save the model: \(error.localizedDescription)")
            return
        }
        guard hasModel else {
            state = .failed("The downloaded file looks incomplete.")
            return
        }
        state = .ready
        removeOldFiles()
        whenReady()
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        guard let error = error else { return }
        if (error as NSError).code == NSURLErrorCancelled { return }
        state = .failed(error.localizedDescription)
    }
}
