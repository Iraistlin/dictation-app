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
        case .discord: return "Unread count, and opens Discord."
        case .tray: return "Files and clipboard. While it's on Home, the Tray tab hides."
        case .dictation: return "Dictate and copy your last text. While it's on Home, the Dictation tab hides."
        case .focusLog: return "Today's focus time, and what you did in each round."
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

/// Where a widget is shown. Each place sets the widget's size; the widget's
/// own view fills whatever size it gets.
enum WidgetHost {
    case notch
    case dock

    func width(_ kind: WidgetKind) -> CGFloat {
        switch self {
        case .notch:
            switch kind {
            case .music: return 296
            case .meeting, .calendar, .timer: return 200
            case .todos, .note, .capture: return 220
            case .messages: return 260
            case .worldClock: return 180
            case .weather: return 160
            case .battery, .discord: return 148
            case .mirror: return 128
            case .tray: return 420
            case .dictation: return 240
            case .focusLog: return 240
            }
        case .dock:
            return 160
        }
    }

    var gap: CGFloat { 12 }
}
