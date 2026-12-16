import AppKit
import SwiftUI

/// Settings for Nook's dock. Everything is off until you turn the dock on.
final class DockSettings: ObservableObject {
    static let shared = DockSettings()
    private let d = UserDefaults.standard

    enum Show: String, CaseIterable, Identifiable {
        case always, atBottom
        var id: String { rawValue }
        var title: String { self == .always ? "Always" : "At the bottom edge" }
        var detail: String {
            self == .always
                ? "Always on screen. Windows can sit under it, since macOS only makes room for its own Dock."
                : "Slides up when the pointer reaches the bottom of the screen, like the macOS Dock's auto-hide."
        }
    }

    /// How the dock sits on the screen.
    enum Shape: String, CaseIterable, Identifiable {
        case attached, floating
        var id: String { rawValue }
        var title: String { self == .attached ? "Like the notch" : "Floating" }
        var detail: String {
            self == .attached
                ? "Joined to the bottom edge with the notch's curved corners, its mirror image."
                : "A pill that floats a little above the bottom edge."
        }
    }

    enum Size: String, CaseIterable, Identifiable {
        case small, medium, large
        var id: String { rawValue }
        var title: String { rawValue.capitalized }
        /// Icon size in points.
        var icon: CGFloat { self == .small ? 40 : self == .medium ? 48 : 56 }
    }

    /// Nook's dock is on screen.
    @Published var enabled: Bool { didSet { d.set(enabled, forKey: "dock.enabled") } }
    /// The macOS Dock is hidden while Nook's dock is on.
    @Published var hideSystemDock: Bool { didSet { d.set(hideSystemDock, forKey: "dock.hideSystemDock") } }
    @Published var show: Show { didSet { d.set(show.rawValue, forKey: "dock.show") } }
    @Published var shape: Shape { didSet { d.set(shape.rawValue, forKey: "dock.shape") } }
    @Published var size: Size { didSet { d.set(size.rawValue, forKey: "dock.size") } }
    /// Icons grow under the pointer.
    @Published var magnify: Bool { didSet { d.set(magnify, forKey: "dock.magnify") } }
    /// The notch's accent glow along the dock's edge (the Brim), moving as the notch's does.
    @Published var glow: Bool { didSet { d.set(glow, forKey: "dock.glow") } }
    /// Mute and deafen buttons beside Discord while it's open.
    @Published var discordVoice: Bool { didSet { d.set(discordVoice, forKey: "dock.discordVoice") } }
    /// Use the notch's style and glass slider. Off gives the dock a slider of its own.
    @Published var matchNotch: Bool { didSet { d.set(matchNotch, forKey: "dock.matchNotch") } }
    @Published var style: NotchSettings.Style { didSet { d.set(style.rawValue, forKey: "dock.style") } }
    @Published var glassOpacity: Double { didSet { d.set(glassOpacity, forKey: "dock.glassOpacity") } }
    /// Apps kept in the dock, by path, in order.
    @Published var pins: [String] { didSet { d.set(pins, forKey: "dock.pins") } }

    private init() {
        d.register(defaults: [
            "dock.enabled": false,
            "dock.hideSystemDock": false,
            "dock.magnify": true,
            "dock.glow": true,
            "dock.matchNotch": true,
            "dock.discordVoice": true,
        ])
        enabled = d.bool(forKey: "dock.enabled")
        hideSystemDock = d.bool(forKey: "dock.hideSystemDock")
        show = Show(rawValue: d.string(forKey: "dock.show") ?? "") ?? .atBottom
        shape = Shape(rawValue: d.string(forKey: "dock.shape") ?? "") ?? .attached
        size = Size(rawValue: d.string(forKey: "dock.size") ?? "") ?? .medium
        magnify = d.bool(forKey: "dock.magnify")
        glow = d.bool(forKey: "dock.glow")
        matchNotch = d.bool(forKey: "dock.matchNotch")
        discordVoice = d.bool(forKey: "dock.discordVoice")
        style = NotchSettings.Style(rawValue: d.string(forKey: "dock.style") ?? "") ?? .glass
        glassOpacity = d.object(forKey: "dock.glassOpacity") == nil ? 0.75 : min(1, max(0, d.double(forKey: "dock.glassOpacity")))
        pins = d.stringArray(forKey: "dock.pins") ?? []
        if d.object(forKey: "dock.pins") == nil { pins = Self.systemDockApps() }
    }

    /// The look in use: the notch's, or the dock's own.
    var effectiveStyle: NotchSettings.Style { matchNotch ? NotchSettings.shared.style : style }
    var effectiveOpacity: Double { matchNotch ? NotchSettings.shared.glassOpacity : glassOpacity }

    /// Starts the kept apps over from the ones in the macOS Dock.
    func copySystemDock() { pins = Self.systemDockApps() }

    /// The apps kept in the macOS Dock, in its order, read from its own settings.
    static func systemDockApps() -> [String] {
        guard let apps = CFPreferencesCopyAppValue("persistent-apps" as CFString, "com.apple.dock" as CFString)
                as? [[String: Any]] else { return defaultApps() }
        let paths: [String] = apps.compactMap { tile in
            guard let data = tile["tile-data"] as? [String: Any],
                  let file = data["file-data"] as? [String: Any],
                  let s = file["_CFURLString"] as? String else { return nil }
            let url = s.hasPrefix("file://") ? URL(string: s) : URL(fileURLWithPath: s)
            guard let path = url?.path, FileManager.default.fileExists(atPath: path) else { return nil }
            return path
        }
        // The macOS Dock always shows Finder first without listing it, so put it first here too.
        let finder = "/System/Library/CoreServices/Finder.app"
        return paths.isEmpty ? defaultApps() : [finder] + paths.filter { $0 != finder }
    }

    private static func defaultApps() -> [String] {
        ["/System/Library/CoreServices/Finder.app", "/System/Applications/Safari.app", "/Applications/Safari.app",
         "/System/Applications/Messages.app", "/System/Applications/Notes.app", "/System/Applications/System Settings.app"]
            .filter { FileManager.default.fileExists(atPath: $0) }
    }
}
