import AppKit
import SwiftUI

extension WidgetKind {
    /// How many app icons' room the widget takes in the dock. Widgets with something to show
    /// get room to show it; the rest stay one icon wide.
    var dockUnits: Int {
        switch self {
        case .music: return 4
        case .meeting, .calendar, .todos, .note, .messages: return 3
        case .battery, .timer, .worldClock, .weather, .discord, .focusLog: return 2
        case .mirror, .capture, .tray, .dictation, .song: return 1
        }
    }
}

extension DockView {
    /// The width of something `units` icons wide, with the gaps between them.
    static func unitWidth(_ units: Int, _ side: CGFloat) -> CGFloat {
        side * CGFloat(units) + gap * CGFloat(max(units - 1, 0))
    }
}

/// A widget's preview in the dock: a picture of the thing and its one or two key facts, big
/// enough to read at a glance. Clicking opens the full widget above the dock. Each reads the
/// source its Home widget already reads, so it adds no new polling (weather keeps its
/// 30-minute check, clocks and calendars redraw once a minute, a running timer's ring every
/// few seconds) and nothing moves at rest.
struct DockMini: View {
    let kind: WidgetKind
    let side: CGFloat
    let accent: Color
    /// Redraws every preview in the new theme's art when the theme changes.
    @ObservedObject private var themes = ThemeStore.shared

    var body: some View {
        preview.id(themes.theme)
    }

    @ViewBuilder
    private var preview: some View {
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
        case .tray: MiniTray(side: side, accent: accent)
        case .mirror: MiniMirror(side: side, accent: accent)
        default:
            SymbolTile(icon: kind.icon, tint: accent).frame(width: side * DockLook.visual, height: side * DockLook.visual)
        }
    }
}

/// A square in the date block's style with a small line over a big one.
private struct InfoBlock: View {
    let top: String
    let big: String
    let topColor: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            VStack(spacing: -w * 0.02) {
                Text(top.uppercased())
                    .font(.nook(size: w * 0.19, weight: .bold))
                    .foregroundColor(topColor)
                Text(big)
                    .font(.nook(size: w * 0.4, weight: .semibold).monospacedDigit())
                    .tracking(-0.5)
                    .foregroundColor(NotchStyle.text)
            }
            .lineLimit(1)
            .minimumScaleFactor(0.6)
            .frame(width: w, height: g.size.height)
            .background(RoundedRectangle(cornerRadius: w * DockLook.corner, style: .continuous).fill(DockLook.block))
        }
    }
}

// MARK: The widgets

/// Album art, the song and artist, how far in, and back, play or pause, and next.
private struct MiniMusic: View {
    @ObservedObject var music = NowPlaying.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        let t = music.track
        HStack(spacing: side * 0.2) {
            art.frame(width: side * DockLook.visual, height: side * DockLook.visual)
            VStack(alignment: .leading, spacing: side * 0.02) {
                Text(t?.title ?? "Nothing playing")
                    .font(.nook(size: max(9, side * (side >= 30 ? 0.24 : 0.36)), weight: .semibold))
                    .foregroundColor(NotchStyle.text)
                if side >= 30 {
                    Text(t?.artist ?? "Music")
                        .font(.nook(size: max(8, side * 0.19), weight: .medium))
                        .foregroundColor(NotchStyle.secondary)
                }
                if side >= 40, let t, t.duration > 0 {
                    // Redrawn every few seconds while playing, never while paused.
                    TimelineView(.animation(minimumInterval: 3, paused: !t.playing)) { ctx in
                        let p = min(1, max(0, t.position(at: ctx.date) / t.duration))
                        GeometryReader { g in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.white.opacity(0.16))
                                Capsule().fill(Color.white.opacity(0.85)).frame(width: g.size.width * p)
                            }
                        }
                        .frame(height: max(2, side * 0.06))
                        .padding(.top, side * 0.04)
                    }
                }
            }
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            Spacer(minLength: 0)
            if t != nil {
                let c = side * 0.42
                HStack(spacing: 0) {
                    if side >= 30 {
                        MiniControl(icon: "backward.fill", size: c, help: "Previous") { music.send(.previous) }
                    }
                    MiniControl(icon: music.isPlaying ? "pause.fill" : "play.fill", size: c * 1.1, filled: true,
                                help: music.isPlaying ? "Pause" : "Play") { music.send(.toggle) }
                    if side >= 30 {
                        MiniControl(icon: "forward.fill", size: c, help: "Next") { music.send(.next) }
                    }
                }
            }
        }
        .padding(.leading, side * 0.11)
        .padding(.trailing, side * 0.12)
    }

    @ViewBuilder private var art: some View {
        if let image = music.artwork {
            Image(nsImage: image).resizable().scaledToFill()
                .clipShape(RoundedRectangle(cornerRadius: side * 0.16, style: .continuous))
        } else {
            SymbolTile(icon: "music.note", tint: accent)
        }
    }
}

