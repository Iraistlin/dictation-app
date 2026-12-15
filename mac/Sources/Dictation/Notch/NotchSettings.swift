import AppKit
import Combine
import SwiftUI

/// The notch's own settings. Dictation's settings stay in AppSettings.
/// Each choice is a short list of presets rather than a slider, so one tap does it.
final class NotchSettings: ObservableObject {
    static let shared = NotchSettings()
    private let d = UserDefaults.standard

    /// How the closed notch answers the pointer.
    enum OpenStyle: String, CaseIterable, Identifiable {
        /// Grows a little with a tap on the trackpad; a click opens it.
        case peek
        /// Grows a little, then opens on its own after the open delay.
        case hover
        var id: String { rawValue }
        var title: String { self == .peek ? "Grow, then click" : "Open on hover" }
        var detail: String {
            self == .peek
                ? "The notch grows a little with a tap on the trackpad. Click it, or a widget beside it, to open."
                : "The notch grows a little, then opens by itself."
        }
    }

    enum OpenDelay: String, CaseIterable, Identifiable {
        case instant, short, relaxed
        var id: String { rawValue }
        var title: String { rawValue.capitalized }
        var seconds: Double {
            switch self {
            case .instant: return 0.05
            case .short: return 0.25
            case .relaxed: return 0.5
            }
        }
    }

    /// What one side of the closed notch shows. Each is event-driven or ticks
    /// at most once a minute, so the closed notch never polls.
    enum Ear: String, CaseIterable, Identifiable {
        case time, date, battery, music, meeting, timer, none
        var id: String { rawValue }
        var title: String {
            switch self {
            case .time: return "Time"
            case .date: return "Date"
            case .battery: return "Battery"
            case .music: return "Now playing"
            case .meeting: return "Next meeting"
            case .timer: return "Timer"
            case .none: return "Nothing"
            }
        }
        var icon: String {
            switch self {
            case .time: return "clock"
            case .date: return "calendar"
            case .battery: return "battery.75"
            case .music: return "music.note"
            case .meeting: return "person.2"
            case .timer: return "timer"
            case .none: return "circle.dashed"
            }
        }
    }

    /// How long a focus session and its break run, in minutes.
    enum FocusLength: String, CaseIterable, Identifiable {
        case short, long
        var id: String { rawValue }
        var work: Int { self == .short ? 25 : 50 }
        var rest: Int { self == .short ? 5 : 10 }
        var title: String { "\(work) + \(rest) min" }
    }

    /// How the open notch is drawn. The closed notch stays black so it melts into the camera housing.
    enum Style: String, CaseIterable, Identifiable {
        case black, glass
        var id: String { rawValue }
        var title: String { self == .black ? "Black" : "Liquid Glass" }
        var detail: String {
            self == .black
                ? "Solid black, like the notch itself."
                : SystemStatus.macOSMajor >= 26
                    ? "See-through glass that picks up what's behind it."
                    : "Frosted glass. Liquid Glass itself needs macOS 26."
        }
    }

    /// How music shows beside the closed notch.
    enum MusicSides: String, CaseIterable, Identifiable {
        /// Cover art on the left, bars on the right, for as long as it plays.
        case takeOver
        /// A small cover beside the left side and bars beside the right; your sides stay.
        case share
        /// Cover and bars for a few seconds when a song starts, then your sides come back.
        case brief
        var id: String { rawValue }
        var title: String {
            switch self {
            case .takeOver: return "Take over"
            case .share: return "Share"
            case .brief: return "When a song starts"
            }
        }
        var detail: String {
            switch self {
            case .takeOver: return "Cover art and bars fill both sides while music plays."
            case .share: return "A small cover and bars sit beside your sides, so the time and battery stay."
            case .brief: return "Cover art and bars show for a few seconds when a song starts, then your sides come back."
            }
        }
    }

