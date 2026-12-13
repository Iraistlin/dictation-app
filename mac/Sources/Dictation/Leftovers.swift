import AppKit
import DictationText

/// Finds what older builds and model downloads left outside the app's own
/// folder: older copies of the app and release zips in Downloads, copies of
/// the speech or text model there (whole or half downloaded), and big
/// unfinished downloads in the app's temporary folder. Shows them with sizes
/// and moves them to the Trash only if you say so.
///
/// It runs once per build, from Applications. It can't see inside the Trash
/// (macOS keeps that private); files there still use space until the Trash is
/// emptied.
enum Leftovers {
    private static let checkedKey = "leftoversCheckedBuild"

    struct Item {
        let url: URL
        let bytes: Int64
    }

    static func offerOncePerBuild() {
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? ""
        guard ProcessInfo.processInfo.environment["CI"] == nil,
              Bundle.main.bundleURL.path.contains("/Applications/"),
              UserDefaults.standard.string(forKey: checkedKey) != build else { return }
        DispatchQueue.global(qos: .utility).async {
            let found = find()
            DispatchQueue.main.async {
                UserDefaults.standard.set(build, forKey: checkedKey)
                if !found.isEmpty { offer(found) }
            }
        }
    }

    static func find() -> [Item] {
        let fm = FileManager.default
        var urls: [URL] = []
        if let downloads = fm.urls(for: .downloadsDirectory, in: .userDomainMask).first,
           let names = try? fm.contentsOfDirectory(atPath: downloads.path) {
            for name in names {
                let url = downloads.appendingPathComponent(name)
                if url.pathExtension == "app" {
                    if name.hasPrefix("Dictation"), Bundle(url: url)?.bundleIdentifier == Bundle.main.bundleIdentifier {
                        urls.append(url)
                    }
                } else if StrayFiles.kind(of: name) != nil {
                    urls.append(url)
                }
            }
        }
        // Unfinished model downloads that macOS didn't clear (only when no download is running).
        let tmp = URL(fileURLWithPath: NSTemporaryDirectory())
        if !ModelStore.shared.isDownloading, !ModelStore.text.isDownloading,
           let names = try? fm.contentsOfDirectory(atPath: tmp.path) {
            urls += names.filter { $0.hasPrefix("CFNetworkDownload_") }.map { tmp.appendingPathComponent($0) }
        }
        return urls
            .map { Item(url: $0, bytes: size(of: $0)) }
            .filter { $0.url.pathExtension != "tmp" || $0.bytes > 50_000_000 }
            .sorted { $0.bytes > $1.bytes }
    }

    private static func offer(_ items: [Item]) {
        let total = items.reduce(Int64(0)) { $0 + $1.bytes }
        var lines = items.prefix(8).map { "\($0.url.lastPathComponent)  (\(format($0.bytes)))" }
        if items.count > 8 { lines.append("and \(items.count - 8) more") }

        let alert = NSAlert()
        alert.messageText = "Put \(format(total)) of old Dictation files in the Trash?"
        alert.informativeText = "Older copies of the app, download zips and spare model copies that Dictation "
            + "doesn't use:\n\n" + lines.joined(separator: "\n")
            + "\n\nThe app keeps its own models in Application Support, so these aren't needed. "
            + "You can get them back from the Trash until you empty it."
        alert.addButton(withTitle: "Move to Trash")
        alert.addButton(withTitle: "Keep Them")
        NSApp.activate(ignoringOtherApps: true)
        guard alert.runModal() == .alertFirstButtonReturn else { return }
        for item in items { try? FileManager.default.trashItem(at: item.url, resultingItemURL: nil) }
    }

    private static func format(_ bytes: Int64) -> String {
        ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file)
    }

    private static func size(of url: URL) -> Int64 {
        let key = URLResourceKey.totalFileAllocatedSizeKey
        func one(_ u: URL) -> Int64 { Int64((try? u.resourceValues(forKeys: [key]))?.totalFileAllocatedSize ?? 0) }
        var total = one(url)
        if let items = FileManager.default.enumerator(at: url, includingPropertiesForKeys: [key]) {
            for case let item as URL in items { total += one(item) }
        }
        return total
    }
}
