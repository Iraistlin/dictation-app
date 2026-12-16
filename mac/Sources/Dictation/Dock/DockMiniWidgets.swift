import AppKit
import SwiftUI

extension WidgetKind {
    /// How many app icons' room the widget takes in the dock. Widgets with something to say
    /// get room to say it; the rest stay one icon wide.
    var dockUnits: Int {
        switch self {
        case .music: return 4
        case .meeting, .todos, .note, .messages: return 3
        case .battery, .timer, .calendar, .worldClock, .weather, .discord, .focusLog: return 2
        case .mirror, .capture, .tray, .dictation: return 1
        }
    }
}

extension DockView {
    /// The width of something `units` icons wide, with the gaps between them.
    static func unitWidth(_ units: Int, _ side: CGFloat) -> CGFloat {
        side * CGFloat(units) + gap * CGFloat(max(units - 1, 0))
    }
}

/// A widget shrunk to the dock's height: the same live details as on Home, in one row.
/// Each reads the source its Home widget already reads, so it adds no new timers or polling
/// (weather keeps its 30-minute check, the clock redraws once a minute).
struct DockMini: View {
    let kind: WidgetKind
    let side: CGFloat
    let accent: Color

    var body: some View {
        switch kind {
        case .music: MiniMusic(side: side, accent: accent)
        case .meeting: MiniMeeting(side: side, accent: accent)
        case .battery: MiniBattery(side: side, accent: accent)
        case .timer: MiniTimer(side: side, accent: accent)
        case .todos: MiniTodos(side: side, accent: accent)
        case .note: MiniNote(side: side, accent: accent)
        case .calendar: MiniCalendar(side: side, accent: accent)
        case .worldClock: MiniClock(side: side, accent: accent)
        case .weather: MiniWeather(side: side, accent: accent)
        case .messages: MiniMessages(side: side, accent: accent)
        case .discord: MiniDiscord(side: side, accent: accent)
        case .focusLog: MiniFocusLog(side: side, accent: accent)
        default: MiniIcon(icon: kind.icon, side: side, accent: accent)
        }
    }
}

// MARK: The widgets

private struct MiniMusic: View {
    @ObservedObject var music = NowPlaying.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        HStack(spacing: 0) {
            MiniRow(side: side, label: music.track == nil ? "Music" : (music.isPlaying ? "Now playing" : "Paused"),
                    value: Text(music.track?.title ?? "Nothing playing"),
                    detail: music.track.map { Text($0.artist) }) {
                if let art = music.artwork {
                    Image(nsImage: art).resizable().scaledToFill()
                        .clipShape(RoundedRectangle(cornerRadius: side * 0.1, style: .continuous))
                } else {
                    MiniBadge(icon: "music.note", accent: accent)
                }
            }
            if music.track != nil {
                Button { music.send(.toggle) } label: {
                    Image(systemName: music.isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: side * 0.22, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: side * 0.48, height: side * 0.48)
                        .background(Circle().fill(Color.white.opacity(0.12)))
                        .contentShape(Circle())
                }
                .buttonStyle(PressGrow())
                .help(music.isPlaying ? "Pause" : "Play")
                .padding(.trailing, side * 0.14)
            }
        }
    }
}

private struct MiniMeeting: View {
    @ObservedObject var meetings = NextMeeting.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            MiniRow(side: side, label: "Next", value: Text(meetings.next?.title ?? "Nothing next"),
                    detail: meetings.next.map { Text(when($0, now: ctx.date)) }) {
                MiniBadge(icon: "calendar.badge.clock", accent: accent)
            }
        }
    }

    private func when(_ m: NextMeeting.Meeting, now: Date) -> String {
        if m.start <= now { return "Now, until " + m.end.formatted(date: .omitted, time: .shortened) }
        let mins = Int(m.start.timeIntervalSince(now) / 60)
        if mins < 60 { return "In \(max(mins, 1)) min" }
        return m.start.formatted(date: .omitted, time: .shortened)
    }
}

