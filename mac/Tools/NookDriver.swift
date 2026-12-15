// The build machine's hands: moves the pointer, clicks and reads the running Nook
// through Accessibility, so each build can be recorded and clicked through.
// Built on its own with swiftc in the Mac workflow; not part of the app.
//
//   NookDriver motion <pid>          hover, open, switch tabs, close (for a recording)
//   NookDriver click <pid> <outdir>  click every tab, page and control, with pictures
//   NookDriver backdrop              a soft wallpaper and a camera housing, so the black notch shows
import AppKit
import ApplicationServices

// MARK: Pointer and keys

let screen = NSScreen.screens.first?.frame ?? NSRect(x: 0, y: 0, width: 1920, height: 1080)
let notchPoint = CGPoint(x: screen.width / 2, y: 12)
var pointer = CGPoint(x: screen.width / 2, y: 500)

func pause(_ s: Double) { RunLoop.current.run(until: Date().addingTimeInterval(s)) }

func post(_ type: CGEventType, _ p: CGPoint, _ button: CGMouseButton = .left) {
    CGEvent(mouseEventSource: nil, mouseType: type, mouseCursorPosition: p, mouseButton: button)?.post(tap: .cghidEventTap)
}

/// Glides the pointer, easing in and out, so a recording shows it travel.
func move(to p: CGPoint, over seconds: Double = 0.35) {
    let steps = max(2, Int(seconds * 60))
    let from = pointer
    for i in 1...steps {
        let t = Double(i) / Double(steps)
        let e = t < 0.5 ? 2 * t * t : 1 - pow(-2 * t + 2, 2) / 2
        post(.mouseMoved, CGPoint(x: from.x + (p.x - from.x) * e, y: from.y + (p.y - from.y) * e))
        pause(seconds / Double(steps))
    }
    pointer = p
}

func click(_ p: CGPoint, right: Bool = false) {
    move(to: p, over: 0.15)
    post(right ? .rightMouseDown : .leftMouseDown, p, right ? .right : .left)
    pause(0.05)
    post(right ? .rightMouseUp : .leftMouseUp, p, right ? .right : .left)
}

func key(_ code: CGKeyCode, flags: CGEventFlags = []) {
    for down in [true, false] {
        let e = CGEvent(keyboardEventSource: nil, virtualKey: code, keyDown: down)
        e?.flags = flags
        e?.post(tap: .cghidEventTap)
        pause(0.03)
    }
}

func typeText(_ text: String) {
    for ch in text.utf16 {
        for down in [true, false] {
            let e = CGEvent(keyboardEventSource: nil, virtualKey: 0, keyDown: down)
            var c = ch
            e?.keyboardSetUnicodeString(stringLength: 1, unicodeString: &c)
            e?.post(tap: .cghidEventTap)
        }
        pause(0.03)
    }
}

// MARK: Accessibility

struct Item {
    let el: AXUIElement
    let role: String
    let subrole: String
    let label: String
    let value: String
    let frame: CGRect
    let enabled: Bool
    var center: CGPoint { CGPoint(x: frame.midX, y: frame.midY) }
    var key: String { "\(role)|\(label)" }
}

func attr(_ e: AXUIElement, _ name: String) -> AnyObject? {
    var v: AnyObject?
    return AXUIElementCopyAttributeValue(e, name as CFString, &v) == .success ? v : nil
}

func string(_ e: AXUIElement, _ name: String) -> String {
    if let s = attr(e, name) as? String { return s }
    if let n = attr(e, name) as? NSNumber { return n.stringValue }
    return ""
}

func frame(_ e: AXUIElement) -> CGRect {
    var p = CGPoint.zero, s = CGSize.zero
    if let v = attr(e, kAXPositionAttribute) { AXValueGetValue(v as! AXValue, .cgPoint, &p) }
    if let v = attr(e, kAXSizeAttribute) { AXValueGetValue(v as! AXValue, .cgSize, &s) }
    return CGRect(origin: p, size: s)
}

let out = URL(fileURLWithPath: CommandLine.arguments.count > 3 ? CommandLine.arguments[3] : "clickthrough")
var report: [String] = []
var shotCount = 0

func note(_ line: String) {
    report.append(line)
    print(line)
}