    /// Gentle animations in the closed notch. Core Animation draws every one of them,
    /// so Nook itself stays asleep.
    enum Motion: String, CaseIterable, Identifiable {
        case off, breathe, pulse, shimmer, bars
        var id: String { rawValue }
        var title: String {
            switch self {
            case .off: return "Off"
            case .breathe: return "Breathe"
            case .pulse: return "Pulse"
            case .shimmer: return "Shimmer"
            case .bars: return "Music only"
            }
        }
        var detail: String {
            switch self {
            case .off: return "The notch stays still."
            case .breathe: return "A soft glow under the notch fades in and out."
            case .pulse: return "A short glow every few seconds, still in between."
            case .shimmer: return "A thin light slides along under the notch now and then."
            case .bars: return "No glow; only the music bars move while a song plays."
            }
        }
        /// Whether a glow sits under the notch.
        var glows: Bool { self == .breathe || self == .pulse || self == .shimmer }
    }

    /// How bright the glow under the notch is, for Breathe, Pulse and Shimmer.
    enum GlowStrength: String, CaseIterable, Identifiable {
        case subtle, normal, bold
        var id: String { rawValue }
        var title: String {
            switch self {
            case .subtle: return "Subtle"
            case .normal: return "Clear"
            case .bold: return "Bold"
            }
        }
        /// How far the light spreads below the notch, in points.
        var radius: CGFloat {
            switch self {
            case .subtle: return 9
            case .normal: return 15
            case .bold: return 22
            }
        }
        /// How strong the light washing down from the edge starts out.
        var spill: CGFloat {
            switch self {
            case .subtle: return 0.35
            case .normal: return 0.6
            case .bold: return 0.85
            }
        }
        /// How strong the light's core is.
        var core: CGFloat {
            switch self {
            case .subtle: return 0.6
            case .normal: return 0.9
            case .bold: return 1
            }
        }
        /// How thick the bright line along the edge is.
        var rim: CGFloat {
            switch self {
            case .subtle: return 1.5
            case .normal: return 2
            case .bold: return 3
            }
        }
    }

    /// How firm the trackpad tap is when the notch grows.
    enum HapticStrength: String, CaseIterable, Identifiable {
        case light, medium, strong
        var id: String { rawValue }
        var title: String { rawValue.capitalized }
    }

    enum StayOpen: String, CaseIterable, Identifiable {
        case brief, longer
        var id: String { rawValue }
        var title: String { rawValue.capitalized }
        var seconds: Double { self == .brief ? 0.35 : 1.2 }
    }

    enum Accent: String, CaseIterable, Identifiable {
        case violet, blue, teal, green, yellow, orange, red, pink, graphite, system, custom
        var id: String { rawValue }
        var title: String {
            switch self {
            case .system: return "Match macOS"
            case .custom: return "Custom"
            default: return rawValue.capitalized
            }
        }
        /// The color you picked for Custom. NotchSettings keeps it in step.
        static var customColor = Color(red: 0.55, green: 0.47, blue: 1.0)
        /// Softer tones that read well on the black and glass notch.
        var color: Color {
            switch self {
            case .violet: return Color(red: 0.55, green: 0.47, blue: 1.0)
            case .blue: return Color(red: 0.35, green: 0.6, blue: 1.0)
            case .teal: return Color(red: 0.24, green: 0.78, blue: 0.8)
            case .green: return Color(red: 0.36, green: 0.82, blue: 0.5)
            case .yellow: return Color(red: 1.0, green: 0.8, blue: 0.3)
            case .orange: return Color(red: 1.0, green: 0.6, blue: 0.3)
            case .red: return Color(red: 1.0, green: 0.42, blue: 0.42)
            case .pink: return Color(red: 1.0, green: 0.5, blue: 0.76)
            case .graphite: return Color(white: 0.78)
            case .system: return Color(nsColor: .controlAccentColor)
            case .custom: return Self.customColor
            }
        }
    }

