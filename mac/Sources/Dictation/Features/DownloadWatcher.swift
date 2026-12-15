import Foundation

/// Downloads and AirDrop in the closed notch. Watches the Downloads folder for
/// changes; only while a download is under way does it look at its size, once
/// a second.
final class DownloadWatcher {
    static let shared = DownloadWatcher()
    private var watch: FolderWatch?
    private var ticker: Timer?
    private var active = Set<String>()
    private var seen = Set<String>()
    private var startedAt = Date()

    private static let partial = ["download", "crdownload", "part", "partial"]

    func start() {
        guard watch == nil else { return }
        startedAt = Date()
        let folder = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Downloads", isDirectory: true)
        watch = FolderWatch(folder, delay: 0.3) { [weak self] in self?.look() }
    }

    func stop() {
        watch = nil
        ticker?.invalidate()
        ticker = nil
        active.removeAll()
        seen.removeAll()
    }

    private func look() {
        guard let w = watch else { return }
        let s = Features.settings
        let files = w.files()
        let inFlight = files.filter { Self.partial.contains($0.url.pathExtension.lowercased()) }
        let now = Set(inFlight.map(\.url.path))
        let finished = active.subtracting(now)
        active = now
        if s.liveDownloads {
            if !finished.isEmpty, now.isEmpty {
                NotchActions.flash?(.notice(icon: "checkmark.circle.fill", text: "Downloaded"), 2.5)
            }
            now.isEmpty ? stopTicking() : startTicking()
        }
        // AirDrop: a new file whose quarantine note names the AirDrop service.
        guard s.liveAirDrop else { return }
        for f in files where f.added > max(Date().addingTimeInterval(-30), startedAt) && !seen.contains(f.url.path) {
            seen.insert(f.url.path)
            if let q = XAttr.string("com.apple.quarantine", of: f.url), q.contains("sharingd") {
                NotchActions.flash?(.notice(icon: "dot.radiowaves.left.and.right", text: "AirDrop"), 3)
            }
        }
        if seen.count > 200 { seen.removeAll() }
    }

    private func startTicking() {
        guard ticker == nil else { return }
        tick()
        let t = Timer(timeInterval: 1, repeats: true) { [weak self] _ in self?.tick() }
        t.tolerance = 0.3
        RunLoop.main.add(t, forMode: .common)
        ticker = t
    }

    private func stopTicking() {
        ticker?.invalidate()
        ticker = nil
    }

    private func tick() {
        guard let path = active.sorted().first else { stopTicking(); return }
        let url = URL(fileURLWithPath: path)
        if let (done, total) = Self.safariProgress(url), total > 0 {
            let f = min(1, Double(done) / Double(total))
            NotchActions.flash?(.level(icon: "arrow.down.circle.fill", value: f, text: "\(Int(f * 100))%"), 1.6)
        } else {
            let bytes = Self.size(url)
            NotchActions.flash?(.level(icon: "arrow.down.circle.fill", value: -1, text: Self.short(bytes)), 1.6)
        }
    }

    /// Safari keeps the sizes in the download's own Info.plist.
    private static func safariProgress(_ url: URL) -> (Int64, Int64)? {
        guard url.pathExtension == "download",
              let d = NSDictionary(contentsOf: url.appendingPathComponent("Info.plist")) else { return nil }
        let done = (d["DownloadEntryProgressBytesSoFar"] as? NSNumber)?.int64Value ?? 0
        let total = (d["DownloadEntryProgressTotalToLoad"] as? NSNumber)?.int64Value ?? 0
        return (done, total)
    }

    private static func size(_ url: URL) -> Int64 {
        let fm = FileManager.default
        var isDir: ObjCBool = false
        guard fm.fileExists(atPath: url.path, isDirectory: &isDir) else { return 0 }
        if !isDir.boolValue {
            return ((try? fm.attributesOfItem(atPath: url.path))?[.size] as? NSNumber)?.int64Value ?? 0
        }
        guard let files = fm.enumerator(at: url, includingPropertiesForKeys: [.fileSizeKey]) else { return 0 }
        var total: Int64 = 0
        for case let f as URL in files {
            total += Int64((try? f.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0)
        }
        return total
    }

    private static func short(_ bytes: Int64) -> String {
        ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file)
    }
}