let pid = pid_t(CommandLine.arguments.count > 2 ? Int32(CommandLine.arguments[2]) ?? 0 : 0)
let app = AXUIElementCreateApplication(pid)
let interactive: Set<String> = ["AXButton", "AXCheckBox", "AXRadioButton", "AXSlider", "AXPopUpButton",
                                "AXTextField", "AXTextArea", "AXMenuButton", "AXLink", "AXIncrementor", "AXComboBox"]

func windows() -> [AXUIElement] { (attr(app, kAXWindowsAttribute) as? [AXUIElement]) ?? [] }
/// The notch's own window: 900 wide, at the very top of the screen.
func isPanel(_ w: AXUIElement) -> Bool { let f = frame(w); return f.minY < 1 && abs(f.width - 900) < 2 }

/// Everything on screen in the notch (or in all of Nook's windows), top to bottom, left to right.
func all(panelOnly: Bool = true) -> [Item] {
    var out: [Item] = []
    func walk(_ e: AXUIElement, depth: Int) {
        guard depth < 40 else { return }
        let role = string(e, kAXRoleAttribute)
        let label = [kAXTitleAttribute, kAXHelpAttribute, kAXDescriptionAttribute]
            .map { string(e, $0) }.first { !$0.isEmpty } ?? ""
        let f = frame(e)
        if f.width > 0 && f.height > 0 {
            out.append(Item(el: e, role: role, subrole: string(e, kAXSubroleAttribute), label: label,
                            value: string(e, kAXValueAttribute), frame: f,
                            enabled: (attr(e, kAXEnabledAttribute) as? Bool) ?? true))
        }
        for c in (attr(e, kAXChildrenAttribute) as? [AXUIElement]) ?? [] { walk(c, depth: depth + 1) }
    }
    for w in windows() where !panelOnly || isPanel(w) { walk(w, depth: 0) }
    // A switch or picker in a settings row has no name of its own; use the row's text on its left.
    let texts = out.filter { $0.role == "AXStaticText" && !$0.value.isEmpty }
    out = out.map { i in
        guard i.label.isEmpty, interactive.contains(i.role) else { return i }
        let row = texts.filter { abs($0.frame.minY - i.frame.minY) < 14 && $0.frame.maxX <= i.frame.minX + 2 }
            .min { abs($0.frame.minY - i.frame.minY) < abs($1.frame.minY - i.frame.minY) }
        guard let r = row else { return i }
        return Item(el: i.el, role: i.role, subrole: i.subrole, label: r.value, value: i.value, frame: i.frame, enabled: i.enabled)
    }
    return out.sorted { ($0.frame.minY, $0.frame.minX) < ($1.frame.minY, $1.frame.minX) }
}

func controls() -> [Item] { all().filter { interactive.contains($0.role) && $0.enabled } }
func isOpen() -> Bool { controls().contains { $0.frame.maxY > 110 } }
/// The tab buttons: the header row, left of the camera.
func tabs() -> [Item] { controls().filter { $0.frame.midY < 30 && $0.frame.midX < screen.width / 2 - 92 && $0.role == "AXButton" } }
/// A page's own row of chips under the tabs (Settings: General, Notch, Closed notch...; Dictation: History...).
func chips() -> [Item] { controls().filter { $0.frame.midY >= 30 && $0.frame.midY < 62 && $0.role == "AXButton" } }
/// The part of the notch that shows the page, below the tabs and chips.
let visibleBottom: CGFloat = 540
func signature() -> String { all().map { "\($0.role)|\($0.label)|\($0.value)" }.joined(separator: "\n") }
func alive() -> Bool { kill(pid, 0) == 0 }

func tryOpen() -> Bool {
    if isOpen() { return true }
    move(to: CGPoint(x: notchPoint.x, y: 300), over: 0.1)
    move(to: notchPoint)
    pause(1.2)
    if !isOpen() { click(notchPoint); pause(1.0) }
    return isOpen()
}

/// Nook's other windows (a note, Settings, the main window).
func otherWindows() -> [AXUIElement] { windows().filter { !isPanel($0) } }

func openNotch() -> Bool {
    if tryOpen() { return true }
    // If it won't open, close any of Nook's other windows and give another app the focus, then try again.
    let others = otherWindows()
    note("- the notch didn't open (Nook windows in front: \(others.count)); closing them and trying again")
    for w in others {
        if let b = attr(w, kAXCloseButtonAttribute) { AXUIElementPerformAction(b as! AXUIElement, kAXPressAction as CFString) }
    }
    NSWorkspace.shared.runningApplications.first { $0.bundleIdentifier == "com.apple.finder" }?.activate()
    pause(1.0)
    return tryOpen()
}