    /// The notch is the app: its panel replaces the menu bar icon and the Dictation window.
    /// Off brings back the old menu bar app (a fallback, not shown in Settings).
    let useNotch: Bool
    @Published var openStyle: OpenStyle { didSet { d.set(openStyle.rawValue, forKey: "notch.openStyle") } }
    @Published var openDelay: OpenDelay { didSet { d.set(openDelay.rawValue, forKey: "notch.openDelay") } }
    @Published var stayOpen: StayOpen { didSet { d.set(stayOpen.rawValue, forKey: "notch.stayOpen") } }
    @Published var haptics: Bool { didSet { d.set(haptics, forKey: "notch.haptics") } }
    @Published var hapticStrength: HapticStrength { didSet { d.set(hapticStrength.rawValue, forKey: "notch.hapticStrength") } }
    @Published var style: Style { didSet { d.set(style.rawValue, forKey: "notch.style") } }
    /// How solid Liquid Glass looks, 0 to 1. 1 is the glass as it was in build 67;
    /// lower lets more of what's behind show through.
    @Published var glassOpacity: Double { didSet { d.set(glassOpacity, forKey: "notch.glassOpacity") } }
    @Published var accent: Accent { didSet { d.set(accent.rawValue, forKey: "notch.accent") } }
    /// The color behind the Custom accent.
    @Published var customAccent: Color {
        didSet {
            Accent.customColor = customAccent
            d.set(Accent.encode(customAccent), forKey: "notch.customAccent")
        }
    }
    /// Every tab in the order you arranged them. Settings is always last.
    @Published var order: [NotchModel.Tab] { didSet { d.set(order.map(\.rawValue), forKey: "notch.tabOrder") } }
    /// Tabs you turned off. Settings can't be turned off.
    @Published var hidden: Set<NotchModel.Tab> { didSet { d.set(hidden.map(\.rawValue), forKey: "notch.tabsHidden") } }
    /// Open on the tab you last used, or always on this one.
    @Published var openTo: NotchModel.Tab? { didSet { d.set(openTo?.rawValue ?? "", forKey: "notch.openTo") } }
    /// Where the listening pill shows while you dictate.
    enum DictationPlace: String, CaseIterable, Identifiable {
        case pointer, notch, bottom
        var id: String { rawValue }
        var title: String {
            switch self {
            case .pointer: return "By the pointer"
            case .notch: return "In the notch"
            case .bottom: return "Bottom"
            }
        }
        var detail: String {
            switch self {
            case .pointer: return "A small pill just under the mouse pointer, with your words as you say them."
            case .notch: return "The notch shows a dot, the waveform and a line of your words."
            case .bottom: return "A small pill near the bottom of the screen."
            }
        }
    }
    @Published var dictationPlace: DictationPlace { didSet { d.set(dictationPlace.rawValue, forKey: "notch.dictationPlace") } }
    /// Dictation shows in the notch itself.
    var dictationInNotch: Bool { dictationPlace == .notch }
    /// Clock in 24-hour time.
    @Published var clock24: Bool { didSet { d.set(clock24, forKey: "notch.clock24") } }
    @Published var showBatteryPercent: Bool { didSet { d.set(showBatteryPercent, forKey: "notch.batteryPercent") } }
    @Published var showWiFi: Bool { didSet { d.set(showWiFi, forKey: "notch.wifi") } }
    @Published var showVolume: Bool { didSet { d.set(showVolume, forKey: "notch.volume") } }
    @Published var showBluetooth: Bool { didSet { d.set(showBluetooth, forKey: "notch.bluetooth") } }
    /// Music playing shows beside the notch while it's closed.
    @Published var liveActivities: Bool { didSet { d.set(liveActivities, forKey: "notch.live") } }
    /// Small animations while the notch is closed: dancing music bars and a soft glow. Off keeps it still.
    @Published var motion: Motion { didSet { d.set(motion.rawValue, forKey: "notch.motion") } }
    @Published var glowStrength: GlowStrength { didSet { d.set(glowStrength.rawValue, forKey: "notch.glowStrength") } }
    /// Any gentle animation is on (music bars move).
    var idleAnimations: Bool { motion != .off }
    @Published var musicSides: MusicSides { didSet { d.set(musicSides.rawValue, forKey: "notch.musicSides") } }
    /// Clipboard history in the Tray.
    @Published var clipboardOn: Bool { didSet { d.set(clipboardOn, forKey: "notch.clipboard") } }
    /// How many copies the clipboard history keeps.
    @Published var clipboardKeep: Int { didSet { d.set(clipboardKeep, forKey: "notch.clipboardKeep") } }
    /// Files leave the tray after this many days; 0 keeps them.
    @Published var trayDays: Int { didSet { d.set(trayDays, forKey: "notch.trayDays") } }
    /// What the two sides of the closed notch show.
    @Published var leftEar: Ear { didSet { d.set(leftEar.rawValue, forKey: "notch.leftEar") } }
    @Published var rightEar: Ear { didSet { d.set(rightEar.rawValue, forKey: "notch.rightEar") } }
    /// Show the sides even while the menu bar is showing (off: only when it's hidden, so nothing shows twice).
    @Published var sidesAlways: Bool { didSet { d.set(sidesAlways, forKey: "notch.sidesAlways") } }
    /// A running timer takes over both sides.
    @Published var timerLive: Bool { didSet { d.set(timerLive, forKey: "notch.timerLive") } }
    /// A sound when a timer or focus session ends.
    @Published var timerSound: Bool { didSet { d.set(timerSound, forKey: "notch.timerSound") } }
    @Published var focusLength: FocusLength { didSet { d.set(focusLength.rawValue, forKey: "notch.focusLength") } }
    /// The mirror on Tools (the camera runs only after a click, and stops when you leave).
    @Published var showMirror: Bool { didSet { d.set(showMirror, forKey: "notch.mirror") } }
    /// Now playing on Home.
    @Published var showMusic: Bool { didSet { d.set(showMusic, forKey: "notch.music") } }
    /// Next meeting on Home (asks for Calendar access the first time).
    @Published var showCalendar: Bool { didSet { d.set(showCalendar, forKey: "notch.calendar") } }
    /// Battery notice in the closed notch at this level; 0 is off.
    @Published var batteryAlert: Int { didSet { d.set(batteryAlert, forKey: "notch.batteryAlert") } }
    /// macOS's own "hide the menu bar" setting, read fresh, so a change made in
    /// System Settings shows here too.
    @Published private(set) var menuBarHidden = MenuBarHider.isHidden