/// The next meeting: how soon, what it is, and when.
private struct MiniMeeting: View {
    @ObservedObject var meetings = NextMeeting.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            if let m = meetings.next {
                let now = ctx.date
                let mins = Int(m.start.timeIntervalSince(now) / 60)
                PreviewRow(h: side, title: Text(m.title), subtitle: Text(when(m, now: now))) {
                    if m.start <= now {
                        InfoBlock(top: "Now", big: "•", topColor: accent)
                    } else if mins < 60 {
                        InfoBlock(top: "In", big: "\(max(mins, 1))m", topColor: accent)
                    } else {
                        DateBlock(date: m.start)
                    }
                }
            } else {
                PreviewRow(h: side, title: Text("Nothing next"), subtitle: Text("Calendar clear")) {
                    SymbolTile(icon: "calendar.badge.clock", tint: accent)
                }
            }
        }
    }

    private func when(_ m: NextMeeting.Meeting, now: Date) -> String {
        if m.start <= now { return "Until " + m.end.formatted(date: .omitted, time: .shortened) }
        let mins = Int(m.start.timeIntervalSince(now) / 60)
        if mins < 60 { return "In \(max(mins, 1)) min" }
        if Calendar.current.isDate(m.start, inSameDayAs: now) { return m.start.formatted(date: .omitted, time: .shortened) }
        return m.start.formatted(.dateTime.weekday(.abbreviated).hour().minute())
    }
}

/// A battery filled to its charge, the number on it, and the time left under it.
private struct MiniBattery: View {
    @ObservedObject var battery = BatteryMonitor.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if let b = battery.state {
            let color: Color = b.charging ? .green : (b.percent <= 20 ? .red : accent)
            VStack(spacing: side * 0.05) {
                BatteryGlyph(percent: b.percent, charging: b.charging, color: color)
                    .frame(width: side * 1.5, height: side * (side >= 40 ? 0.44 : 0.56))
                if side >= 40 {
                    Text(short(b))
                        .font(.nook(size: side * 0.18, weight: .medium).monospacedDigit())
                        .foregroundColor(NotchStyle.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
            }
        } else {
            PreviewRow(h: side, title: Text("Mains"), subtitle: Text("No battery")) {
                SymbolTile(icon: "powerplug.fill", tint: Color(white: 0.4))
            }
        }
    }

    private func short(_ b: BatteryState) -> String {
        guard let m = b.minutesLeft else { return b.charging ? "Charging" : (b.onPower ? "On power" : "On battery") }
        return dockMinutes(m) + (b.charging ? " to full" : " left")
    }
}

/// A ring that empties as the time runs out, the time left, and what kind of timer it is.
private struct MiniTimer: View {
    @ObservedObject var timer = NookTimer.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if let end = timer.endsAt, end > Date() {
            // The countdown text ticks on its own; the ring only needs a nudge every few seconds.
            TimelineView(.periodic(from: Date(), by: 5)) { ctx in
                PreviewRow(h: side, title: Text(timerInterval: ctx.date...max(end, ctx.date), countsDown: true),
                           subtitle: Text(timer.kind.title)) {
                    GaugeRing(value: fraction(end.timeIntervalSince(ctx.date)), color: accent) { symbol(timer.kind.icon) }
                }
            }
        } else if let left = timer.pausedLeft {
            PreviewRow(h: side, title: Text(Duration.seconds(left).formatted(.time(pattern: .minuteSecond))),
                       subtitle: Text("Paused")) {
                GaugeRing(value: fraction(left), color: NotchStyle.secondary) { symbol("pause.fill") }
            }
        } else {
            PreviewRow(h: side, title: Text("Start"), subtitle: Text("Timer")) {
                GaugeRing(value: 0, color: accent) { symbol("timer") }
            }
        }
    }

