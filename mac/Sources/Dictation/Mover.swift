import AppKit

/// Offers to move the app into the Applications folder when it is opened from
/// somewhere else (usually Downloads), replacing an older copy there, then
/// reopens it from Applications. Keeping one copy in one place also means
/// macOS remembers the microphone and Accessibility permissions across builds.
enum Mover {
    private static let dontAskKey = "dontOfferMoveToApplications"

    /// True when the app is moving and about to reopen from Applications.
    /// Where this copy of the app really is on disk, even when macOS runs it
    /// from a hidden translocated copy.
    static var realBundleURL: URL {
        originalURL(of: Bundle.main.bundleURL) ?? Bundle.main.bundleURL
    }

    @discardableResult
    static func offerIfNeeded() -> Bool {
        let here = Bundle.main.bundleURL
        let real = realBundleURL
        if isInApplications(real) {
            // Already in Applications but still quarantined, so macOS ran it from a
            // hidden copy. Clear that so the next launch runs from Applications.
            if real != here { clearQuarantine(real) }
            return false
        }
        guard here.pathExtension == "app",
              ProcessInfo.processInfo.environment["CI"] == nil,
              !UserDefaults.standard.bool(forKey: dontAskKey) else { return false }

        let alert = NSAlert()
        alert.messageText = "Move Nook to your Applications folder?"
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
            failed.messageText = "Couldn't move Nook"
            failed.informativeText = "\(error.localizedDescription)\n\nYou can drag Nook into Applications in Finder instead."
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
        // Always Nook.app, even when the download was unzipped as "Nook 2.app".
        // Builds before the rename were Dictation.app; that copy goes to the Trash below.
        let target = URL(fileURLWithPath: "/Applications").appendingPathComponent("Nook.app")
        let staging = URL(fileURLWithPath: "/Applications").appendingPathComponent(".Nook.app.moving")
        try? fm.removeItem(at: staging)
        try fm.copyItem(at: here, to: staging)
        if fm.fileExists(atPath: target.path) {
            try fm.trashItem(at: target, resultingItemURL: nil)
        }
        try fm.moveItem(at: staging, to: target)
        // Older copies under other names ("Dictation 2.app", "Dictation-2.app") go too.
        for other in otherCopiesInApplications(besides: target) {
            try? fm.trashItem(at: other, resultingItemURL: nil)
        }
        // The copy keeps the download's quarantine mark, and with it macOS would
        // run it from a hidden copy again and ask to move it on every launch.
        clearQuarantine(target)

        // The copy that was opened (in Downloads, say) goes to the Trash.
        if let original = originalURL(of: here) ?? (fm.isWritableFile(atPath: here.path) ? here : nil) {
            try? fm.trashItem(at: original, resultingItemURL: nil)
        }

        let config = NSWorkspace.OpenConfiguration()
        config.createsNewApplicationInstance = true
        NSWorkspace.shared.openApplication(at: target, configuration: config) { _, _ in
            DispatchQueue.main.async { NSApp.terminate(nil) }
        }
    }

    /// Copies of this app (same bundle id, any name) in /Applications and
    /// ~/Applications, other than the one given.
    static func otherCopiesInApplications(besides keep: URL) -> [URL] {
        let fm = FileManager.default
        let folders = [URL(fileURLWithPath: "/Applications"), fm.homeDirectoryForCurrentUser.appendingPathComponent("Applications")]
        let keepPath = keep.resolvingSymlinksInPath().path
        return folders.flatMap { folder -> [URL] in
            let names = (try? fm.contentsOfDirectory(atPath: folder.path)) ?? []
            return names.filter { $0.hasSuffix(".app") && !$0.hasPrefix(".") }.map { folder.appendingPathComponent($0) }
        }.filter {
            $0.resolvingSymlinksInPath().path != keepPath
                && Bundle(url: $0)?.bundleIdentifier == Bundle.main.bundleIdentifier
        }
    }

    /// Removes the download quarantine mark from an app we put in Applications
    /// (the same thing a drag in Finder does), so macOS opens it in place.
    private static func clearQuarantine(_ app: URL) {
        let xattr = Process()
        xattr.executableURL = URL(fileURLWithPath: "/usr/bin/xattr")
        xattr.arguments = ["-dr", "com.apple.quarantine", app.path]
        try? xattr.run()
        xattr.waitUntilExit()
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
