import AppKit
import SwiftUI

/// Draws one widget at the size its host gives it. The only place that knows
/// which view belongs to which kind, so a new host (a dock) needs nothing else.
struct WidgetView: View {
    let kind: WidgetKind
    let host: WidgetHost
    var close: () -> Void = {}

    var body: some View {
        switch kind {
        case .music: MusicWidget()
        case .meeting: MeetingCard(meetings: NextMeeting.shared)
        case .battery: BatteryWidget()
        case .timer: TimerCard(timer: NookTimer.shared)
        case .todos: TodosCard(notes: NookNotes.shared)
        case .note:
            NoteCard(notes: NookNotes.shared) {
                // Close first, so the notch hands the keyboard back, then open the note's window.
                close()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) { NoteWindow.show() }
            }
        case .mirror: MirrorCard()
        case .capture: CaptureWidget()
        case .calendar: CalendarWidget()
        case .worldClock: WorldClockWidget()
        case .weather: WeatherWidget()
        case .messages: MessagesWidget(reader: MessagesReader.shared)
        case .discord: DiscordWidget()
        case .tray: TrayWidget()
        case .dictation: DictationWidget(close: close)
        case .focusLog: FocusLogWidget()
        case .song: SongWidget()
        }
    }
}

/// Music, or a way to turn it on when the music reader is off.
private struct MusicWidget: View {
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        if notch.showMusic {
            MusicCard(music: NowPlaying.shared)
        } else {
            NotchCard {
                VStack(alignment: .leading, spacing: 8) {
                    CardLabel(icon: "music.note", text: "Music")
                    Spacer(minLength: 0)
                    Text("Music is off").font(.nook(size: 15, weight: .semibold)).tracking(-0.3)
                    Button("Show what's playing") { notch.showMusic = true }
                        .buttonStyle(.borderedProminent).controlSize(.small)
                }
            }
        }
    }
}

/// The battery, or a plain note on a Mac without one.
private struct BatteryWidget: View {
    @ObservedObject var battery = BatteryMonitor.shared

    var body: some View {
        if let b = battery.state {
            BatteryCard(state: b)
        } else {
            NotchCard {
                VStack(alignment: .leading, spacing: 8) {
                    CardLabel(icon: "powerplug.fill", text: "Power")
                    Spacer(minLength: 0)
                    Text("No battery").font(.nook(size: 15, weight: .semibold)).tracking(-0.3)
                    Text("This Mac runs on mains power.").font(.nook(size: 12)).foregroundColor(NotchStyle.secondary)
                }
            }
        }
    }
}

/// The shared header for the new widgets: icon, name, and an optional button on the right.
struct WidgetHeader<Trailing: View>: View {
    let icon: String
    let text: String
    @ViewBuilder var trailing: Trailing

    var body: some View {
        HStack(spacing: 6) {
            CardLabel(icon: icon, text: text)
            Spacer(minLength: 4)
            trailing
        }
    }
}

extension WidgetHeader where Trailing == EmptyView {
    init(icon: String, text: String) {
        self.init(icon: icon, text: text) { EmptyView() }
    }
}
