import AppKit
import SwiftUI

/// Home: what's playing, your next meeting and the battery, side by side.
struct HomeTab: View {
    @ObservedObject var model: NotchModel
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var battery = BatteryMonitor.shared

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if notch.showMusic { MusicCard(music: model.music) }
            MeetingCard(meetings: NextMeeting.shared)
                .frame(width: notch.showMusic ? 200 : nil)
            if let b = battery.state {
                BatteryCard(state: b).frame(width: 148)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}

/// A rounded card, a little lighter than the notch's black.
struct NotchCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous).fill(NotchStyle.card))
    }
}

/// A small heading inside a card: an icon and a word.
struct CardLabel: View {
    let icon: String
    let text: String

    var body: some View {
        Label {
            Text(text)
        } icon: {
            Image(systemName: icon)
        }
        .font(.system(size: 12, weight: .semibold))
        .foregroundColor(NotchStyle.secondary)
        .labelStyle(.titleAndIcon)
    }
}

// MARK: Music

private struct MusicCard: View {
    @ObservedObject var music: NowPlaying
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        NotchCard {
            if !NowPlaying.available {
                empty("Music isn't in this build", "Test builds from GitHub include it.")
            } else if let t = music.track {
                playing(t)
            } else {
                empty("Nothing playing", "Play something in Music, Spotify or a browser and it shows here.")
            }
        }
    }

    private func empty(_ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            CardLabel(icon: "music.note", text: "Music")
            Spacer(minLength: 0)
            Text(title).font(.system(size: 15, weight: .semibold)).tracking(-0.3)
            Text(detail).font(.system(size: 12)).foregroundColor(NotchStyle.secondary).fixedSize(horizontal: false, vertical: true)
        }
    }

    private func playing(_ t: NowPlaying.Track) -> some View {
        HStack(alignment: .top, spacing: 16) {
            ZStack(alignment: .bottomTrailing) {
                CoverArt(image: music.artwork, size: 92, radius: 12)
                    .shadow(color: .black.opacity(0.35), radius: 12, y: 6)
                if let icon = Self.appIcon(t.app) {
                    Image(nsImage: icon).resizable().frame(width: 20, height: 20).offset(x: 6, y: 6)
                }
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(t.title).font(.system(size: 15, weight: .semibold)).tracking(-0.3).lineLimit(1)
                Text(t.artist.isEmpty ? t.album : t.artist)
                    .font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary).lineLimit(1)
                Spacer(minLength: 8)
                TrackProgress(track: t, color: notch.accent.color)
                controls(t)
            }
        }
    }

    private func controls(_ t: NowPlaying.Track) -> some View {
        HStack(spacing: 20) {
            Spacer(minLength: 0)
            ControlButton(icon: "backward.fill", size: 14, label: "Previous") { music.send(.previous) }
            ControlButton(icon: t.playing ? "pause.fill" : "play.fill", size: 20, label: t.playing ? "Pause" : "Play") {
                music.send(.toggle)
            }
            ControlButton(icon: "forward.fill", size: 14, label: "Next") { music.send(.next) }
            Spacer(minLength: 0)
        }
        .padding(.top, 4)
    }

    private static var iconCache: [String: NSImage] = [:]

    static func appIcon(_ bundleID: String?) -> NSImage? {
        guard let id = bundleID else { return nil }
        if let hit = iconCache[id] { return hit }
        guard let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: id) else { return nil }
        let icon = NSWorkspace.shared.icon(forFile: url.path)
        iconCache[id] = icon
        return icon
    }
}

