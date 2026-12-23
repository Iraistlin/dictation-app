import CryptoKit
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
        sha256: "190d17c4cc5eb57cea55d4b8dae41ec1c033c6f7e8a7bd1efcd526d0cc4e9037",
        beforeReplace: { Engine.shared.unload() },
        whenReady: { Engine.shared.preload() })

    /// Each training round gets its own file name, so a new round downloads
    /// fresh and the old file is removed once the new one is in place.
    static let text = ModelStore(
        fileName: "dictation-text-r8r10dpofs2-q4_k_m.gguf",
        url: "https://github.com/Iraistlin/dictation-app/releases/download/text-model-r8r10dpofs2/dictation-text-q4_k_m.gguf",
        pathEnv: "DICTATION_LLM_PATH",
        oldFilesPrefix: "dictation-text-",
        sha256: "50709835c874b88cb4e9372a5e156fc2eda27494e316af073bebad182bf6e4da",
        beforeReplace: { LLM.shared.queue.sync { LLM.shared.unload() } },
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
    /// The file's SHA-256, checked after each download so a damaged or swapped
    /// file is never loaded. Nil skips the check.
    let sha256: String?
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
                 sha256: String? = nil,
                 beforeReplace: @escaping () -> Void, whenReady: @escaping () -> Void) {
        self.fileName = fileName
        self.urlString = url
        self.pathEnv = pathEnv
        self.oldFilesPrefix = oldFilesPrefix
        self.sha256 = sha256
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

    /// Unloading waits for the model's queue, which can be busy for seconds,
    /// so it and the file removal run off the main thread.
    func delete() {
        let url = modelURL
        let unload = beforeReplace
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            unload()
            do {
                try FileManager.default.removeItem(at: url)
            } catch {
                Log.models.error("Couldn't delete \(url.lastPathComponent, privacy: .public): \(error.localizedDescription, privacy: .public)")
            }
            DispatchQueue.main.async { self?.state = .missing }
        }
    }

    /// Hex SHA-256 of a file, read in 4 MB pieces so a large model never sits in memory.
    static func sha256Hex(of url: URL) throws -> String {
        let handle = try FileHandle(forReadingFrom: url)
        defer { try? handle.close() }
        var hasher = SHA256()
        while true {
            let chunk = try autoreleasepool { try handle.read(upToCount: 4 << 20) } ?? Data()
            if chunk.isEmpty { break }
            hasher.update(data: chunk)
        }
        return hasher.finalize().map { String(format: "%02x", $0) }.joined()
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
        } catch {
            state = .failed("Couldn't save the model: \(error.localizedDescription)")
            return
        }
        guard let expected = sha256 else { install(part); return }
        // Hashing a large file takes a few seconds, so it runs off the main thread.
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let actual = try? Self.sha256Hex(of: part)
            DispatchQueue.main.async {
                guard let self = self else { return }
                guard actual == expected else {
                    try? fm.removeItem(at: part)
                    Log.models.error("\(self.fileName, privacy: .public) failed its checksum: \(actual ?? "unreadable", privacy: .public)")
                    self.state = .failed("The download didn't match the expected file, so it was removed. Try again.")
                    return
                }
                self.install(part)
            }
        }
    }

    /// Puts a downloaded (and checked) file in place of the old one.
    private func install(_ part: URL) {
        let fm = FileManager.default
        do {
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
