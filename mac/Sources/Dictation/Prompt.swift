import AppKit

/// Nook's own pop-ups: an update ready, another copy open, moving to Applications.
///
/// The open notch sits above the menu bar, and an ordinary alert opens below that
/// level. So when an update was offered while the notch was open, its prompt opened
/// underneath the notch: hidden, waiting for an answer, with the keyboard and clicks
/// going to a window nobody could see. Every prompt goes through here instead: the
/// notch and any dock widget close first and the notch's window leaves the screen
/// until the prompt is answered, and the prompt opens lower down, under the room the
/// open notch can take. (Asking for a higher level alone isn't enough: a modal alert
/// gets the modal panel level back once its loop starts, as GitHub's Mac showed.)
enum Prompt {
    /// One above the notch's window (main menu + 3).
    static let level = NSWindow.Level(rawValue: NSWindow.Level.mainMenu.rawValue + 4)
    /// The tallest open notch (Dictation, 500) and a little air.
    private static let notchRoom: CGFloat = 520

    @discardableResult
    static func run(_ alert: NSAlert) -> NSApplication.ModalResponse {
        clearTheWay()
        NSApp.activate(ignoringOtherApps: true)
        alert.layout()
        place(alert.window)
        // The alert may center itself once its modal loop starts; put it back.
        RunLoop.main.perform(inModes: [.modalPanel]) { place(alert.window) }
        defer { NotchActions.comeBack?() }
        return alert.runModal()
    }

    /// Open and save panels: above the notch too, with the notch closed first.
    static func run(_ panel: NSSavePanel) -> NSApplication.ModalResponse {
        clearTheWay()
        NSApp.activate(ignoringOtherApps: true)
        panel.level = level
        defer { NotchActions.comeBack?() }
        return panel.runModal()
    }

    /// Closes the notch (its window leaves the screen until the prompt is answered) and
    /// any open dock widget, so nothing of Nook's sits over a prompt.
    static func clearTheWay() {
        NotchActions.close?()
        DockWidgetPopup.shared.close()
    }

    private static func place(_ window: NSWindow) {
        window.level = level
        guard let screen = NotchGeometry.preferredScreen() ?? NSScreen.main else { return }
        let f = screen.visibleFrame
        let size = window.frame.size
        let top = min(f.maxY, screen.frame.maxY - notchRoom)
        let y = max(f.minY, top - size.height)
        window.setFrameOrigin(NSPoint(x: (f.midX - size.width / 2).rounded(), y: y.rounded()))
    }
}