/// How far into the song, with the time gone and the time left.
private struct TrackProgress: View {
    let track: NowPlaying.Track
    let color: Color

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { ctx in
            let pos = track.position(at: ctx.date)
            let frac = track.duration > 0 ? pos / track.duration : 0
            VStack(spacing: 4) {
                GeometryReader { g in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.14))
                        Capsule().fill(color).frame(width: max(4, g.size.width * frac))
                    }
                }
                .frame(height: 4)
                .animation(.linear(duration: 1), value: frac)
                HStack {
                    Text(trackTime(pos))
                    Spacer()
                    if track.duration > 0 { Text("-" + trackTime(track.duration - pos)) }
                }
                .font(.system(size: 12, weight: .medium).monospacedDigit())
                .foregroundColor(NotchStyle.secondary)
            }
        }
    }
}

/// A round icon button that grows a little under the pointer and when pressed.
struct ControlButton: View {
    let icon: String
    var size: CGFloat = 14
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: size, weight: .semibold))
                .frame(width: size + 18, height: size + 18)
                .contentShape(Circle())
        }
        .buttonStyle(PressGrow())
        .help(label)
        .accessibilityLabel(label)
        .hoverGrow(1.15)
    }
}

/// Buttons that swell a touch while pressed.
struct PressGrow: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 1.15 : 1)
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(.spring(response: 0.2, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

// MARK: Next meeting

private struct MeetingCard: View {
    @ObservedObject var meetings: NextMeeting
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                CardLabel(icon: "calendar", text: "Next")
                Spacer(minLength: 0)
                content
            }
        }
    }

    @ViewBuilder private var content: some View {
        if !notch.showCalendar {
            Text("See your next meeting").font(.system(size: 14, weight: .semibold))
            Text("Reads the calendars on this Mac. Nothing leaves it.")
                .font(.system(size: 12)).foregroundColor(NotchStyle.secondary).fixedSize(horizontal: false, vertical: true)
            Button("Show meetings") { notch.showCalendar = true }
                .buttonStyle(.borderedProminent).controlSize(.small)
        } else if meetings.access == .denied {
            Text("Calendar access is off").font(.system(size: 14, weight: .semibold))
            Button("Open Privacy Settings") { Self.openPrivacy() }
                .buttonStyle(.bordered).controlSize(.small)
        } else if let m = meetings.next {
            HStack(spacing: 6) {
                Circle().fill(Color(nsColor: m.color ?? .systemPurple)).frame(width: 8, height: 8)
                Text(m.calendar).font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary).lineLimit(1)
            }
            Text(m.title).font(.system(size: 15, weight: .semibold)).tracking(-0.3).lineLimit(2)
            HStack {
                TimelineView(.periodic(from: .now, by: 30)) { ctx in
                    Text(NextMeeting.when(m, now: ctx.date)).font(.system(size: 12, weight: .medium)).monospacedDigit()
                }
                Spacer(minLength: 4)
                if let link = m.link {
                    Button("Join") { NSWorkspace.shared.open(link) }
                        .buttonStyle(.borderedProminent).controlSize(.small)
                }
            }
        } else {
            Text("Nothing coming up").font(.system(size: 14, weight: .semibold))
            Text("No meetings in the next 18 hours.").font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
        }
    }

    static func openPrivacy() {
        if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Calendars") {
            NSWorkspace.shared.open(u)
        }
    }
}

// MARK: Battery

private struct BatteryCard: View {
    let state: BatteryState

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                CardLabel(icon: state.charging ? "bolt.fill" : "battery.75", text: "Battery")
                Spacer(minLength: 0)
                Text("\(state.percent)%")
                    .font(.system(size: 30, weight: .semibold).monospacedDigit())
                    .tracking(-0.8)
                    .foregroundColor(state.percent <= 15 && !state.onPower ? NotchStyle.amber : .white)
                GeometryReader { g in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.14))
                        Capsule()
                            .fill(state.charging ? NotchStyle.green : (state.percent <= 15 ? NotchStyle.amber : Color.white))
                            .frame(width: g.size.width * CGFloat(state.percent) / 100)
                    }
                }
                .frame(height: 4)
                Text(state.detail).font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary).lineLimit(1)
            }
        }
    }
}
