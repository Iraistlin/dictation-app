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
                    Text("Discord isn't installed").font(.system(size: 13, weight: .semibold))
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
                        Text(s).font(.system(size: 11, weight: .medium)).foregroundColor(NotchStyle.green)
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
                .font(.system(size: 12, weight: .semibold))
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
            Text("All caught up").font(.system(size: 15, weight: .semibold)).tracking(-0.3)
        case .some(""):
            Text("Open Discord to see unread").font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
        case .some(let b):
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(b).font(.system(size: 30, weight: .semibold).monospacedDigit()).tracking(-0.8)
                Text("unread").font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary)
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
enum DiscordKeys {
    static let bundleIDs = ["com.hnc.Discord", "com.hnc.DiscordPTB", "com.hnc.DiscordCanary"]

    static var appURL: URL? {
        bundleIDs.lazy.compactMap { NSWorkspace.shared.urlForApplication(withBundleIdentifier: $0) }.first
    }

    static var running: NSRunningApplication? {
        NSWorkspace.shared.runningApplications.first { bundleIDs.contains($0.bundleIdentifier ?? "") }
    }

    static func toggleMute(_ app: NSRunningApplication) { press(46, app) }   // M
    static func toggleDeafen(_ app: NSRunningApplication) { press(2, app) }  // D

    private static func press(_ key: CGKeyCode, _ app: NSRunningApplication) {
        let src = CGEventSource(stateID: .hidSystemState)
        for down in [true, false] {
            guard let e = CGEvent(keyboardEventSource: src, virtualKey: key, keyDown: down) else { continue }
            e.flags = [.maskCommand, .maskShift]
            e.postToPid(app.processIdentifier)
        }
    }
}