func closeNotch() {
    click(CGPoint(x: screen.width / 2, y: screen.height - 120))
    move(to: CGPoint(x: screen.width / 2, y: screen.height - 200))
    pause(1.0)
}

// MARK: Motion: what the recording shows

/// Matches the app's NOOK_SLOW_MOTION, so each step still waits for its move to finish.
let slow = max(1, Double(ProcessInfo.processInfo.environment["NOOK_SLOW_MOTION"] ?? "") ?? 1)

func motion() {
    move(to: CGPoint(x: screen.width / 2 + 200, y: 420), over: 0.1)
    pause(1.5)
    move(to: notchPoint, over: 0.6)          // hover: the notch grows
    pause(1.0 * slow)
    if !isOpen() { click(notchPoint) }       // click to open (or it opened on hover)
    pause(1.4 * slow)
    // Tray, Tools, Settings, then back to Home: each is a different size, so the shape springs.
    for (name, index) in [("Tray", 2), ("Tools", 3), ("Settings", 5), ("Home", 0)] {
        let all = tabs()
        let t = all.first { $0.label.localizedCaseInsensitiveContains(name) } ?? (index < all.count ? all[index] : nil)
        if let t = t { click(t.center) }
        pause(1.3 * slow)
    }
    closeNotch()
    pause(1.5 * slow)
}

// MARK: Click-through

let started = Date()
let deadline: TimeInterval = 14 * 60

/// Things a click shouldn't do on the build machine: quit, delete, download, install,
/// open other apps or System Settings, ask for a permission, or turn the notch off.
let skipWords = ["quit", "delete", "remove", "clear", "reset", "erase", "check now", "install", "update", "download",
                 "restart", "uninstall", "settings…", "settings...", "finder", "open ", "reveal", "airdrop", "share",
                 "record", "start dictat", "test mic", "microphone", "hide the menu bar", "login", "log in",
                 "use the notch", "bluetooth", "accessibility", "grant", "allow", "choose", "pick a folder", "import"]


@discardableResult
func shot(_ name: String) -> String {
    shotCount += 1
    let slug = String(name.lowercased().replacingOccurrences(of: "[^a-z0-9]+", with: "-", options: .regularExpression).prefix(48))
    let file = String(format: "%03d", shotCount) + "-" + slug + ".jpg"
    let r = "\(Int(screen.width / 2 - 450)),0,900,620"
    let p = Process()
    p.executableURL = URL(fileURLWithPath: "/usr/sbin/screencapture")
    p.arguments = ["-x", "-t", "jpg", "-R", r, out.appendingPathComponent(file).path]
    try? p.run()
    p.waitUntilExit()
    return file
}

@discardableResult
func shotFull(_ name: String) -> String {
    shotCount += 1
    let slug = String(name.lowercased().replacingOccurrences(of: "[^a-z0-9]+", with: "-", options: .regularExpression).prefix(48))
    let file = String(format: "%03d", shotCount) + "-" + slug + ".jpg"
    let p = Process()
    p.executableURL = URL(fileURLWithPath: "/usr/sbin/screencapture")
    p.arguments = ["-x", "-t", "jpg", out.appendingPathComponent(file).path]
    try? p.run()
    p.waitUntilExit()
    return file
}

func dump(_ name: String) {
    let text = all().map { "\($0.role)\($0.subrole.isEmpty ? "" : "/\($0.subrole)") '\($0.label)' value='\($0.value)' \($0.frame)" }
    try? text.joined(separator: "\n").write(to: out.appendingPathComponent("ax-\(name).txt"), atomically: true, encoding: .utf8)
}

/// Gets back to a page: open the notch, pick the tab, then press each step's button.
func go(_ path: [String]) -> Bool {
    guard openNotch() else { return false }
    guard let first = path.first else { return true }
    guard let t = tabs().first(where: { $0.label == first }) else { return false }
    click(t.center)
    pause(0.8)
    for (n, step) in path.dropFirst().enumerated() {
        // The first step can be a chip, whose name may match a tab's (Settings has a Home chip).
        let pool = n == 0 ? chips() + controls() : controls()
        guard let b = pool.first(where: { $0.key == step }) else { return false }
        click(b.center)
        pause(0.7)
    }
    return true
}

