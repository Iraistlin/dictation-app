import AppKit
import ApplicationServices
import SwiftUI

/// The red badge an app shows on its Dock icon, read through Accessibility
/// (which Nook already has for the Menus tab). Works for any app in the Dock.
enum DockBadge {
    /// The badge text for the Dock item called `name`: nil when there's no badge,
    /// "" when Accessibility is off or the app isn't in the Dock.
    static func read(_ name: String) -> String? {
        guard AXIsProcessTrusted(),
              let dock = NSRunningApplication.runningApplications(withBundleIdentifier: "com.apple.dock").first
        else { return "" }
        let app = AXUIElementCreateApplication(dock.processIdentifier)
        for list in children(app) where role(list) == kAXListRole as String {
            for item in children(list) where title(item) == name {
                var value: CFTypeRef?
                if AXUIElementCopyAttributeValue(item, "AXStatusLabel" as CFString, &value) == .success,
                   let s = value as? String, !s.isEmpty {
                    return s
                }
                return nil
            }
        }
        return ""
    }

    private static func children(_ e: AXUIElement) -> [AXUIElement] {
        var value: CFTypeRef?
        guard AXUIElementCopyAttributeValue(e, kAXChildrenAttribute as CFString, &value) == .success else { return [] }
        return value as? [AXUIElement] ?? []
    }

    private static func role(_ e: AXUIElement) -> String? { string(e, kAXRoleAttribute) }
    private static func title(_ e: AXUIElement) -> String? { string(e, kAXTitleAttribute) }

    private static func string(_ e: AXUIElement, _ attr: String) -> String? {
        var value: CFTypeRef?
        guard AXUIElementCopyAttributeValue(e, attr as CFString, &value) == .success else { return nil }
        return value as? String
    }
}

/// Discord's unread count, mute and deafen, and a button to open it. Reads
/// the Dock badge only while the widget is showing, every few seconds.
struct DiscordWidget: View {
    @State private var badge: String?
    @State private var running: NSRunningApplication?
    @State private var sent: String?
    @State private var installed = DiscordKeys.appURL != nil

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                WidgetHeader(icon: "bubble.left.and.bubble.right.fill", text: "Discord")
                Spacer(minLength: 0)
                if !installed {
                    Text("Discord isn't installed").font(.nook(size: 13, weight: .semibold))
                } else {
                    TimelineView(.periodic(from: .now, by: 5)) { ctx in
                        count.onChange(of: ctx.date) { _ in refresh() }
                    }
                    HStack(spacing: 8) {
                        if let app = running {
                            voiceButton("Mute", icon: "mic.slash.fill") { DiscordKeys.toggleMute(app) }
                            voiceButton("Deafen", icon: "headphones") { DiscordKeys.toggleDeafen(app) }
                        }
                        Button(running == nil ? "Open Discord" : "Open") { open() }
                            .buttonStyle(.borderedProminent).controlSize(.small)
                    }
                    if let s = sent {
                        Text(s).font(.nook(size: 11, weight: .medium)).foregroundColor(NotchStyle.green)
                            .transition(.opacity)
                    }
                }
            }
        }
        .onAppear(perform: refresh)
    }

    /// Discord doesn't say whether you're muted, so these are toggles, the
    /// same as Discord's own Cmd+Shift+M and Cmd+Shift+D.
    private func voiceButton(_ title: String, icon: String, _ press: @escaping () -> Void) -> some View {
        Button {
            press()
            withAnimation(.easeOut(duration: 0.2)) { sent = "\(title) toggled in Discord" }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation(.easeOut(duration: 0.3)) { sent = nil }
            }
        } label: {
            Label(title, systemImage: icon).labelStyle(.iconOnly)
                .font(.nook(size: 12, weight: .semibold))
                .frame(width: 28, height: 28)
                .background(Circle().fill(NotchStyle.row))
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .help("\(title) on or off (Discord's own shortcut)")
    }

    @ViewBuilder private var count: some View {
        switch badge {
        case .none:
            Text("All caught up").font(.nook(size: 15, weight: .semibold)).tracking(-0.3)
        case .some(""):
            Text("Open Discord to see unread").font(.nook(size: 12)).foregroundColor(NotchStyle.secondary)
        case .some(let b):
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(b).font(.nook(size: 30, weight: .semibold).monospacedDigit()).tracking(-0.8)
                Text("unread").font(.nook(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary)
            }
        }
    }

    private func refresh() {
        running = DiscordKeys.running
        DispatchQueue.global(qos: .utility).async {
            let b = DockBadge.read("Discord")
            DispatchQueue.main.async { badge = b }
        }
    }

    private func open() {
        if let app = running { app.activate(options: []); return }
        guard let url = DiscordKeys.appURL else { return }
        NSWorkspace.shared.openApplication(at: url, configuration: NSWorkspace.OpenConfiguration())
    }
}

