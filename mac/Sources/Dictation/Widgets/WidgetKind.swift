import CoreGraphics

/// Every widget Nook can show. The kind knows its name, icon and size; it
/// knows nothing about where it's shown, so a widget can live on Nook's
/// Home board today and in a dock later (see `WidgetHost`).
enum WidgetKind: String, CaseIterable, Identifiable, Codable {
    case music, meeting, battery
    case timer, todos, note, mirror
    case capture, calendar, worldClock, weather
    case messages, discord
    case tray, dictation
    case focusLog
    case song

    var id: String { rawValue }

    var title: String {
        switch self {
        case .music: return "Music"
        case .meeting: return "Next meeting"
        case .battery: return "Battery"
        case .timer: return "Timer and focus"
        case .todos: return "To-dos"
        case .note: return "Note"
        case .mirror: return "Mirror"
        case .capture: return "Quick capture"
        case .calendar: return "Calendar"
        case .worldClock: return "World clock"
        case .weather: return "Weather"
        case .messages: return "Messages"
        case .discord: return "Discord"
        case .tray: return "Tray"
        case .dictation: return "Dictation"
        case .focusLog: return "Focus log"
        case .song: return "Name that song"
        }
    }

    var icon: String {
        switch self {
        case .music: return "music.note"
        case .meeting: return "calendar.badge.clock"
        case .battery: return "battery.75"
        case .timer: return "timer"
        case .todos: return "checklist"
        case .note: return "note.text"
        case .mirror: return "person.crop.square"
        case .capture: return "square.and.pencil"
        case .calendar: return "calendar"
        case .worldClock: return "globe"
        case .weather: return "cloud.sun.fill"
        case .messages: return "message.fill"
        case .discord: return "bubble.left.and.bubble.right.fill"
        case .tray: return "tray.full.fill"
        case .dictation: return "mic.fill"
        case .focusLog: return "brain.head.profile"
        case .song: return "waveform.and.magnifyingglass"
        }
    }

    /// One line for Settings: what it does, and anything it needs from you.
    var blurb: String {
        switch self {
        case .music: return "What's playing, with play, pause and skip."
        case .meeting: return "Your next meeting, with a Join button. Reads this Mac's calendars."
        case .battery: return "Charge, and whether it's charging."
        case .timer: return "Quick timers and focus sessions."
        case .todos: return "A short to-do list."
        case .note: return "One note, always at hand."
        case .mirror: return "Your camera, only while you click it."
        case .capture: return "Type a line and send it to Obsidian or Apple Notes."
        case .calendar: return "This month, with dots for your events if you like."
        case .worldClock: return "The time in up to four cities. Works offline."
        case .weather: return "Uses the internet: checks every 30 minutes while it's on the board."
        case .messages: return "New iMessages, with replies. Needs Full Disk Access."
        case .discord: return "Unread count, mute and deafen, and opens Discord."
        case .tray: return "Files and clipboard. While it's on Home, the Tray tab hides."
        case .dictation: return "Dictate and copy your last text. While it's on Home, the Dictation tab hides."
        case .focusLog: return "Today's focus time, and what you did in each round."
        case .song: return "Names the song playing around you, with a shortcut you make once. Listens only when you tap."
        }
    }

    /// The notch tab this widget stands in for, which hides while the widget is on Home.
    var replacesTab: NotchModel.Tab? {
        switch self {
        case .tray: return .tray
        case .dictation: return .dictation
        default: return nil
        }
    }
}

/// How big a widget is on the board. Medium is the size it was made for.
enum WidgetSize: String, CaseIterable, Identifiable {
    case small, medium, large
    var id: String { rawValue }
    var title: String {
        switch self {
        case .small: return "Small"
        case .medium: return "Medium"
        case .large: return "Large"
        }
    }
    var letter: String { String(title.prefix(1)) }
    var factor: CGFloat {
        switch self {
        case .small: return 0.8
        case .medium: return 1
        case .large: return 1.3
        }
    }
    var next: WidgetSize {
        switch self {
        case .small: return .medium
        case .medium: return .large
        case .large: return .small
        }
    }

    static func of(_ kind: WidgetKind) -> WidgetSize {
        FeatureSettings.shared.widgetSizes[kind.rawValue].flatMap(WidgetSize.init(rawValue:)) ?? .medium
    }

    static func set(_ size: WidgetSize, for kind: WidgetKind) {
        FeatureSettings.shared.widgetSizes[kind.rawValue] = size == .medium ? nil : size.rawValue
    }
}

/// Where a widget is shown. Each place sets the widget's size; the widget's
/// own view fills whatever size it gets.
enum WidgetHost {
    case notch
    case dock

    /// The widget's width at the size picked for it. Never narrower than its content
    /// needs, so a small widget doesn't spill into the one beside it.
    func width(_ kind: WidgetKind) -> CGFloat {
        guard self == .notch else { return baseWidth(kind) }
        return max(minWidth(kind), (baseWidth(kind) * WidgetSize.of(kind).factor).rounded())
    }

    private func minWidth(_ kind: WidgetKind) -> CGFloat {
        switch kind {
        case .music: return 272
        case .tray: return 360
        case .messages: return 220
        case .discord: return 156
        default: return 120
        }
    }

    private func baseWidth(_ kind: WidgetKind) -> CGFloat {
        switch self {
        case .notch:
            switch kind {
            case .music: return 296
            case .meeting, .calendar, .timer: return 200
            case .todos, .note, .capture: return 220
            case .messages: return 260
            case .worldClock: return 180
            case .weather: return 160
            case .battery: return 148
            case .discord: return 172
            case .mirror: return 128
            case .tray: return 420
            case .dictation: return 240
            case .focusLog: return 240
            case .song: return 230
            }
        case .dock:
            return 160
        }
    }

    var gap: CGFloat { 12 }
}