func pageItems() -> [Item] { controls().filter { $0.frame.midY >= 62 && $0.role != "AXScrollBar" && $0.subrole != "AXIncrementPage" && $0.subrole != "AXDecrementPage" } }

/// Scrolls an item into view (pages scroll inside the notch) and reads it again.
func reveal(_ item: Item, nth: Int) -> Item? {
    func find() -> Item? { pageItems().filter { $0.key == item.key }.dropFirst(nth).first }
    guard let i = find() else { return nil }
    // A scrolling page ends at its scroll area, above the notch's bottom edge.
    let bottom = all().filter { $0.role == "AXScrollArea" }.map(\.frame.maxY).max() ?? visibleBottom
    if i.frame.maxY > bottom - 4 || i.frame.minY < 62 {
        AXUIElementPerformAction(i.el, "AXScrollToVisible" as CFString)
        pause(0.5)
        return find()
    }
    return i
}

func act(_ item: Item, page: String) -> String {
    switch item.role {
    case "AXCheckBox":
        click(item.center); pause(0.6)
        let after = controls().first { $0.key == item.key }?.value ?? "?"
        let file = shot("\(page)-\(item.label)-on")
        click(item.center); pause(0.5)
        let back = controls().first { $0.key == item.key }?.value ?? "?"
        return "switched \(item.value) → \(after) → \(back) [\(file)]"
    case "AXRadioButton":
        let was = controls().first { $0.role == "AXRadioButton" && $0.value == "1"
            && abs($0.frame.midY - item.frame.midY) < 4 }
        click(item.center); pause(0.6)
        let now = controls().first { $0.key == item.key }?.value ?? "?"
        let file = shot("\(page)-\(item.label)")
        if let w = was, w.key != item.key, let back = controls().first(where: { $0.key == w.key }) { click(back.center); pause(0.4) }
        return "picked (selected=\(now)) [\(file)]"
    case "AXSlider":
        AXUIElementPerformAction(item.el, kAXIncrementAction as CFString); pause(0.4)
        let up = controls().first { $0.key == item.key }?.value ?? "?"
        AXUIElementPerformAction(item.el, kAXDecrementAction as CFString); pause(0.4)
        return "slid \(item.value) → \(up) and back"
    case "AXTextField", "AXTextArea", "AXComboBox":
        click(item.center); pause(0.3)
        typeText("nook")
        pause(0.6)
        let typed = controls().first { $0.frame == item.frame }?.value ?? "?"
        let file = shot("\(page)-\(item.label)-typed")
        key(0, flags: .maskCommand); key(51)
        return "typed → '\(typed)' [\(file)]"
    case "AXPopUpButton", "AXMenuButton":
        click(item.center); pause(0.8)
        let file = shot("\(page)-\(item.label)")
        key(53); pause(0.4)   // close the list without picking
        return "opened its list [\(file)]"
    default:
        click(item.center); pause(0.8)
        return "pressed [\(shot("\(page)-\(item.label)"))]"
    }
}