/// Sends Discord its own mute and deafen shortcuts, straight to its process,
/// so it works while Discord is in the background. Needs Accessibility,
/// which Nook already has for the Menus tab.
///
/// Discord only acts on its shortcuts when it has a window on screen: minimized to
/// the Dock or hidden, it drops them. So in that case its window comes back for a
/// moment, comes forward to take the shortcut, and goes back where it was, and
/// whatever app was in front is put back in front.
enum DiscordKeys {
    static let bundleIDs = ["com.hnc.Discord", "com.hnc.DiscordPTB", "com.hnc.DiscordCanary"]

    static var appURL: URL? {
        bundleIDs.lazy.compactMap { NSWorkspace.shared.urlForApplication(withBundleIdentifier: $0) }.first
    }

    static var running: NSRunningApplication? {
        NSWorkspace.shared.runningApplications.first { bundleIDs.contains($0.bundleIdentifier ?? "") }
    }

    static func toggleMute(_ app: NSRunningApplication) { send(46, to: app) }   // M
    static func toggleDeafen(_ app: NSRunningApplication) { send(2, to: app) }  // D

    /// A press already waiting for Discord's window, so a double click sends one.
    private static var busy = false

    private static func send(_ key: CGKeyCode, to app: NSRunningApplication) {
        let windows = standardWindows(app)
        let minimized = windows.filter { minimizedState($0) }
        let wasHidden = app.isHidden
        // A window already on screen: nothing to bring back.
        guard wasHidden || (!windows.isEmpty && minimized.count == windows.count) else {
            press(key, app)
            return
        }
        guard !busy else { return }
        busy = true
        let front = NSWorkspace.shared.frontmostApplication
        let window = minimized.first
        if wasHidden { app.unhide() }
        if let window { AXUIElementSetAttributeValue(window, kAXMinimizedAttribute as CFString, kCFBooleanFalse) }
        waitUntilShown(app, window, tries: 30) {
            // A window back on screen still isn't the one with the keyboard while another
            // app is in front, so Discord comes forward for the moment of the press.
            bringForward(app)
            waitUntilActive(app, tries: 10) { press(key, app) }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                if let window { AXUIElementSetAttributeValue(window, kAXMinimizedAttribute as CFString, kCFBooleanTrue) }
                if wasHidden { app.hide() }
                if let front, front != app, NSWorkspace.shared.frontmostApplication == app {
                    bringForward(front)
                }
                busy = false
            }
        }
    }

    /// Checks every 50 ms (1.5 s at most) until the window is out of the Dock, then
    /// gives Discord a moment to put its keyboard focus back in it.
    private static func waitUntilShown(_ app: NSRunningApplication, _ window: AXUIElement?,
                                       tries: Int, then go: @escaping () -> Void) {
        let shown = !app.isHidden && (window.map { !minimizedState($0) } ?? true)
        if shown || tries == 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: go)
            return
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
            waitUntilShown(app, window, tries: tries - 1, then: go)
        }
    }

    /// Puts an app in front. Since macOS 14 an app in the background, like Nook, can't
    /// just ask for that, so it goes through Accessibility, which can.
    private static func bringForward(_ app: NSRunningApplication) {
        AXUIElementSetAttributeValue(AXUIElementCreateApplication(app.processIdentifier),
                                     kAXFrontmostAttribute as CFString, kCFBooleanTrue)
        if !app.isActive {
            if #available(macOS 14, *) { NSApp.yieldActivation(to: app) }
            app.activate(options: [.activateIgnoringOtherApps])
        }
    }

    /// Checks every 50 ms (0.5 s at most) until Discord is in front, then presses.
    private static func waitUntilActive(_ app: NSRunningApplication, tries: Int, then go: @escaping () -> Void) {
        if app.isActive || tries == 0 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1, execute: go)
            return
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { waitUntilActive(app, tries: tries - 1, then: go) }
    }

    static func standardWindows(_ app: NSRunningApplication) -> [AXUIElement] {
        guard AXIsProcessTrusted() else { return [] }
        let root = AXUIElementCreateApplication(app.processIdentifier)
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(root, kAXWindowsAttribute as CFString, &v) == .success,
              let windows = v as? [AXUIElement] else { return [] }
        return windows.filter { w in
            var r: CFTypeRef?
            AXUIElementCopyAttributeValue(w, kAXSubroleAttribute as CFString, &r)
            // A window in the Dock doesn't always call itself a standard window.
            return (r as? String) == kAXStandardWindowSubrole as String || minimizedState(w)
        }
    }

    static func minimizedState(_ w: AXUIElement) -> Bool {
        var m: CFTypeRef?
        AXUIElementCopyAttributeValue(w, kAXMinimizedAttribute as CFString, &m)
        return (m as? Bool) ?? false
    }

    private static func press(_ key: CGKeyCode, _ app: NSRunningApplication) {
        let src = CGEventSource(stateID: .hidSystemState)
        for down in [true, false] {
            guard let e = CGEvent(keyboardEventSource: src, virtualKey: key, keyDown: down) else { continue }
            e.flags = [.maskCommand, .maskShift]
            e.postToPid(app.processIdentifier)
        }
    }
}

