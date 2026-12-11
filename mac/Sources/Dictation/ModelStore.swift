import Foundation

/// The speech model file: where it lives, and downloading it once.
/// Same file as the phone app: Cohere Transcribe 2 Nano, 8-bit GGUF.
final class ModelStore: NSObject, ObservableObject, URLSessionDownloadDelegate {
    static let shared = ModelStore()

    static let modelURLString =
        "https://huggingface.co/cstr/cohere-transcribe-2.0-nano-GGUF/resolve/main/cohere-transcribe-2-nano-q8_0.gguf"
    static let modelName = "cohere-transcribe-2-nano-q8_0.gguf"

    enum State: Equatable {
        case missing
        case downloading(done: Int64, total: Int64)
        case ready
        case failed(String)
    }

    @Published private(set) var state: State = .missing

    /// ~/Library/Application Support/Dictation
    static var supportDir: URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let dir = base.appendingPathComponent("Dictation", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    var modelURL: URL {
        // DICTATION_MODEL_PATH is for the build's self-check; the app uses Application Support.
        if let p = ProcessInfo.processInfo.environment["DICTATION_MODEL_PATH"] { return URL(fileURLWithPath: p) }
        return Self.supportDir.appendingPathComponent(Self.modelName)
    }

    var hasModel: Bool {
        let size = (try? FileManager.default.attributesOfItem(atPath: modelURL.path)[.size] as? NSNumber)?.int64Value ?? 0
        return size > 100_000_000
    }

    var modelSizeText: String {
        let size = (try? FileManager.default.attributesOfItem(atPath: modelURL.path)[.size] as? NSNumber)?.int64Value ?? 0
        return ByteCountFormatter.string(fromByteCount: size, countStyle: .file)
    }

    private var session: URLSession?
    private var task: URLSessionDownloadTask?

    override init() {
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
        var req = URLRequest(url: URL(string: Self.modelURLString)!)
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
        Engine.shared.unload()
        try? FileManager.default.removeItem(at: modelURL)
        state = .missing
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
            Engine.shared.unload()
            try? fm.removeItem(at: modelURL)
            try fm.moveItem(at: part, to: modelURL)
        } catch {
            state = .failed("Couldn't save the model: \(error.localizedDescription)")
            return
        }
        state = hasModel ? .ready : .failed("The downloaded file looks incomplete.")
        if state == .ready { Engine.shared.preload() }
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
        guard let error = error else { return }
        if (error as NSError).code == NSURLErrorCancelled { return }
        state = .failed(error.localizedDescription)
    }
}