    private func fraction(_ left: TimeInterval) -> Double {
        timer.length > 0 ? left / timer.length : 1
    }

    private func symbol(_ name: String) -> some View {
        Image(systemName: name).font(.nook(size: side * 0.24, weight: .bold)).foregroundColor(NotchStyle.text)
    }
}

/// The first open to-dos as a little checklist, with how many more wait.
private struct MiniTodos: View {
    @ObservedObject var notes = NookNotes.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        let open = notes.todos.filter { !$0.done }
        if open.isEmpty {
            PreviewRow(h: side, title: Text("All done"), subtitle: Text("To-dos")) {
                SymbolTile(icon: "checkmark", tint: .green)
            }
        } else {
            let rows = Array(open.prefix(side >= 40 ? 2 : 1))
            HStack(spacing: side * 0.1) {
                VStack(alignment: .leading, spacing: side * 0.08) {
                    ForEach(Array(rows.enumerated()), id: \.offset) { _, todo in
                        HStack(spacing: side * 0.12) {
                            TodoBox(color: accent, line: max(1.2, side * 0.04))
                                .frame(width: side * 0.26, height: side * 0.26)
                            Text(todo.text)
                                .font(.nook(size: max(9, side * (rows.count > 1 ? 0.21 : 0.26)), weight: .medium))
                                .foregroundColor(NotchStyle.text)
                                .lineLimit(1)
                        }
                    }
                }
                Spacer(minLength: 0)
                if open.count > rows.count {
                    Text("+\(open.count - rows.count)")
                        .font(.nook(size: max(8, side * 0.2), weight: .semibold).monospacedDigit())
                        .foregroundColor(NotchStyle.secondary)
                }
            }
            .padding(.horizontal, side * 0.2)
        }
    }
}

/// The note on a sticky note, its first lines in view.
private struct MiniNote: View {
    @ObservedObject var notes = NookNotes.shared
    let side: CGFloat
    let accent: Color

    /// Dark ink when the theme's note is a light page, like parchment or washi.
    private var ink: Color? { ThemeStore.look.paperInk }

    var body: some View {
        let lines = notes.note.split(whereSeparator: \.isNewline).map(String.init)
        let shown = Array(lines.prefix(side >= 40 ? 2 : 1))
        VStack(alignment: .leading, spacing: side * 0.03) {
            if shown.isEmpty {
                Text("Empty note").foregroundColor(ink.map { $0.opacity(0.55) } ?? NotchStyle.secondary)
            } else {
                ForEach(Array(shown.enumerated()), id: \.offset) { i, line in
                    Text(line).foregroundColor(i == 0 ? ink ?? .white : (ink ?? NotchStyle.text).opacity(0.78))
                }
            }
        }
        .font(.nook(size: max(9, side * (shown.count > 1 ? 0.22 : 0.26)), weight: .medium))
        .lineLimit(1)
        .minimumScaleFactor(0.85)
        .padding(.horizontal, side * 0.2)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(
            NotePaper(accent: accent)
                .padding(side * 0.1)
        )
    }
}

