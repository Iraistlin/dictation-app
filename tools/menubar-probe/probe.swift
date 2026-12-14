// Checks how the auto-hidden menu bar reacts to the pointer at the top edge,
// with and without a window above the menu bar's level. Run on a build machine.
import AppKit
import CoreGraphics

setlinebuf(stdout)
let app = NSApplication.shared
app.setActivationPolicy(.accessory)

func spin(_ s: Double) { RunLoop.main.run(until: Date().addingTimeInterval(s)) }

func menuBars() -> String {
    let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? []
    let bars = list.filter { ($0[kCGWindowLayer as String] as? Int) == Int(CGWindowLevelForKey(.mainMenuWindow)) }
    return bars.map { w -> String in
        let b = w[kCGWindowBounds as String] as? [String: Any] ?? [:]
        return "\(w[kCGWindowOwnerName as String] ?? "?") y=\(b["Y"] ?? "?") h=\(b["Height"] ?? "?") w=\(b["Width"] ?? "?")"
    }.joined(separator: " | ")
}

func move(_ x: CGFloat, _ y: CGFloat) {
    CGWarpMouseCursorPosition(CGPoint(x: x, y: y))
    if let e = CGEvent(mouseEventSource: nil, mouseType: .mouseMoved, mouseCursorPosition: CGPoint(x: x, y: y), mouseButton: .left) {
        e.post(tap: .cghidEventTap)
    }
}

func hide(_ on: Bool) {
    CFPreferencesSetValue("_HIHideMenuBar" as CFString, on as CFBoolean, kCFPreferencesAnyApplication, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    CFPreferencesSynchronize(kCFPreferencesAnyApplication, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
    DistributedNotificationCenter.default().postNotificationName(.init("AppleInterfaceMenuBarHidingChangedNotification"), object: nil, userInfo: nil, deliverImmediately: true)
}

let screen = NSScreen.main!.frame
print("screen \(screen), trusted for events: \(AXIsProcessTrusted())")
let mid = screen.width / 2
print("menu bar at start: \(menuBars())")
hide(true); spin(2)
move(mid, 400); spin(1.5)
print("auto-hide on, pointer low: \(menuBars())")
move(mid, 0); spin(2)
print("auto-hide on, pointer at top middle: \(menuBars())")
move(mid, 400); spin(1.5)
print("auto-hide on, pointer low again: \(menuBars())")

// A notch-sized panel above the menu bar, taking the pointer.
func panel(width: CGFloat, height: CGFloat) -> NSPanel {
    let p = NSPanel(contentRect: NSRect(x: mid - width / 2, y: screen.maxY - height, width: width, height: height),
                    styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
    p.level = NSWindow.Level(rawValue: NSWindow.Level.mainMenu.rawValue + 3)
    p.collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary]
    p.backgroundColor = .black
    p.ignoresMouseEvents = false
    p.orderFrontRegardless()
    return p
}
let small = panel(width: 340, height: 32)
spin(1)
move(mid, 0); spin(2)
print("notch-sized panel above the bar, pointer at top middle: \(menuBars())")
move(mid + 300, 0); spin(2)
print("same, pointer at top beside the panel: \(menuBars())")
move(mid, 400); spin(1.5)
small.orderOut(nil)

let strip = panel(width: screen.width, height: 2)
spin(1)
move(mid + 300, 0); spin(2)
print("2 px full-width strip above the bar, pointer at top: \(menuBars())")
move(mid, 400); spin(1.5)
strip.orderOut(nil)

move(mid, 10); spin(2)
print("no panel, pointer 10 px below the top: \(menuBars())")
move(mid, 400); spin(1)
hide(false); spin(1.5)
print("auto-hide off again: \(menuBars())")