private struct MiniBattery: View {
    @ObservedObject var battery = BatteryMonitor.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if let b = battery.state {
            let color: Color = b.charging ? .green : (b.percent <= 20 ? .red : accent)
            MiniRow(side: side, label: b.charging ? "Charging" : "Battery", value: Text("\(b.percent)%"),
                    detail: Text(short(b))) {
                MiniRing(value: Double(b.percent) / 100, icon: b.charging ? "bolt.fill" : "battery.100", color: color)
            }
        } else {
            MiniRow(side: side, label: "Power", value: Text("Mains")) {
                MiniBadge(icon: "powerplug.fill", accent: accent)
            }
        }
    }

    private func short(_ b: BatteryState) -> String {
        guard let m = b.minutesLeft else { return b.onPower ? "On power" : "On battery" }
        return dockMinutes(m) + (b.charging ? " to full" : " left")
    }
}

private struct MiniTimer: View {
    @ObservedObject var timer = NookTimer.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if let end = timer.endsAt, end > Date() {
            MiniRow(side: side, label: timer.kind.title,
                    value: Text(timerInterval: Date()...end, countsDown: true)) {
                MiniBadge(icon: icon, accent: accent)
            }
        } else if let left = timer.pausedLeft {
            MiniRow(side: side, label: "Paused",
                    value: Text(Duration.seconds(left).formatted(.time(pattern: .minuteSecond)))) {
                MiniBadge(icon: "pause.fill", accent: accent)
            }
        } else {
            MiniRow(side: side, label: "Timer", value: Text("Start")) {
                MiniBadge(icon: "timer", accent: accent)
            }
        }
    }

    private var icon: String {
        switch timer.kind {
        case .timer: return "timer"
        case .focus: return "brain.head.profile"
        case .rest: return "cup.and.saucer.fill"
        }
    }
}

private struct MiniTodos: View {
    @ObservedObject var notes = NookNotes.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        let open = notes.todos.filter { !$0.done }
        MiniRow(side: side, label: "To-dos", value: Text(open.isEmpty ? "All done" : "\(open.count) left"),
                detail: open.first.map { Text($0.text) }) {
            MiniBadge(icon: open.isEmpty ? "checkmark" : "checklist", accent: accent)
        }
    }
}

private struct MiniNote: View {
    @ObservedObject var notes = NookNotes.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        let lines = notes.note.split(whereSeparator: \.isNewline).map(String.init)
        MiniRow(side: side, label: "Note", value: Text(lines.first ?? "Empty note"),
                detail: lines.dropFirst().first.map { Text($0) }) {
            MiniBadge(icon: "note.text", accent: accent)
        }
    }
}

/// Today's date like a desk calendar, with the next event beside it.
private struct MiniCalendar: View {
    @ObservedObject var meetings = NextMeeting.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            let d = ctx.date
            MiniRow(side: side, label: d.formatted(.dateTime.weekday(.wide)),
                    value: Text(meetings.next.map { $0.start.formatted(date: .omitted, time: .shortened) } ?? (side >= 30 ? "No events" : "Free")),
                    detail: meetings.next.map { Text($0.title) }) {
                GeometryReader { g in
                    VStack(spacing: 0) {
                        Text(d.formatted(.dateTime.month(.abbreviated)).uppercased())
                            .font(.system(size: g.size.width * 0.24, weight: .bold))
                            .foregroundColor(accent)
                        Text(d.formatted(.dateTime.day()))
                            .font(.system(size: g.size.width * 0.48, weight: .semibold).monospacedDigit())
                            .tracking(-0.5)
                            .foregroundColor(.white)
                    }
                    .frame(width: g.size.width, height: g.size.height)
                    .background(RoundedRectangle(cornerRadius: g.size.width * 0.22, style: .continuous)
                        .fill(Color.white.opacity(0.08)))
                }
            }
        }
    }
}

