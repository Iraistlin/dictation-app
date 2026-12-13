import AppKit
import Combine

/// The notch's own settings. Dictation's settings stay in AppSettings.
final class NotchSettings: ObservableObject {
    static let shared = NotchSettings()
    private let d = UserDefaults.standard

    /// The notch is the app: its panel replaces the menu bar icon and the Dictation window.
    /// Off brings back the old menu bar app (a fallback, not shown in Settings).
    let useNotch: Bool
    /// Open the notch when the pointer reaches it, not only on a click.
    @Published var openOnHover: Bool { didSet { d.set(openOnHover, forKey: "notch.openOnHover") } }
    /// Show dictation in the notch. Off uses the floating pill at the bottom of the screen.
    @Published var dictationInNotch: Bool { didSet { d.set(dictationInNotch, forKey: "notch.dictation") } }
    /// macOS's own "hide the menu bar" setting, read fresh, so a change made in
    /// System Settings shows here too.
    @Published private(set) var menuBarHidden = MenuBarHider.isHidden

    private init() {
        d.register(defaults: [
            "notch.use": true,
            "notch.openOnHover": true,
            "notch.dictation": true,
        ])
        useNotch = d.bool(forKey: "notch.use")
        openOnHover = d.bool(forKey: "notch.openOnHover")
        dictationInNotch = d.bool(forKey: "notch.dictation")
        DistributedNotificationCenter.default().addObserver(
            forName: MenuBarHider.changed, object: nil, queue: .main
        ) { [weak self] _ in self?.menuBarHidden = MenuBarHider.isHidden }
    }

    /// Turns macOS's menu bar auto-hide on or off. Only ever called from the switch in Settings.
    func setMenuBarHidden(_ on: Bool) {
        MenuBarHider.set(on)
        menuBarHidden = MenuBarHider.isHidden
    }
}

/// macOS's "Automatically hide and show the menu bar", the same setting as in
/// System Settings > Control Center. macOS can only hide the whole bar, so the
/// notch shows the time and battery while it's hidden.
enum MenuBarHider {
    static let changed = Notification.Name("AppleInterfaceMenuBarHidingChangedNotification")
    private static let key = "_HIHideMenuBar" as CFString

    static var isHidden: Bool {
        CFPreferencesCopyValue(key, kCFPreferencesAnyApplication, kCFPreferencesCurrentUser, kCFPreferencesAnyHost) as? Bool ?? false
    }

    static func set(_ on: Bool) {
        CFPreferencesSetValue(key, on as CFBoolean, kCFPreferencesAnyApplication, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
        CFPreferencesSynchronize(kCFPreferencesAnyApplication, kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
        DistributedNotificationCenter.default().postNotificationName(changed, object: nil, userInfo: nil, deliverImmediately: true)
    }

    /// The System Settings page with the same switch, in case macOS ignores ours.
    static func openSystemSettings() {
        if let u = URL(string: "x-apple.systempreferences:com.apple.ControlCenter-Settings.extension") {
            NSWorkspace.shared.open(u)
        }
    }
}