/// For the build's checks only: with NOOK_DISCORD_TEST set to a process id, sends
/// that app the mute shortcut after 5 seconds and the deafen shortcut after 15, the
/// way the Discord buttons do. A stand-in app plays Discord, minimized, then hidden.
enum DiscordTest {
    static func startIfAsked() {
        guard let s = ProcessInfo.processInfo.environment["NOOK_DISCORD_TEST"], let pid = Int32(s),
              let app = NSRunningApplication(processIdentifier: pid) else { return }
        setlinebuf(stdout)  // the check reads this log after the app is stopped
        print("Discord test: Accessibility allowed: \(AXIsProcessTrusted() ? "yes" : "no")")
        func state(_ what: String) {
            let w = DiscordKeys.standardWindows(app)
            var v: CFTypeRef?
            let err = AXUIElementCopyAttributeValue(AXUIElementCreateApplication(app.processIdentifier),
                                                    kAXWindowsAttribute as CFString, &v)
            let all = (CGWindowListCopyWindowInfo([.optionAll], kCGNullWindowID) as? [[String: Any]] ?? [])
                .filter { ($0[kCGWindowOwnerPID as String] as? Int32) == app.processIdentifier }
            let onScreen = all.filter { ($0[kCGWindowIsOnscreen as String] as? Bool) == true }
            print("Discord test: \(what): \(w.count) window(s), \(w.filter { DiscordKeys.minimizedState($0) }.count) "
                + "minimized, hidden: \(app.isHidden ? "yes" : "no"); accessibility read: \(err.rawValue), "
                + "\((v as? [AXUIElement])?.count ?? -1) window(s) before the filter; window server: \(all.count), "
                + "\(onScreen.count) on screen")
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) { state("before mute"); DiscordKeys.toggleMute(app) }
        DispatchQueue.main.asyncAfter(deadline: .now() + 6.5) { state("after mute") }
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.5) {
            print("Discord test: in front before mute: \(NSWorkspace.shared.frontmostApplication?.localizedName ?? "none")")
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 7) {
            print("Discord test: in front after mute: \(NSWorkspace.shared.frontmostApplication?.localizedName ?? "none")")
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 17) {
            print("Discord test: in front after deafen: \(NSWorkspace.shared.frontmostApplication?.localizedName ?? "none")")
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 15) { state("before deafen"); DiscordKeys.toggleDeafen(app) }
        DispatchQueue.main.asyncAfter(deadline: .now() + 16.5) { state("after deafen") }
    }
}
