import AppKit

/// Two copies of Dictation running at once (an older build left open, or one
/// that macOS opened at login from Downloads) means two hotkeys and two menu
/// bar icons, and Finder won't trash the old one while it runs. On launch this
/// offers to quit the others, then carries on.
enum OtherCopies {
    static func offerToQuit(then next: @escaping () -> Void) {
        guard ProcessInfo.processInfo.environment["CI"] == nil, let id = Bundle.main.bundleIdentifier else {
            next()
            return
        }
        // A copy that just moved itself into Applications quits a moment after
        // opening this one, so give it time before counting it.
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            let me = ProcessInfo.processInfo.processIdentifier
            let others = NSRunningApplication.runningApplications(withBundleIdentifier: id)
                .filter { $0.processIdentifier != me && !$0.isTerminated }
            guard !others.isEmpty else { return next() }

            let places = Set(others.compactMap { $0.bundleURL.map(placeName) }).sorted()
            let alert = NSAlert()
            alert.messageText = others.count == 1
                ? "Another copy of Dictation is open" : "\(others.count) other copies of Dictation are open"
            alert.informativeText = "Running from " + places.joined(separator: " and ") + ". "
                + "With more than one open, the hotkey and menu bar icon get doubled up, "
                + "and the old copy can't go in the Trash."
            alert.addButton(withTitle: others.count == 1 ? "Quit the Other Copy" : "Quit the Other Copies")
            alert.addButton(withTitle: "Leave Them")
            NSApp.activate(ignoringOtherApps: true)
            guard alert.runModal() == .alertFirstButtonReturn else { return next() }

            others.forEach { $0.terminate() }
            // An old build stuck on a mic or a model may ignore a polite quit.
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                others.filter { !$0.isTerminated }.forEach { $0.forceTerminate() }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: next)
            }
        }
    }

    private static func placeName(_ url: URL) -> String {
        let path = url.path
        if path.contains("/AppTranslocation/") { return "a download (Downloads, most likely)" }
        let folder = url.deletingLastPathComponent().lastPathComponent
        return folder.isEmpty ? path : "the \(folder) folder"
    }
}
