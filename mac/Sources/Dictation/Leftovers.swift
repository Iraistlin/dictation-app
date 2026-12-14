import AppKit
import DictationText

/// Finds what older builds and model downloads left outside the app's own
/// folder: other copies of the app in Applications (any name), older copies of
/// the app and release zips in Downloads, copies of
/// the speech or text model there (whole or half downloaded), and big
/// unfinished downloads in the app's temporary folder. Shows them with sizes
/// and moves them to the Trash only if you say so.
///
/// It runs once per build, from Applications, and any time from the menu bar
/// (Find Old Dictation Files). It can't see inside the Trash
/// (macOS keeps that private); files there still use space until the Trash is
/// emptied.
enum Leftovers {
    private static let checkedKey = "leftoversCheckedBuild"

    struct Item {
        let url: URL
        let bytes: Int64
    }

    /// What a scan found, and whether macOS let it read the Downloads folder.
    struct Scan {
        var items: [Item] = []
        var downloadsReadable = true
    }

    static func offerOncePerBuild() {
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? ""
        guard ProcessInfo.processInfo.environment["CI"] == nil,
              Mover.realBundleURL.path.contains("/Applications/"),
              UserDefaults.standard.string(forKey: checkedKey) != build else { return }
        DispatchQueue.global(qos: .utility).async {
            let scan = find()
            DispatchQueue.main.async {
                UserDefaults.standard.set(build, forKey: checkedKey)
                if !scan.items.isEmpty { offer(scan.items) }
            }
        }
    }

    /// From the menu bar: always says what it found, including nothing.
    static func checkNow() {
        DispatchQueue.global(qos: .userInitiated).async {
            let scan = find()
            DispatchQueue.main.async {
                if !scan.items.isEmpty {
                    offer(scan.items)
                } else if !scan.downloadsReadable {
                    askForDownloadsAccess()
                } else {
                    let alert = NSAlert()
                    alert.messageText = "No old Nook files found"
                    alert.informativeText = "Nook looked in Downloads (and folders there named Nook, Dictation or "
                        + "nook-mac) for older copies of the app, download zips and model files, and in its "
                        + "temporary folder for unfinished downloads. Files already in the Trash don't count; "
                        + "empty the Trash to free that space."
                    NSApp.activate(ignoringOtherApps: true)
                    alert.runModal()
                }
            }
        }
    }

    static func find() -> Scan {
        let fm = FileManager.default
        var scan = Scan()
        var urls: [URL] = []
        let me = Mover.realBundleURL.resolvingSymlinksInPath().path
        func look(in folder: URL, depth: Int) throws {
            for name in try fm.contentsOfDirectory(atPath: folder.path) {
                let url = folder.appendingPathComponent(name)
                if url.pathExtension == "app" {
                    if isOurName(name),
                       url.resolvingSymlinksInPath().path != me,
                       Bundle(url: url)?.bundleIdentifier == Bundle.main.bundleIdentifier {
                        urls.append(url)
                    }
                } else if StrayFiles.kind(of: name) != nil {
                    urls.append(url)
                } else if depth == 0, isFolder(url),
                          isOurName(name) {
                    // An unzipped release can land in its own folder (dictation-mac-31, say).
                    try? look(in: url, depth: 1)
                }
            }
        }
        if let downloads = fm.urls(for: .downloadsDirectory, in: .userDomainMask).first {
            do { try look(in: downloads, depth: 0) } catch { scan.downloadsReadable = false }
        }
        // Other copies of the app in Applications under another name ("Dictation 2.app").
        urls += Mover.otherCopiesInApplications(besides: Mover.realBundleURL)
        // Unfinished model downloads that macOS didn't clear (only when no download is running).
        let tmp = URL(fileURLWithPath: NSTemporaryDirectory())
        if !ModelStore.shared.isDownloading, !ModelStore.text.isDownloading,
           let names = try? fm.contentsOfDirectory(atPath: tmp.path) {
            urls += names.filter { $0.hasPrefix("CFNetworkDownload_") }.map { tmp.appendingPathComponent($0) }
        }
        scan.items = urls
            .map { Item(url: $0, bytes: size(of: $0)) }
            .filter { $0.url.pathExtension != "tmp" || $0.bytes > 50_000_000 }
            .sorted { $0.bytes > $1.bytes }
        return scan
    }

    private static func isFolder(_ url: URL) -> Bool {
        var dir: ObjCBool = false
        return FileManager.default.fileExists(atPath: url.path, isDirectory: &dir) && dir.boolValue
    }

    /// Builds before the rename were called Dictation.
    private static func isOurName(_ name: String) -> Bool {
        let lower = name.lowercased()
        return lower.hasPrefix("nook") || lower.hasPrefix("dictation")
    }

    private static func askForDownloadsAccess() {
        let alert = NSAlert()
        alert.messageText = "Nook can't see your Downloads folder"
        alert.informativeText = "macOS is keeping it private. To let Nook look for old copies there, open "
            + "Privacy & Security > Files and Folders, turn on Downloads Folder under Nook, "
            + "then choose Find Old Nook Files again."
        alert.addButton(withTitle: "Open Settings")
        alert.addButton(withTitle: "Not Now")
        NSApp.activate(ignoringOtherApps: true)
        guard alert.runModal() == .alertFirstButtonReturn,
              let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_FilesAndFolders")
        else { return }
        NSWorkspace.shared.open(url)
    }

    private static func offer(_ items: [Item]) {
        let total = items.reduce(Int64(0)) { $0 + $1.bytes }
        var lines = items.prefix(8).map { "\($0.url.lastPathComponent)  (\(format($0.bytes)))" }
        if items.count > 8 { lines.append("and \(items.count - 8) more") }

        let alert = NSAlert()
        alert.messageText = "Put \(format(total)) of old Nook files in the Trash?"
        alert.informativeText = "Older copies of the app, download zips and spare model copies that Nook "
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