    private init() {
        d.register(defaults: [
            "notch.use": true,
            "notch.haptics": true,
            "notch.clock24": false,
            "notch.batteryPercent": true,
            "notch.wifi": true,
            "notch.volume": true,
            "notch.bluetooth": true,
            "notch.music": true,
            "notch.live": true,
            "notch.idleAnimations": false,
            "notch.clipboard": true,
            "notch.clipboardKeep": 200,
            "notch.trayDays": 7,
            "notch.timerSound": true,
            "notch.timerLive": true,
            "notch.mirror": true,
            "notch.calendar": false,
            "notch.batteryAlert": 20,
        ])
        useNotch = d.bool(forKey: "notch.use")
        // Everyone starts on the new grow-then-click style; open on hover is one tap away in Settings.
        openStyle = OpenStyle(rawValue: d.string(forKey: "notch.openStyle") ?? "") ?? .peek
        openDelay = OpenDelay(rawValue: d.string(forKey: "notch.openDelay") ?? "") ?? .short
        stayOpen = StayOpen(rawValue: d.string(forKey: "notch.stayOpen") ?? "") ?? .brief
        haptics = d.bool(forKey: "notch.haptics")
        hapticStrength = HapticStrength(rawValue: d.string(forKey: "notch.hapticStrength") ?? "") ?? .medium
        style = Style(rawValue: d.string(forKey: "notch.style") ?? "") ?? .black
        glassOpacity = d.object(forKey: "notch.glassOpacity") == nil ? 0.75 : min(1, max(0, d.double(forKey: "notch.glassOpacity")))
        accent = Accent(rawValue: d.string(forKey: "notch.accent") ?? "") ?? .violet
        let custom = Accent.decode(d.string(forKey: "notch.customAccent")) ?? Accent.violet.color
        customAccent = custom
        Accent.customColor = custom
        order = Self.normalized((d.stringArray(forKey: "notch.tabOrder") ?? []).compactMap(NotchModel.Tab.init(rawValue:)))
        hidden = Set((d.stringArray(forKey: "notch.tabsHidden") ?? []).compactMap(NotchModel.Tab.init(rawValue:))).subtracting([.settings])
        openTo = NotchModel.Tab(rawValue: d.string(forKey: "notch.openTo") ?? "")
        // Build 64 replaced the notch-or-bottom switch; everyone starts by the pointer.
        dictationPlace = DictationPlace(rawValue: d.string(forKey: "notch.dictationPlace") ?? "") ?? .pointer
        clock24 = d.bool(forKey: "notch.clock24")
        showBatteryPercent = d.bool(forKey: "notch.batteryPercent")
        showWiFi = d.bool(forKey: "notch.wifi")
        showVolume = d.bool(forKey: "notch.volume")
        showBluetooth = d.bool(forKey: "notch.bluetooth")
        showMusic = d.bool(forKey: "notch.music")
        liveActivities = d.bool(forKey: "notch.live")
        // Build 54 had one switch; on there becomes Breathe.
        motion = Motion(rawValue: d.string(forKey: "notch.motion") ?? "")
            ?? (d.bool(forKey: "notch.idleAnimations") ? .breathe : .off)
        glowStrength = GlowStrength(rawValue: d.string(forKey: "notch.glowStrength") ?? "") ?? .normal
        musicSides = MusicSides(rawValue: d.string(forKey: "notch.musicSides") ?? "") ?? .takeOver
        clipboardOn = d.bool(forKey: "notch.clipboard")
        clipboardKeep = d.integer(forKey: "notch.clipboardKeep")
        trayDays = d.integer(forKey: "notch.trayDays")
        timerSound = d.bool(forKey: "notch.timerSound")
        leftEar = Ear(rawValue: d.string(forKey: "notch.leftEar") ?? "") ?? .time
        rightEar = Ear(rawValue: d.string(forKey: "notch.rightEar") ?? "") ?? .battery
        sidesAlways = d.bool(forKey: "notch.sidesAlways")
        timerLive = d.bool(forKey: "notch.timerLive")
        focusLength = FocusLength(rawValue: d.string(forKey: "notch.focusLength") ?? "") ?? .short
        showMirror = d.bool(forKey: "notch.mirror")
        showCalendar = d.bool(forKey: "notch.calendar")
        batteryAlert = d.integer(forKey: "notch.batteryAlert")
        DistributedNotificationCenter.default().addObserver(
            forName: MenuBarHider.changed, object: nil, queue: .main
        ) { [weak self] _ in self?.menuBarHidden = MenuBarHider.isHidden }
    }

