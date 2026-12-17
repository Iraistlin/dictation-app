import AppKit

// Plays Discord for the build's checks. Like Discord, it only acts on Cmd+Shift+M and
// Cmd+Shift+D when one of its windows has the keyboard, so a shortcut sent while it
// is minimized or hidden is lost. It minimizes itself at 1 s (for the mute press at
// about 6 s), comes back and hides itself at 12 s (for the deafen press at about
// 16 s), then reports at 21 s.
final class KeyView: NSView {
    static var got: [String] = []
    override func performKeyEquivalent(with e: NSEvent) -> Bool {
        let cmdShift = e.modifierFlags.contains([.command, .shift])
        if e.type == .keyDown, cmdShift, let c = e.charactersIgnoringModifiers?.lowercased() {
            if c == "m" { KeyView.got.append("mute") }
            if c == "d" { KeyView.got.append("deafen") }
            print("Stand-in: got Cmd+Shift+\(c.uppercased()) in its window")
            return true
        }
        return super.performKeyEquivalent(with: e)
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.regular)
let window = NSWindow(contentRect: NSRect(x: 200, y: 200, width: 400, height: 300),
                      styleMask: [.titled, .closable, .miniaturizable, .resizable], backing: .buffered, defer: false)
window.title = "Stand-in Discord"
window.contentView = KeyView()
window.makeKeyAndOrderFront(nil)
window.makeFirstResponder(window.contentView)
app.activate(ignoringOtherApps: true)
print("Stand-in: pid \(getpid())")
fflush(stdout)

var minimizedAgain = false, hiddenAgain = false
DispatchQueue.main.asyncAfter(deadline: .now() + 1) { window.miniaturize(nil); print("Stand-in: minimized") }
DispatchQueue.main.asyncAfter(deadline: .now() + 11) {
    minimizedAgain = window.isMiniaturized
    print("Stand-in: minimized again after the mute press: \(minimizedAgain ? "yes" : "no")")
    window.deminiaturize(nil)
}
DispatchQueue.main.asyncAfter(deadline: .now() + 12) { app.hide(nil); print("Stand-in: hidden") }
DispatchQueue.main.asyncAfter(deadline: .now() + 21) {
    hiddenAgain = app.isHidden
    let got = KeyView.got
    print("Discord check: mute while minimized: \(got.contains("mute") ? "yes" : "no"); "
        + "deafen while hidden: \(got.contains("deafen") ? "yes" : "no"); "
        + "back in the Dock after: \(minimizedAgain ? "yes" : "no"); hidden again after: \(hiddenAgain ? "yes" : "no")")
    fflush(stdout)
    exit(got.count == 2 && minimizedAgain && hiddenAgain ? 0 : 1)
}
Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in fflush(stdout) }
app.run()