/// Today on a desk calendar, and what's next.
private struct MiniCalendar: View {
    @ObservedObject var meetings = NextMeeting.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            let now = ctx.date
            let next = meetings.next.flatMap { Calendar.current.isDate($0.start, inSameDayAs: now) ? $0 : nil }
            PreviewRow(h: side, title: Text(next?.title ?? "No more events"),
                       subtitle: Text(next.map { $0.start.formatted(date: .omitted, time: .shortened) } ?? "Today")) {
                DateBlock(date: now)
            }
        }
    }
}

/// The time on a cup of coffee, with the date, or with a city when you've picked cities.
private struct MiniClock: View {
    @ObservedObject var settings = WidgetSettings.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            let city = settings.cities.first
            let zone = city.flatMap { TimeZone(identifier: $0.zone) } ?? .current
            let style = Date.FormatStyle(timeZone: zone).hour(.defaultDigits(amPM: .abbreviated)).minute()
            let line: String? = side < 40 ? nil
                : (city?.name ?? ctx.date.formatted(.dateTime.weekday(.abbreviated).month(.abbreviated).day()))
            CoffeeCup(time: ctx.date.formatted(style), line: line, accent: accent)
        }
    }
}

/// The sky now and the temperature, with the place under it.
private struct MiniWeather: View {
    @ObservedObject var weather = WeatherReader.shared
    @ObservedObject var settings = WidgetSettings.shared
    let side: CGFloat
    let accent: Color
    /// The same 30-minute check the Home widget makes.
    private let tick = Timer.publish(every: 30 * 60, on: .main, in: .common).autoconnect()

    var body: some View {
        HStack(spacing: side * 0.14) {
            Image(systemName: weather.report.map { WeatherReader.symbol($0.code) } ?? "cloud.sun.fill")
                .symbolRenderingMode(.multicolor)
                .resizable().scaledToFit()
                .frame(width: side * 0.5, height: side * 0.5)
                .ambience(weather.report.map { AmbientSlot.weather($0.code) } ?? .weather(-1))
            VStack(alignment: .leading, spacing: 0) {
                if let r = weather.report {
                    Text("\(Int(r.temperature.rounded()))°")
                        .font(.nook(size: side * (side >= 40 ? 0.4 : 0.46), weight: .semibold).monospacedDigit())
                        .foregroundColor(NotchStyle.text)
                } else {
                    Text(settings.place == nil ? "Set place" : "…")
                        .font(.nook(size: max(9, side * 0.24), weight: .semibold))
                        .foregroundColor(NotchStyle.text)
                }
                if side >= 40 {
                    Text(settings.place?.name ?? "Weather")
                        .font(.nook(size: side * 0.18, weight: .medium))
                        .foregroundColor(NotchStyle.secondary)
                }
            }
            .lineLimit(1)
            .minimumScaleFactor(0.7)
        }
        .padding(.horizontal, side * 0.14)
        .onAppear { weather.refreshIfStale() }
        .onReceive(tick) { _ in weather.refreshIfStale() }
    }
}

/// The newest message: who sent it, in a round avatar, and what it says.
private struct MiniMessages: View {
    @ObservedObject var reader = MessagesReader.shared
    let side: CGFloat
    let accent: Color
    private let green = DockLook.messagesGreen

