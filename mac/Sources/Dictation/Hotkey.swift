import AppKit

/// Watches the dictation key system-wide.
///
/// The key is a single modifier (Right Option by default), so it can be held
/// without typing anything. Seeing keys in other apps needs the Accessibility
/// permission; without it the monitors stay silent until it's granted.
final class Hotkey {
    var onPress: (() -> Void)?
    var onRelease: (() -> Void)?
    /// Another key was pressed while the dictation key was held (e.g. Option+E for an accent).
    var onChord: (() -> Void)?
    var onEscape: (() -> Void)?

    private(set) var isDown = false
    private var monitors: [Any] = []
    private var choice: HotkeyChoice = .rightOption

    func start(_ choice: HotkeyChoice) {
        stop()
        self.choice = choice
        isDown = false
        let mask: NSEvent.EventTypeMask = [.flagsChanged, .keyDown]
        if let g = NSEvent.addGlobalMonitorForEvents(matching: mask, handler: { [weak self] e in self?.handle(e) }) {
            monitors.append(g)
        }
        // Our own windows get events through the local monitor instead.
        if let l = NSEvent.addLocalMonitorForEvents(matching: mask, handler: { [weak self] e in
            self?.handle(e)
            return e
        }) {
            monitors.append(l)
        }
    }

    func stop() {
        monitors.forEach { NSEvent.removeMonitor($0) }
        monitors = []
        isDown = false
    }

    private func handle(_ e: NSEvent) {
        switch e.type {
        case .flagsChanged:
            guard e.keyCode == choice.keyCode else {
                // Another modifier joined in while ours is held: treat it as a shortcut, not dictation.
                if isDown { onChord?() }
                return
            }
            let down = e.modifierFlags.rawValue & choice.deviceMask != 0
            if down && !isDown {
                isDown = true
                onPress?()
            } else if !down && isDown {
                isDown = false
                onRelease?()
            }
        case .keyDown:
            if e.keyCode == 53 { // Escape
                onEscape?()
            } else if isDown {
                onChord?()
            }
        default:
            break
        }
    }
}
