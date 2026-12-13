import AppKit

/// Offers to move the app into the Applications folder when it is opened from
/// somewhere else (usually Downloads), replacing an older copy there, then
/// reopens it from Applications. Keeping one copy in one place also means
/// macOS remembers the microphone and Accessibility permissions across builds.
enum Mover {
    private static let dontAskKey = "dontOfferMoveToApplications"

    /// True when the app is moving and about to reopen from Applications.
    @discardableResult
    static func offerIfNeeded() -> Bool {
        let here = Bundle.main.bundleURL
        guard here.pathExtension == "app", !isInApplications(here),
              ProcessInfo.processInfo.environment["CI"] == nil,
              !UserDefaults.standard.bool(forKey: dontAskKey) else { return false }

        let alert = NSAlert()
        alert.messageText = "Move Dictation to your Applications folder?"
        alert.informativeText = "It's running from \(folderName(here)). In Applications it stays in one place, "
            + "replaces any older copy there, and keeps your microphone and Accessibility settings between updates."
        alert.addButton(withTitle: "Move to Applications")
        alert.addButton(withTitle: "Not Now")
        alert.showsSuppressionButton = true
        alert.suppressionButton?.title = "Don't ask again"
        NSApp.activate(ignoringOtherApps: true)
        let answer = alert.runModal()
        if alert.suppressionButton?.state == .on { UserDefaults.standard.set(true, forKey: dontAskKey) }
        guard answer == .alertFirstButtonReturn else { return false }

        do {
            try move(from: here)
            return true
        } catch {
            let failed = NSAlert()
            failed.messageText = "Couldn't move Dictation"
            failed.informativeText = "\(error.localizedDescription)\n\nYou can drag Dictation into Applications in Finder instead."
            failed.runModal()
            return false
        }
    }

    private static func isInApplications(_ url: URL) -> Bool {
        let path = url.resolvingSymlinksInPath().path
        let home = FileManager.default.homeDirectoryForCurrentUser.path
        return path.hasPrefix("/Applications/") || path.hasPrefix(home + "/Applications/")
    }

    private static func folderName(_ url: URL) -> String {
        let original = originalURL(of: url) ?? url
        let folder = original.deletingLastPathComponent()
        return folder.lastPathComponent.isEmpty ? folder.path : "the \(folder.lastPathComponent) folder"
    }

    private static func move(from here: URL) throws {
        let fm = FileManager.default
        let target = URL(fileURLWithPath: "/Applications").appendingPathComponent(here.lastPathComponent)
        let staging = URL(fileURLWithPath: "/Applications").appendingPathComponent(".\(here.lastPathComponent).moving")
        try? fm.removeItem(at: staging)
        try fm.copyItem(at: here, to: staging)
        if fm.fileExists(atPath: target.path) {
            try fm.trashItem(at: target, resultingItemURL: nil)
        }
        try fm.moveItem(at: staging, to: target)

        // The copy that was opened (in Downloads, say) goes to the Trash.
        if let original = originalURL(of: here) ?? (fm.isWritableFile(atPath: here.path) ? here : nil) {
            try? fm.trashItem(at: original, resultingItemURL: nil)
        }
        offerDownloadsCleanup()

        let config = NSWorkspace.OpenConfiguration()
        config.createsNewApplicationInstance = true
        NSWorkspace.shared.openApplication(at: target, configuration: config) { _, _ in
            DispatchQueue.main.async { NSApp.terminate(nil) }
        }
    }

    /// Older builds pile up in Downloads (each app about 58 MB, each zip about
    /// 22 MB). After a move, offers to put them in the Trash, where they can
    /// still be got back. Only this app (same bundle id) and this app's release
    /// zips are matched.
    private static func offerDownloadsCleanup() {
        let fm = FileManager.default
        guard let downloads = fm.urls(for: .downloadsDirectory, in: .userDomainMask).first,
              let names = try? fm.contentsOfDirectory(atPath: downloads.path) else { return }
        let zip = try? NSRegularExpression(pattern: "^(Dictation-mac|screens-mac)-[0-9]+( \\([0-9]+\\))?\\.zip$")
        let leftovers = names.compactMap { name -> URL? in
            let url = downloads.appendingPathComponent(name)
            if url.pathExtension == "app", name.hasPrefix("Dictation") {
                return Bundle(url: url)?.bundleIdentifier == Bundle.main.bundleIdentifier ? url : nil
            }
            let range = NSRange(name.startIndex..., in: name)
            return zip?.firstMatch(in: name, range: range) != nil ? url : nil
        }
        guard !leftovers.isEmpty else { return }
        let bytes = leftovers.reduce(Int64(0)) { $0 + size(of: $1) }
        let apps = leftovers.filter { $0.pathExtension == "app" }.count
        let zips = leftovers.count - apps
        var parts: [String] = []
        if apps > 0 { parts.append(apps == 1 ? "1 older copy of the app" : "\(apps) older copies of the app") }
        if zips > 0 { parts.append(zips == 1 ? "1 download zip" : "\(zips) download zips") }
        let what = parts.joined(separator: " and ")

        let alert = NSAlert()
        alert.messageText = "Put old Dictation downloads in the Trash?"
        alert.informativeText = "Your Downloads folder has \(what), about "
            + "\(ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file)). They're not needed now. "
            + "In the Trash you can still get them back until you empty it."
        alert.addButton(withTitle: "Move to Trash")
        alert.addButton(withTitle: "Keep Them")
        guard alert.runModal() == .alertFirstButtonReturn else { return }
        for url in leftovers { try? fm.trashItem(at: url, resultingItemURL: nil) }
    }

    private static func size(of url: URL) -> Int64 {
        let keys: [URLResourceKey] = [.totalFileAllocatedSizeKey, .isRegularFileKey]
        guard let items = FileManager.default.enumerator(at: url, includingPropertiesForKeys: keys) else {
            return Int64((try? url.resourceValues(forKeys: [.totalFileAllocatedSizeKey]))?.totalFileAllocatedSize ?? 0)
        }
        var total = Int64((try? url.resourceValues(forKeys: [.totalFileAllocatedSizeKey]))?.totalFileAllocatedSize ?? 0)
        for case let item as URL in items {
            total += Int64((try? item.resourceValues(forKeys: Set(keys)))?.totalFileAllocatedSize ?? 0)
        }
        return total
    }

    /// macOS runs an app opened straight from a download from a hidden read-only
    /// copy ("translocation"). This finds where the real one is.
    private static func originalURL(of url: URL) -> URL? {
        typealias IsTranslocated = @convention(c) (CFURL, UnsafeMutablePointer<Bool>, UnsafeMutablePointer<Unmanaged<CFError>?>?) -> Bool
        typealias Original = @convention(c) (CFURL, UnsafeMutablePointer<Unmanaged<CFError>?>?) -> Unmanaged<CFURL>?
        guard let lib = dlopen("/System/Library/Frameworks/Security.framework/Security", RTLD_LAZY) else { return nil }
        defer { dlclose(lib) }
        guard let isSym = dlsym(lib, "SecTranslocateIsTranslocatedURL"),
              let origSym = dlsym(lib, "SecTranslocateCreateOriginalPathForURL") else { return nil }
        let isTranslocated = unsafeBitCast(isSym, to: IsTranslocated.self)
        let original = unsafeBitCast(origSym, to: Original.self)
        var translocated = false
        guard isTranslocated(url as CFURL, &translocated, nil), translocated,
              let result = original(url as CFURL, nil) else { return nil }
        return result.takeRetainedValue() as URL
    }
}
