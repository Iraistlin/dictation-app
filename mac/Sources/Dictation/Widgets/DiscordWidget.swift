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

/// Discord's unread count, and a button to open it. Reads the Dock badge only
/// while the widget is showing, every few seconds.
struct DiscordWidget: View {
    @State private var badge: String?
    @State private var installed = DiscordWidget.appURL != nil

    static let bundleID = "com.hnc.Discord"
    static var appURL: URL? { NSWorkspace.shared.urlForApplication(withBundleIdentifier: bundleID) }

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
                    Button("Open Discord") { open() }
                        .buttonStyle(.borderedProminent).controlSize(.small)
                }
            }
        }
        .onAppear(perform: refresh)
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
        DispatchQueue.global(qos: .utility).async {
            let b = DockBadge.read("Discord")
            DispatchQueue.main.async { badge = b }
        }
    }

    private func open() {
        guard let url = Self.appURL else { return }
        NSWorkspace.shared.openApplication(at: url, configuration: NSWorkspace.OpenConfiguration())
    }
}