/// Two cities at once, each with its time; or the time here when none are picked.
private struct MiniClock: View {
    @ObservedObject var settings = WidgetSettings.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            let cities = Array(settings.cities.prefix(side >= 30 ? 2 : 1))
            VStack(alignment: .leading, spacing: side * 0.02) {
                if cities.isEmpty {
                    row("Here", TimeZone.current, ctx.date)
                } else {
                    ForEach(cities) { c in row(c.name, TimeZone(identifier: c.zone) ?? .current, ctx.date) }
                }
            }
            .padding(.horizontal, side * 0.16)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func row(_ name: String, _ zone: TimeZone, _ now: Date) -> some View {
        let style = Date.FormatStyle(timeZone: zone)
            .hour(.defaultDigits(amPM: side >= 40 ? .abbreviated : .omitted)).minute()
        return HStack(spacing: 4) {
            // On a very short dock the city name gives way, so the time is never cut off.
            if side >= 30 {
                Text(side >= 40 ? name : String(name.prefix(3)).uppercased())
                    .font(.system(size: max(7, side * 0.2), weight: .semibold)).foregroundColor(NotchStyle.secondary)
                Spacer(minLength: 2)
            }
            Text(now.formatted(style))
                .font(.system(size: max(9, side * (side >= 30 ? 0.27 : 0.38)), weight: .semibold).monospacedDigit())
                .foregroundColor(.white)
                .layoutPriority(1)
                .frame(maxWidth: side >= 30 ? nil : .infinity)
        }
        .lineLimit(1)
        .minimumScaleFactor(0.7)
    }
}

private struct MiniWeather: View {
    @ObservedObject var weather = WeatherReader.shared
    @ObservedObject var settings = WidgetSettings.shared
    let side: CGFloat
    let accent: Color
    /// The same 30-minute check the Home widget makes.
    private let tick = Timer.publish(every: 30 * 60, on: .main, in: .common).autoconnect()

    var body: some View {
        Group {
            if let r = weather.report {
                MiniRow(side: side, label: settings.place?.name ?? "Weather", value: Text("\(Int(r.temperature.rounded()))°"),
                        detail: Text("H \(Int(r.high.rounded()))  L \(Int(r.low.rounded()))")) {
                    Image(systemName: WeatherReader.symbol(r.code)).symbolRenderingMode(.multicolor)
                        .resizable().scaledToFit()
                }
            } else {
                MiniRow(side: side, label: "Weather", value: Text(settings.place == nil ? "Pick a place" : "Checking")) {
                    MiniBadge(icon: "cloud.sun.fill", accent: accent)
                }
            }
        }
        .onAppear { weather.refreshIfStale() }
        .onReceive(tick) { _ in weather.refreshIfStale() }
    }
}

private struct MiniMessages: View {
    @ObservedObject var reader = MessagesReader.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if reader.access == .needed {
            MiniRow(side: side, label: "Messages", value: Text("Needs access"), detail: Text("Full Disk Access")) {
                MiniBadge(icon: "message.fill", accent: accent, tint: .green)
            }
        } else if let m = reader.recent.first {
            MiniRow(side: side, label: m.date.formatted(date: .omitted, time: .shortened), value: Text(m.from),
                    detail: Text(m.text)) {
                MiniBadge(icon: "message.fill", accent: accent, tint: .green)
            }
        } else {
            MiniRow(side: side, label: "Messages", value: Text("No new")) {
                MiniBadge(icon: "message.fill", accent: accent, tint: .green)
            }
        }
    }
}

/// Discord's unread count, from the red badge the Mac's Dock already keeps for it.
private struct MiniDiscord: View {
    @EnvironmentObject var model: DockModel
    let side: CGFloat
    let accent: Color

    var body: some View {
        let item = (model.pinned + model.others).first { $0.name.localizedCaseInsensitiveContains("Discord") }
        let tint = Color(red: 0.35, green: 0.4, blue: 0.95)
        MiniRow(side: side, label: "Discord", value: Text(value(item)),
                detail: item?.badge.flatMap { $0.isEmpty ? nil : Text("unread") }) {
            MiniBadge(icon: "bubble.left.and.bubble.right.fill", accent: accent, tint: tint)
        }
    }

    private func value(_ item: DockModel.Item?) -> String {
        guard let item, item.running else { return "Not open" }
        guard let b = item.badge else { return "Caught up" }
        return b.isEmpty ? "New" : b
    }
}

private struct MiniFocusLog: View {
    @ObservedObject var log = FocusLog.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        let rounds = log.today.count
        MiniRow(side: side, label: "Focus today", value: Text(dockMinutes(log.todayMinutes)),
                detail: Text(rounds == 1 ? "1 round" : "\(rounds) rounds")) {
            MiniBadge(icon: "brain.head.profile", accent: accent)
        }
    }
}
