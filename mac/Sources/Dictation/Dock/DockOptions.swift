import AppKit
import SwiftUI

/// Settings > Dock. Turning the dock on shows a short setup: one button hides the macOS
/// Dock (no permission needed), and one opens Accessibility if it's ever off.
struct DockOptions: View {
    @ObservedObject var dock = DockSettings.shared
    @ObservedObject var notch = NotchSettings.shared
    @State private var trusted = AXIsProcessTrusted()

    init() {}

    var body: some View {
        Form {
            Section("Dock") {
                Toggle(isOn: $dock.enabled) {
                    Text("Use Nook's dock")
                    Text("A dock at the bottom of the screen in Nook's glass, with your apps, open apps and the Trash.")
                }
            }
            if dock.enabled {
                Section("Setup") {
                    setupRow(
                        done: dock.hideSystemDock,
                        title: dock.hideSystemDock ? "The macOS Dock is hidden" : "Hide the macOS Dock",
                        detail: dock.hideSystemDock
                            ? "It comes back just as it was when you turn this off or quit Nook, even after a crash. Mission Control and Spaces keep working."
                            : "So the two docks don't sit on top of each other. Nook saves your Dock settings first. No permission needed.",
                        button: dock.hideSystemDock ? "Bring it back" : "Hide the macOS Dock",
                        primary: !dock.hideSystemDock
                    ) { dock.hideSystemDock.toggle() }
                    setupRow(
                        done: trusted,
                        title: trusted ? "Accessibility is on" : "Allow Accessibility",
                        detail: trusted
                            ? "Right-click an app to see its windows. Unread badges and Discord mute work too."
                            : "Lets the dock list an app's windows, show unread badges and mute Discord. Nook asks for the same access for dictation.",
                        button: trusted ? nil : "Give access",
                        primary: dock.hideSystemDock
                    ) { Permissions.openAccessibilitySettings() }
                }
                Section("Look") {
                    Picker("Shape", selection: $dock.shape) {
                        ForEach(DockSettings.Shape.allCases) { Text($0.title).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Text(dock.shape.detail).font(.caption).foregroundColor(.secondary)
                    Picker("Show the dock", selection: $dock.show) {
                        ForEach(DockSettings.Show.allCases) { Text($0.title).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Text(dock.show.detail).font(.caption).foregroundColor(.secondary)
                    Picker("Icon size", selection: $dock.size) {
                        ForEach(DockSettings.Size.allCases) { Text($0.title).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Toggle("Icons grow under the pointer", isOn: $dock.magnify)
                    Toggle(isOn: $dock.glow) {
                        Text("Glow in your accent color")
                        Text("The notch's glow, moving the same way you set for the notch (Notch > Look).")
                    }
                    Toggle(isOn: $dock.matchNotch) {
                        Text("Use the notch's look")
                        Text("Same style, glass and accent as the notch (Notch > Look).")
                    }
                    if !dock.matchNotch {
                        Picker("Dock", selection: $dock.style) {
                            ForEach(NotchSettings.Style.allCases) { Text($0.title).tag($0) }
                        }
                        .pickerStyle(.segmented)
                        if dock.style == .glass {
                            HStack(spacing: 12) {
                                Text("Glass")
                                Slider(value: $dock.glassOpacity, in: 0...1, step: 0.05) { Text("Glass") }
                                    .labelsHidden()
                                Text("\(Int((dock.glassOpacity * 100).rounded()))%")
                                    .monospacedDigit()
                                    .frame(width: 40, alignment: .trailing)
                            }
                        }
                    }
                }
                DockWidgetList()
                Section("Apps") {
                    Text("Right-click an app for its windows, Keep in Dock or Remove. Drag icons to reorder them, or onto the Trash to take them out. Drop a file on an app to open it there.")
                        .font(.caption).foregroundColor(.secondary)
                    Toggle(isOn: $dock.discordVoice) {
                        Text("Mute and deafen beside Discord")
                        Text("Two buttons next to Discord's icon while it's open. They use Discord's own shortcuts, so they work from any app.")
                    }
                    Button("Start over from the macOS Dock's apps") { dock.copySystemDock() }
                        .buttonStyle(.link)
                }
            }
        }
        .formStyle(.grouped)
        .scrollContentBackground(.hidden)
        .onAppear { trusted = AXIsProcessTrusted() }
        .onReceive(DistributedNotificationCenter.default().publisher(for: Notification.Name("com.apple.accessibility.api"))) { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { trusted = AXIsProcessTrusted() }
        }
        .animation(.easeOut(duration: 0.2), value: dock.enabled)
    }

    /// One setup step: a check when it's done, what it does, and the button that does it.
    private func setupRow(done: Bool, title: String, detail: String, button: String?, primary: Bool,
                          action: @escaping () -> Void) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: done ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 18))
                .foregroundColor(done ? .green : .secondary)
                .frame(width: 20)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                Text(detail).font(.caption).foregroundColor(.secondary).fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 8)
            if let button {
                if primary && !done {
                    Button(button, action: action).buttonStyle(.borderedProminent).lineLimit(1).fixedSize()
                } else {
                    Button(button, action: action).buttonStyle(.bordered).lineLimit(1).fixedSize()
                }
            }
        }
        .padding(.vertical, 4)
    }
}
