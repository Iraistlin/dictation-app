import Foundation

/// Calls back when a folder's list of files changes. Uses the kernel's file
/// events, so it costs nothing while nothing changes.
final class FolderWatch {
    private var source: DispatchSourceFileSystemObject?
    private var fd: Int32 = -1
    private var pending: DispatchWorkItem?
    let url: URL

    init?(_ url: URL, delay: Double = 0.3, onChange: @escaping () -> Void) {
        self.url = url
        fd = open(url.path, O_EVTONLY)
        guard fd >= 0 else { return nil }
        let s = DispatchSource.makeFileSystemObjectSource(fileDescriptor: fd, eventMask: [.write, .rename, .delete],
                                                          queue: .main)
        s.setEventHandler { [weak self] in
            self?.pending?.cancel()
            let w = DispatchWorkItem(block: onChange)
            self?.pending = w
            DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: w)
        }
        let descriptor = fd
        s.setCancelHandler { close(descriptor) }
        s.resume()
        source = s
    }

    deinit {
        pending?.cancel()
        source?.cancel()
    }

    /// Files in the folder (no hidden ones), with when each was added.
    func files() -> [(url: URL, added: Date)] {
        let keys: [URLResourceKey] = [.addedToDirectoryDateKey, .creationDateKey]
        let list = (try? FileManager.default.contentsOfDirectory(at: url, includingPropertiesForKeys: keys,
                                                                  options: [.skipsHiddenFiles])) ?? []
        return list.map { u in
            let v = try? u.resourceValues(forKeys: Set(keys))
            return (u, v?.addedToDirectoryDate ?? v?.creationDate ?? .distantPast)
        }
    }
}

enum XAttr {
    /// The value of an extended attribute, as text, if the file has it.
    static func string(_ name: String, of url: URL) -> String? {
        let size = getxattr(url.path, name, nil, 0, 0, 0)
        guard size > 0 else { return nil }
        var data = Data(count: size)
        let read = data.withUnsafeMutableBytes { getxattr(url.path, name, $0.baseAddress, size, 0, 0) }
        guard read > 0 else { return nil }
        return String(decoding: data.prefix(read), as: UTF8.self)
    }

    static func has(_ name: String, _ url: URL) -> Bool { getxattr(url.path, name, nil, 0, 0, 0) >= 0 }
}

/// New screenshots go into the Tray. macOS marks each screenshot it saves, so
/// this works in any language and with any file name.
final class ScreenshotShelf {
    static let shared = ScreenshotShelf()
    private var watch: FolderWatch?
    private var seen = Set<String>()
    private var startedAt = Date()

    /// Where macOS saves screenshots: the folder picked in the Screenshot app, or the Desktop.
    static var folder: URL {
        let home = FileManager.default.homeDirectoryForCurrentUser
        if let path = UserDefaults(suiteName: "com.apple.screencapture")?.string(forKey: "location") {
            let expanded = (path as NSString).expandingTildeInPath
            var dir: ObjCBool = false
            if FileManager.default.fileExists(atPath: expanded, isDirectory: &dir), dir.boolValue {
                return URL(fileURLWithPath: expanded, isDirectory: true)
            }
        }
        return home.appendingPathComponent("Desktop", isDirectory: true)
    }

    func start() {
        guard watch == nil else { return }
        startedAt = Date()
        watch = FolderWatch(Self.folder, delay: 0.6) { [weak self] in self?.look() }
    }

    func stop() { watch = nil; seen.removeAll() }

    private func look() {
        guard let w = watch else { return }
        let recent = Date().addingTimeInterval(-30)
        for f in w.files() where f.added > max(recent, startedAt) && !seen.contains(f.url.path) {
            guard XAttr.has("com.apple.metadata:kMDItemIsScreenCapture", f.url) else { continue }
            seen.insert(f.url.path)
            FileTray.shared.add([f.url])
            NotchActions.flash?(.notice(icon: "camera.viewfinder", text: "In Tray"), 2.5)
        }
        if seen.count > 200 { seen.removeAll() }
    }
}
