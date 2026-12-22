import AppKit

/// Quits this copy of Nook and then opens another: a new build, or the copy just
/// moved into Applications.
///
/// Opening the new copy while this one was still running put two Nooks on screen
/// for a moment: two notches, two docks and two hotkeys, with the old one putting
/// the macOS Dock back just after the new one had found it already hidden. Now a
/// tiny shell waits for this copy to exit (forcing it after ten seconds, in case it
/// hangs on the way out), and only then opens the new one. Nothing of this copy
/// stays on screen while it quits.
enum Relaunch {
    static func to(_ app: URL) {
        let script = """
        i=0
        while /bin/kill -0 "$1" 2>/dev/null && [ "$i" -lt 100 ]; do /bin/sleep 0.1; i=$((i + 1)); done
        /bin/kill -9 "$1" 2>/dev/null
        /usr/bin/open "$2"
        """
        let shell = Process()
        shell.executableURL = URL(fileURLWithPath: "/bin/sh")
        shell.arguments = ["-c", script, "nook-relaunch", String(getpid()), app.path]
        shell.standardOutput = FileHandle.nullDevice
        shell.standardError = FileHandle.nullDevice
        do {
            try shell.run()
        } catch {
            Log.updates.error("Relaunch helper didn't start: \(error.localizedDescription, privacy: .public)")
            let config = NSWorkspace.OpenConfiguration()
            config.createsNewApplicationInstance = true
            NSWorkspace.shared.openApplication(at: app, configuration: config) { _, _ in
                DispatchQueue.main.async { NSApp.terminate(nil) }
            }
            return
        }
        Prompt.clearTheWay()
        BrightnessKeys.shared.stop()
        VolumeKeys.shared.stop()
        NSApp.windows.forEach { $0.orderOut(nil) }
        DispatchQueue.main.async { NSApp.terminate(nil) }
    }
}
