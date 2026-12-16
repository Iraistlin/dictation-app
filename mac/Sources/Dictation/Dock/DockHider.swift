import AppKit

/// Hides the macOS Dock while Nook's dock is on, and always puts it back.
///
/// macOS has no way to remove its Dock: it also runs Mission Control, Spaces and the
/// app switcher, so it has to keep running. Every dock app hides it the same way:
/// auto-hide with a reveal delay so long it never shows. Before changing anything we
/// save the Dock's own settings to a file, and three things put them back:
///
/// 1. Turning the dock (or "Hide the macOS Dock") off.
/// 2. Quitting Nook normally.
/// 3. A tiny watcher process (this same app, started with `--dock-watchdog`) that waits
///    for Nook to exit for any reason, a crash or Force Quit included, and restores the
///    saved settings. It sleeps in the kernel until then, so it costs no CPU.
///
/// The saved file stays until the Dock is restored, so even if both die at once the
/// next launch of Nook finds it and puts the Dock back first.
///
/// Written from scratch; Docky (GPL) was read only to learn which settings matter.
enum DockHider {
    private static let domain = "com.apple.dock" as CFString

    /// The Dock settings we change, and what each is set to while hidden.
    private static let hidden: [(key: String, value: Any)] = [
        ("autohide", true),
        ("autohide-delay", 1000.0),
        ("autohide-time-modifier", 0.0),
        ("no-bouncing", true),
        ("launchanim", false),
    ]

    /// ~/Library/Application Support/Nook/dock-snapshot.plist: the Dock's own settings
    /// from before we hid it. It exists only while the Dock is hidden by us.
    static var snapshotURL: URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return base.appendingPathComponent("Nook", isDirectory: true)
            .appendingPathComponent("dock-snapshot.plist")
    }

    /// True while the macOS Dock is hidden by Nook.
    static var isHidden: Bool { FileManager.default.fileExists(atPath: snapshotURL.path) }

    // MARK: Hide and restore

    /// Saves the Dock's settings, hides it and restarts it. Does nothing if it's already
    /// hidden by us, so a crash never saves our own hidden values as "yours".
    static func hide() {
        guard !isHidden else { return }
        var saved: [String: Any] = [:]
        var missing: [String] = []
        for (key, _) in hidden {
            if let v = CFPreferencesCopyAppValue(key as CFString, domain) { saved[key] = v } else { missing.append(key) }
        }
        // Our own 1000-second delay with no saved file means an older copy of Nook hid it
        // and the file was lost. Don't keep our values as the originals: fall back to
        // macOS's defaults (the Dock shown).
        if (saved["autohide-delay"] as? Double) == 1000 {
            saved = [:]
            missing = hidden.map(\.key)
        }
        let plist: [String: Any] = ["saved": saved, "missing": missing, "at": Date()]
        do {
            try FileManager.default.createDirectory(at: snapshotURL.deletingLastPathComponent(),
                                                    withIntermediateDirectories: true)
            let data = try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0)
            try data.write(to: snapshotURL, options: .atomic)
        } catch {
            Log.dock.error("Couldn't save the Dock's settings, so it stays as it is: \(error.localizedDescription, privacy: .public)")
            return
        }
        for (key, value) in hidden { CFPreferencesSetAppValue(key as CFString, value as AnyObject, domain) }
        CFPreferencesAppSynchronize(domain)
        restartDock()
    }

    /// Puts back the Dock settings saved by `hide()` and restarts the Dock.
    /// Safe to call any number of times, from Nook or from the watcher.
    static func restore() {
        guard let data = try? Data(contentsOf: snapshotURL),
              let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any]
        else { return }
        let saved = plist["saved"] as? [String: Any] ?? [:]
        let missing = plist["missing"] as? [String] ?? []
        for (key, _) in hidden {
            if let v = saved[key] {
                CFPreferencesSetAppValue(key as CFString, v as AnyObject, domain)
            } else if missing.contains(key) {
                CFPreferencesSetAppValue(key as CFString, nil, domain)
            }
        }
        CFPreferencesAppSynchronize(domain)
        try? FileManager.default.removeItem(at: snapshotURL)
        restartDock()
    }

    /// The Dock reads these settings when it starts; launchd starts it again at once.
    private static func restartDock() {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/killall")
        p.arguments = ["Dock"]
        try? p.run()
        p.waitUntilExit()
    }

    // MARK: The watcher

    private static var watcher: Process?

    /// Starts the watcher for this copy of Nook, once.
    static func startWatcher() {
        guard watcher?.isRunning != true, let exe = Bundle.main.executableURL else { return }
        let p = Process()
        p.executableURL = exe
        p.arguments = ["--dock-watchdog", String(getpid())]
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        do { try p.run(); watcher = p } catch { Log.dock.error("Watcher didn't start: \(error.localizedDescription, privacy: .public)") }
    }

    static func stopWatcher() {
        watcher?.terminate()
        watcher = nil
    }

    /// The watcher's whole life: wait in the kernel for `pid` to exit, then put the Dock
    /// back if it's still hidden. Runs before AppKit starts, so it stays a few MB.
    static func runWatchdog(pid: pid_t) -> Int32 {
        signal(SIGHUP, SIG_IGN) // outlive a closed Terminal when Nook was started from one
        let kq = kqueue()
        guard kq >= 0 else { restore(); return 1 }
        var change = kevent(ident: UInt(pid), filter: Int16(EVFILT_PROC), flags: UInt16(EV_ADD | EV_ONESHOT),
                            fflags: UInt32(NOTE_EXIT), data: 0, udata: nil)
        var event = kevent()
        // If Nook is already gone, kevent fails with ESRCH: restore at once.
        if kevent(kq, &change, 1, nil, 0, nil) == 0 {
            while kevent(kq, nil, 0, &event, 1, nil) < 0 && errno == EINTR {}
        }
        close(kq)
        // Nook restores the Dock itself on a normal quit; this only acts if it didn't.
        restore()
        return 0
    }
}