    var body: some View {
        if reader.access == .needed {
            PreviewRow(h: side, title: Text("Messages"), subtitle: Text("Needs access")) {
                SymbolTile(icon: "message.fill", tint: green)
            }
        } else if let m = reader.recent.first {
            PreviewRow(h: side, title: Text(m.from), subtitle: Text(m.text)) {
                Circle()
                    .fill(LinearGradient(colors: [green, green.opacity(0.7)], startPoint: .top, endPoint: .bottom))
                    .overlay(Text(initials(m.from))
                        .font(.nook(size: side * 0.26, weight: .semibold))
                        .foregroundColor(NotchStyle.text)
                        .minimumScaleFactor(0.6))
            }
        } else {
            PreviewRow(h: side, title: Text("No new"), subtitle: Text("Messages")) {
                SymbolTile(icon: "message.fill", tint: green)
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
        let badge = item?.running == true ? item?.badge : nil
        PreviewRow(h: side, title: Text(value(item)), subtitle: Text("Discord")) {
            SymbolTile(icon: "headphones", tint: DockLook.discordBlue,
                       badge: badge.map { $0.isEmpty ? "•" : $0 })
        }
    }

    private func value(_ item: DockModel.Item?) -> String {
        guard let item, item.running else { return "Closed" }
        guard let b = item.badge else { return "Clear" }
        return b.isEmpty ? "New" : "\(b) new"
    }
}

/// Today's focus rounds as bars, with the total.
private struct MiniFocusLog: View {
    @ObservedObject var log = FocusLog.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        let m = log.todayMinutes
        // Short enough for a two-icon tile: "1h12m" and "Focus", since the bars already count the rounds.
        PreviewRow(h: side, title: Text(m >= 60 ? "\(m / 60)h\(m % 60)m" : "\(m)m"),
                   subtitle: Text("Focus")) {
            RoundBars(minutes: log.today.map(\.minutes), color: accent)
        }
    }
}

/// The tray, with how many files wait in it.
private struct MiniTray: View {
    @ObservedObject var tray = FileTray.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        SymbolTile(icon: tray.items.isEmpty ? "tray" : "tray.full.fill", tint: accent,
                   badge: tray.items.isEmpty ? nil : "\(tray.items.count)")
            .frame(width: side * DockLook.visual, height: side * DockLook.visual)
    }
}

/// A little round mirror. The camera stays off until you click it.
private struct MiniMirror: View {
    let side: CGFloat
    let accent: Color

    var body: some View {
        let d = side * 0.74
        ZStack {
            Circle().fill(LinearGradient(colors: [Color.white.opacity(0.32), Color.white.opacity(0.06)],
                                         startPoint: .topLeading, endPoint: .bottomTrailing))
            // A glint across the glass.
            Capsule().fill(Color.white.opacity(0.35))
                .frame(width: d * 0.12, height: d * 0.5)
                .rotationEffect(.degrees(40))
                .offset(x: -d * 0.12, y: -d * 0.08)
            Circle().strokeBorder(accent, lineWidth: max(1.5, d * 0.08))
        }
        .frame(width: d, height: d)
    }
}

/// A to-do's box: round on the Mac, square in pixel art, a diamond in fantasy, and each
/// newer theme's own.
private struct TodoBox: View {
    let color: Color
    let line: CGFloat

    var body: some View {
        switch ThemeStore.look.theme {
        case .standard: Circle().strokeBorder(color, lineWidth: line)
        case .pixel: Rectangle().strokeBorder(color, lineWidth: max(2, line.rounded()))
        case .fantasy: Rectangle().strokeBorder(ArtInk.gold, lineWidth: line).rotationEffect(.degrees(45)).scaleEffect(0.78)
        case .cyberpunk: ChamferShape(cut: 0.3).stroke(ArtInk.cpCyan, lineWidth: line).shadow(color: ArtInk.cpCyan, radius: 2)
        case .scriptorium: Rectangle().strokeBorder(ArtInk.scRubric, lineWidth: line)
        case .christmas: Circle().strokeBorder(ArtInk.xmRed, lineWidth: line)
            .overlay(alignment: .top) { Rectangle().fill(ArtInk.xmGold).frame(width: line * 2.5, height: line * 1.6).offset(y: -line) }
        case .japan: RoundedRectangle(cornerRadius: 2).strokeBorder(ArtInk.jpShu, lineWidth: line)
        }
    }
}
