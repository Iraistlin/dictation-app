import AppKit
import ApplicationServices

/// The parts of the dock that read other apps through Accessibility, which Nook
/// already has for dictation. Without it each simply returns nothing.

/// Unread counts. The hidden macOS Dock still keeps every app's badge, so we read them
/// from it (each Dock item's status label) when something changes, instead of asking
/// every app.
enum DockBadges {
    static func read() -> [String: String] {
        guard AXIsProcessTrusted(),
              let dock = NSRunningApplication.runningApplications(withBundleIdentifier: "com.apple.dock").first
        else { return [:] }
        let root = AXUIElementCreateApplication(dock.processIdentifier)
        var out: [String: String] = [:]
        for list in children(root) where role(list) == "AXList" {
            for item in children(list) {
                guard let title = string(item, kAXTitleAttribute),
                      let label = string(item, "AXStatusLabel"), !label.isEmpty else { continue }
                out[title] = label
            }
        }
        return out
    }

    private static func children(_ e: AXUIElement) -> [AXUIElement] {
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(e, kAXChildrenAttribute as CFString, &v) == .success else { return [] }
        return v as? [AXUIElement] ?? []
    }

    private static func role(_ e: AXUIElement) -> String? { string(e, kAXRoleAttribute) }

    fileprivate static func string(_ e: AXUIElement, _ attr: String) -> String? {
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(e, attr as CFString, &v) == .success else { return nil }
        return v as? String
    }
}

/// An app's windows on the current Space, for the dock's right-click menu.
enum AppWindows {
    struct Window {
        let title: String
        let minimized: Bool
        fileprivate let element: AXUIElement
    }

    static func list(_ app: NSRunningApplication) -> [Window] {
        guard AXIsProcessTrusted() else { return [] }
        let root = AXUIElementCreateApplication(app.processIdentifier)
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(root, kAXWindowsAttribute as CFString, &v) == .success,
              let windows = v as? [AXUIElement] else { return [] }
        return windows.compactMap { w in
            guard DockBadges.string(w, kAXSubroleAttribute) == kAXStandardWindowSubrole as String else { return nil }
            var m: CFTypeRef?
            AXUIElementCopyAttributeValue(w, kAXMinimizedAttribute as CFString, &m)
            let title = DockBadges.string(w, kAXTitleAttribute) ?? ""
            return Window(title: title.isEmpty ? app.localizedName ?? "Window" : title,
                          minimized: (m as? Bool) ?? false, element: w)
        }
    }

    /// Brings one window to the front, out of the Dock if it was minimized.
    static func raise(_ w: Window, of app: NSRunningApplication) {
        if w.minimized { AXUIElementSetAttributeValue(w.element, kAXMinimizedAttribute as CFString, kCFBooleanFalse) }
        AXUIElementPerformAction(w.element, kAXRaiseAction as CFString)
        app.activate(options: [])
    }
}

/// Discord's own mute and deafen shortcuts (Cmd+Shift+M and Cmd+Shift+D), sent straight
/// to Discord so it works while another app is in front. Discord doesn't say whether
/// you're muted, so the menu offers a toggle, not a state.
enum DiscordControl {
    static let bundleIDs: Set<String> = ["com.hnc.Discord", "com.hnc.DiscordPTB", "com.hnc.DiscordCanary"]

    static func isDiscord(_ bundleID: String?) -> Bool { bundleID.map(bundleIDs.contains) ?? false }

    static func toggleMute(_ app: NSRunningApplication) { press(46, app) }   // M
    static func toggleDeafen(_ app: NSRunningApplication) { press(2, app) }  // D

    private static func press(_ key: CGKeyCode, _ app: NSRunningApplication) {
        let src = CGEventSource(stateID: .hidSystemState)
        let flags: CGEventFlags = [.maskCommand, .maskShift]
        for down in [true, false] {
            guard let e = CGEvent(keyboardEventSource: src, virtualKey: key, keyDown: down) else { continue }
            e.flags = flags
            e.postToPid(app.processIdentifier)
        }
    }
}