    /// Every tab once, Settings last. A tab added in a later build joins in its usual place.
    static func normalized(_ saved: [NotchModel.Tab]) -> [NotchModel.Tab] {
        var list: [NotchModel.Tab] = []
        for t in saved where t != .settings && !list.contains(t) { list.append(t) }
        for (i, t) in NotchModel.Tab.allCases.enumerated() where t != .settings && !list.contains(t) {
            list.insert(t, at: min(i, list.count))
        }
        return list + [.settings]
    }

    /// The tabs on show, in order.
    var tabs: [NotchModel.Tab] { order.filter { isShown($0) } }

    func isShown(_ t: NotchModel.Tab) -> Bool { !hidden.contains(t) && !onHome(t) }

    func setShown(_ t: NotchModel.Tab, _ on: Bool) {
        guard t != .settings else { return }
        if on { hidden.remove(t) } else { hidden.insert(t) }
        if openTo == t && !on { openTo = nil }
    }

    func move(_ t: NotchModel.Tab, by step: Int) {
        guard let i = order.firstIndex(of: t), t != .settings else { return }
        let j = i + step
        guard j >= 0, j < order.count - 1 else { return }
        order.swapAt(i, j)
    }

    /// For pictures of the app: draw it as if the menu bar were hidden, without touching the real setting.
    func previewMenuBarHidden(_ on: Bool) { menuBarHidden = on }

    /// Turns macOS's menu bar auto-hide on or off. Only ever called from the switch in Settings.
    func setMenuBarHidden(_ on: Bool) {
        MenuBarHider.set(on)
        menuBarHidden = MenuBarHider.isHidden
    }

    /// A tap on a Force Touch trackpad, if haptics are on.
    func tap() {
        guard haptics else { return }
        Haptics.tap(hapticStrength)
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

extension NotchSettings.Accent {
    /// Saves a color as "r,g,b" in sRGB, the way UserDefaults can keep it.
    static func encode(_ c: Color) -> String {
        let n = NSColor(c).usingColorSpace(.sRGB) ?? .systemPurple
        return String(format: "%.4f,%.4f,%.4f", n.redComponent, n.greenComponent, n.blueComponent)
    }

    static func decode(_ s: String?) -> Color? {
        guard let parts = s?.split(separator: ",").compactMap({ Double($0) }), parts.count == 3 else { return nil }
        return Color(.sRGB, red: parts[0], green: parts[1], blue: parts[2])
    }
}