func explore(_ path: [String], depth: Int, visited: inout Set<String>) {
    let page = path.map { $0.split(separator: "|").last.map(String.init) ?? $0 }.joined(separator: " > ")
    guard go(path) else { note("- **\(page)**: couldn't get to this page"); return }
    let base = pageItems()
    let names = Set(base.map(\.key))
    visited.insert(names.sorted().joined(separator: ","))
    note("\n### \(page)\n\(base.count) controls. Picture: \(shot(page))")
    // A page with its own chips: each chip is a page of its own.
    if depth == 0 {
        let row = chips()
        if row.count > 1 {
            note("Pages: \(row.map(\.label).joined(separator: ", "))")
            for c in row { explore(path + [c.key], depth: 1, visited: &visited) }
            return
        }
    }
    dump(page.replacingOccurrences(of: " > ", with: "-"))
    var seen: [String: Int] = [:]
    var tried = 0
    let windowsBefore = otherWindows().count
    for item in base {
        if Date().timeIntervalSince(started) > deadline { note("- stopped here: out of time"); return }
        seen[item.key, default: 0] += 1
        let label = item.label.isEmpty ? "(no name)" : item.label
        let low = label.lowercased()
        if let w = skipWords.first(where: { low.contains($0) }) {
            note("- \(item.role) '\(label)': not clicked (would \(w.trimmingCharacters(in: .whitespaces)))")
            continue
        }
        if seen[item.key]! > 3 { continue }
        if path.first == "Menus", tried >= 4 {
            note("- the rest of Menus not pressed: its items run the front app's real commands")
            return
        }
        tried += 1
        if Set(pageItems().map(\.key)) != names { _ = go(path) }
        guard let now = reveal(item, nth: seen[item.key]! - 1) else {
            note("- \(item.role) '\(label)': gone before it could be clicked")
            continue
        }
        let before = signature()
        let result = act(now, page: page)
        guard alive() else {
            note("- \(item.role) '\(label)': **Nook quit (crash)** after this click. \(result)")
            return
        }
        let afterKeys = Set(pageItems().map(\.key))
        let changed = signature() != before
        let open = isOpen()
        var line = "- \(item.role) '\(label)': \(result)" + (changed ? "" : " · nothing changed")
        let opened = otherWindows().count - windowsBefore
        if opened > 0 {
            line += " · opened a window [\(shotFull("\(page)-\(label)-window"))]"
            // Leave it in front: the notch should still react while a Nook window has the focus.
            closeNotch()
            line += isOpen() ? " · **clicking away didn't close the notch**" : ""
            let reacts = tryOpen()
            line += reacts ? " · the notch still opens with that window in front" : " · **the notch stopped reacting with that window in front**"
            for w in otherWindows() {
                if let b = attr(w, kAXCloseButtonAttribute) { AXUIElementPerformAction(b as! AXUIElement, kAXPressAction as CFString) }
            }
            pause(0.5)
        }
        if !open { line += " · closed the notch" }
        let lost = names.subtracting(afterKeys).count
        if open && item.role == "AXButton" && lost > names.count / 2 && afterKeys.count > 2 {
            let sig = afterKeys.sorted().joined(separator: ",")
            if !visited.contains(sig) && depth < 2 && path.first != "Menus" {
                line += " · opens a page"
                note(line)
                explore(path + [item.key], depth: depth + 1, visited: &visited)
                continue
            }
        }
        note(line)
    }
}

func clickThrough() {
    try? FileManager.default.createDirectory(at: out, withIntermediateDirectories: true)
    note("# Nook click-through\n\nAX trusted: \(AXIsProcessTrusted()). Screen \(Int(screen.width))×\(Int(screen.height)).")
    move(to: CGPoint(x: screen.width / 2, y: 400), over: 0.1)
    pause(1)
    note("\n### Closed\nPicture: \(shot("closed"))")
    move(to: notchPoint); pause(0.35)
    note("Hovering: \(shot("hover"))")
    pause(1.0)
    note("Open after hover: \(isOpen()). Picture: \(shot("after-hover"))")
    guard openNotch() else { note("**Couldn't open the notch.**"); return }
    let names = tabs().map(\.label)
    note("Tabs found: \(names.joined(separator: ", "))")
    // The status icons open the controls panel.
    if go([names.first ?? ""]) {
        let status = controls().filter { $0.frame.midY < 30 && $0.frame.midX > screen.width / 2 + 92 }
        note("\n### Status icons\n\(status.map { "'\($0.label)'" }.joined(separator: ", "))")
        if let s = status.first {
            click(s.center); pause(0.8)
            note("Controls panel: \(shot("controls"))")
            dump("controls")
            for item in pageItems() {
                let low = item.label.lowercased()
                if skipWords.contains(where: { low.contains($0) }) { note("- '\(item.label)': not clicked"); continue }
                note("- \(item.role) '\(item.label)': \(act(item, page: "controls"))")
                if !alive() { note("**Nook quit (crash).**"); return }
            }
        }
    }
    var visited = Set<String>()
    let order = names.filter { $0 != "Menus" } + names.filter { $0 == "Menus" }
    for n in order { explore([n], depth: 0, visited: &visited) }
    // Right-click menu, Esc, and clicking away.
    closeNotch()
    click(notchPoint, right: true); pause(0.8)
    note("\n### Right-click menu\nPicture: \(shot("right-click"))")
    key(53); pause(0.5)
    _ = openNotch()
    if let t = tabs().first { click(t.center); pause(0.5) }   // a click gives the notch the keyboard
    key(53); pause(0.8)
    note("Esc closes: \(!isOpen())")
    _ = openNotch()
    closeNotch()
    note("Click away closes: \(!isOpen()). Still running: \(alive())")
}

// MARK: Backdrop

final class Wallpaper: NSView {
    override func draw(_ dirtyRect: NSRect) {
        let g = NSGradient(colorsAndLocations:
            (NSColor(srgbRed: 0.93, green: 0.92, blue: 0.98, alpha: 1), 0),
            (NSColor(srgbRed: 0.80, green: 0.78, blue: 0.95, alpha: 1), 0.55),
            (NSColor(srgbRed: 0.62, green: 0.60, blue: 0.88, alpha: 1), 1))
        g?.draw(in: bounds, angle: -90)
        // With NOOK_BUSY_WALLPAPER=1, bold shapes behind the notch, so glass has something to show through.
        guard ProcessInfo.processInfo.environment["NOOK_BUSY_WALLPAPER"] == "1" else { return }
        let colors: [NSColor] = [.systemOrange, .systemPink, .systemTeal, .systemYellow, .systemBlue, .systemGreen]
        for i in 0..<9 {
            let x = bounds.midX - 400 + CGFloat(i) * 100
            let y = bounds.maxY - 260 + CGFloat(i % 3) * 70
            colors[i % colors.count].setFill()
            NSBezierPath(ovalIn: NSRect(x: x, y: y, width: 120, height: 120)).fill()
        }
        NSColor.white.setFill()
        for i in 0..<12 {
            NSRect(x: bounds.midX - 420 + CGFloat(i) * 72, y: bounds.maxY - 200, width: 26, height: 190).fill()
        }
        let text = "Nook Liquid Glass" as NSString
        text.draw(at: NSPoint(x: bounds.midX - 200, y: bounds.maxY - 150),
                  withAttributes: [.font: NSFont.systemFont(ofSize: 44, weight: .heavy), .foregroundColor: NSColor.black])
    }
}

final class Housing: NSView {
    override func draw(_ dirtyRect: NSRect) {
        NSColor.black.setFill()
        NSBezierPath(roundedRect: NSRect(x: 0, y: 0, width: bounds.width, height: bounds.height + 12), xRadius: 12, yRadius: 12).fill()
        // The camera lens.
        NSColor(white: 0.12, alpha: 1).setFill()
        NSBezierPath(ovalIn: NSRect(x: bounds.midX - 4, y: bounds.midY - 4, width: 8, height: 8)).fill()
    }
}

/// A light wallpaper behind everything and a black camera housing the size of the preview notch
/// (185 by 32) under Nook, so the black notch shows against the build machine's empty desktop.
func backdrop() {
    let a = NSApplication.shared
    a.setActivationPolicy(.accessory)
    func window(_ rect: NSRect, _ level: Int, _ view: NSView) -> NSWindow {
        let w = NSWindow(contentRect: rect, styleMask: .borderless, backing: .buffered, defer: false)
        w.level = NSWindow.Level(rawValue: level)
        w.ignoresMouseEvents = true
        w.collectionBehavior = [.canJoinAllSpaces, .stationary]
        w.contentView = view
        w.orderFrontRegardless()
        return w
    }
    let desk = Int(CGWindowLevelForKey(.desktopIconWindow)) + 1
    let back = window(screen, desk, Wallpaper())
    let h = NSRect(x: screen.midX - 92.5, y: screen.maxY - 32, width: 185, height: 32)
    let cam = window(h, NSWindow.Level.mainMenu.rawValue + 2, Housing())
    _ = (back, cam)
    a.run()
}

/// Opens the notch, visits every tab, closes it; `count` times. For measuring
/// whether memory keeps growing with use.
func cycle(_ count: Int) {
    move(to: CGPoint(x: screen.width / 2 + 200, y: 420), over: 0.1)
    pause(1)
    for _ in 0..<count {
        guard openNotch() else { pause(1); continue }
        pause(0.8)
        for t in tabs() { click(t.center); pause(0.9) }
        closeNotch()
        pause(1.2)
    }
}

let mode = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : ""
if mode == "cycle" { cycle(CommandLine.arguments.count > 4 ? Int(CommandLine.arguments[4]) ?? 10 : 10) } else if mode == "motion" { motion() } else if mode == "click" { clickThrough() } else if mode == "backdrop" { backdrop() }
try? report.joined(separator: "\n").write(to: out.appendingPathComponent("report.md"), atomically: true, encoding: .utf8)
