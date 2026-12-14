import AppKit
import SwiftUI

/// The notch: a black shape that hides behind the camera, grows ears beside it
/// while dictating, and opens downward into tabs.
struct NotchRoot: View {
    @ObservedObject var model: NotchModel
    @ObservedObject var pill: PillModel
    @ObservedObject var settings: NotchSettings
    @ObservedObject var music: NowPlaying

    init(model: NotchModel) {
        self.model = model
        self.pill = model.pill
        self.settings = model.settings
        self.music = model.music
    }

    private var flare: CGFloat { model.isOpen ? 14 : 6 }
    private var radius: CGFloat {
        if model.isOpen { return 26 }
        if model.showsPeek { return 18 }
        if model.showsEars { return 12 }
        return model.geometry.hasNotch ? 10 : model.geometry.notch.height / 2
    }

    var body: some View {
        let s = model.size
        ZStack(alignment: .top) {
            Color.black
            Group {
                if model.isOpen {
                    OpenNotch(model: model)
                        .transition(.asymmetric(
                            insertion: .opacity.combined(with: .offset(y: -10)).animation(.easeOut(duration: 0.22).delay(0.06)),
                            removal: .opacity.animation(.easeIn(duration: 0.1))))
                } else {
                    ClosedNotch(model: model, pill: pill)
                        .transition(.opacity.animation(.easeOut(duration: 0.18)))
                }
            }
            .padding(.horizontal, flare)
            .compositingGroup()
        }
        .frame(width: s.width + 2 * flare, height: s.height)
        .clipShape(NotchShape(top: flare, bottom: radius))
        .contentShape(NotchShape(top: flare, bottom: radius))
        .onTapGesture { if !model.isOpen { model.open() } }
        .shadow(color: .black.opacity(model.isOpen ? 0.4 : 0), radius: 24, y: 12)
        .animation(.spring(response: 0.36, dampingFraction: 0.82), value: s)
        .animation(.spring(response: 0.36, dampingFraction: 0.82), value: model.isOpen)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .foregroundColor(.white)
        .tint(settings.accent.color)
        .accentColor(settings.accent.color)
        .environment(\.colorScheme, .dark)
    }
}

// MARK: Closed: ears beside the camera

private struct ClosedNotch: View {
    @ObservedObject var model: NotchModel
    @ObservedObject var pill: PillModel
    @ObservedObject var music = NowPlaying.shared
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        let n = model.geometry.notch
        VStack(spacing: 0) {
            if model.showsEars {
                HStack(spacing: 0) {
                    // Both ears hold their content against the outer edge, so every state starts in the same place.
                    leftEar.padding(.leading, 12).frame(width: NotchModel.ear, alignment: .leading)
                    Color.clear.frame(width: n.width)
                    rightEar.padding(.trailing, 12).frame(width: NotchModel.ear, alignment: .trailing)
                }
                // Music beside the notch is a widget: a click opens Home, where its controls are.
                .contentShape(Rectangle())
                .highPriorityGesture(TapGesture().onEnded { model.open(musicEars ? .home : nil) })
                .frame(height: n.height)
                .transition(.opacity)
            }
            if model.showsPeek {
                peek
                    .frame(height: NotchModel.peekLine)
                    .padding(.horizontal, 16)
                    .transition(.opacity.combined(with: .offset(y: -6)))
            }
        }
        .animation(.easeOut(duration: 0.18), value: model.showsPeek)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    /// Music fills the ears: nothing more pressing is showing.
    private var musicEars: Bool { model.flash == nil && model.activity == .hidden && model.showsMusic }

    @ViewBuilder private var leftEar: some View {
        if let f = model.flash {
            Group {
                switch f {
                case .done:
                    Image(systemName: "checkmark.circle.fill").foregroundColor(NotchStyle.green)
                case .charging:
                    Image(systemName: "bolt.fill").foregroundColor(NotchStyle.green)
                case .lowBattery:
                    Image(systemName: "battery.25").foregroundColor(NotchStyle.amber)
                }
            }
            .font(.system(size: 15, weight: .semibold))
            .transition(.scale(scale: 0.6).combined(with: .opacity))
        } else {
            switch model.activity {
            case .listening:
                HStack(spacing: 6) {
                    PulsingDot()
                    TimelineView(.periodic(from: pill.startedAt, by: 1)) { ctx in
                        Text(PillView.clock(ctx.date.timeIntervalSince(pill.startedAt)))
                            .font(.system(size: 12, weight: .semibold).monospacedDigit())
                    }
                }
            case .working:
                ThinkingDots()
            case .message(_, let isError):
                Image(systemName: isError ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(isError ? NotchStyle.amber : NotchStyle.green)
            case .hidden:
                if musicEars {
                    CoverArt(image: music.artwork, size: 22, radius: 6)
                        .transition(.scale(scale: 0.7).combined(with: .opacity))
                } else {
                    ClockText(weekday: false)
                }
            }
        }
    }

    @ViewBuilder private var rightEar: some View {
        if let f = model.flash {
            switch f {
            case .done: Text("Pasted").font(.system(size: 12, weight: .semibold))
            case .charging(let p), .lowBattery(let p):
                Text("\(p)%").font(.system(size: 12, weight: .semibold).monospacedDigit())
            }
        } else {
            switch model.activity {
            case .listening:
                Waveform(levels: Array(pill.levels.suffix(13)), pushedAt: pill.pushedAt, interval: pill.interval)
            case .working:
                Text("Writing").font(.system(size: 12, weight: .semibold))
            case .message:
                EmptyView()
            case .hidden:
                if musicEars {
                    MusicBars(playing: music.isPlaying, color: notch.accent.color).frame(width: 18, height: 14)
                } else if let b = BatteryMonitor.shared.state {
                    BatteryBadge(state: b, percent: notch.showBatteryPercent)
                }
            }
        }
    }

    @ViewBuilder private var peek: some View {
        switch model.activity {
        case .message(let text, _):
            Text(text)
                .font(.system(size: 12, weight: .medium))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        case .listening(let handsFree):
            HStack(spacing: 8) {
                if pill.liveText.isEmpty {
                    Text(pill.micName.isEmpty ? "Listening" : "Listening on \(pill.micName)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(NotchStyle.secondary)
                        .lineLimit(1)
                } else {
                    Text(pill.liveText)
                        .font(.system(size: 12, weight: .medium))
                        .lineLimit(1)
                        .truncationMode(.head)
                }
                if handsFree {
                    KeyCap(label: PillView.keySymbol(pill.hotkeyName), dark: true)
                    Text("to finish").font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary)
                }
            }
        case .hidden:
            if let t = music.track {
                HStack(spacing: 6) {
                    Text(t.title).font(.system(size: 12, weight: .semibold))
                    if !t.artist.isEmpty {
                        Text(t.artist).font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary)
                    }
                }
                .lineLimit(1)
            }
        default:
            EmptyView()
        }
    }
}

/// A song's cover, or a quiet stand-in while it loads.
struct CoverArt: View {
    let image: NSImage?
    var size: CGFloat
    var radius: CGFloat

    var body: some View {
        Group {
            if let img = image {
                Image(nsImage: img).resizable().interpolation(.high).aspectRatio(contentMode: .fill)
            } else {
                ZStack {
                    NotchStyle.card
                    Image(systemName: "music.note").font(.system(size: size * 0.42, weight: .semibold)).foregroundColor(NotchStyle.secondary)
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }
}

/// Four bars that dance while music plays, and rest when it's paused.
/// Core Animation runs them in the window server, so the app itself stays
/// asleep while the notch is closed: no timer, no redraws.
struct MusicBars: NSViewRepresentable {
    let playing: Bool
    let color: Color

    func makeNSView(context: Context) -> BarsView { BarsView() }

    func updateNSView(_ view: BarsView, context: Context) {
        view.update(playing: playing, color: NSColor(color))
    }

    final class BarsView: NSView {
        private var bars: [CALayer] = []
        private var running = false
        private static let width: CGFloat = 3
        private static let gap: CGFloat = 2
        private static let height: CGFloat = 14

        override init(frame: NSRect) {
            super.init(frame: frame)
            wantsLayer = true
            for i in 0..<4 {
                let bar = CALayer()
                bar.cornerRadius = Self.width / 2
                bar.anchorPoint = CGPoint(x: 0.5, y: 0.5)
                bar.frame = CGRect(x: CGFloat(i) * (Self.width + Self.gap), y: 0, width: Self.width, height: Self.height)
                layer?.addSublayer(bar)
                bars.append(bar)
            }
        }

        required init?(coder: NSCoder) { nil }

        override var intrinsicContentSize: NSSize {
            NSSize(width: 4 * Self.width + 3 * Self.gap, height: Self.height)
        }

        func update(playing: Bool, color: NSColor) {
            let cg = color.cgColor
            for b in bars where b.backgroundColor != cg { b.backgroundColor = cg }
            guard playing != running else { return }
            running = playing
            let rest: [CGFloat] = [0.45, 0.8, 0.55, 0.7]
            for (i, b) in bars.enumerated() {
                b.removeAllAnimations()
                if playing {
                    let a = CABasicAnimation(keyPath: "transform.scale.y")
                    a.fromValue = 0.25
                    a.toValue = 1.0
                    a.duration = [0.42, 0.33, 0.5, 0.38][i]
                    a.timeOffset = Double(i) * 0.17
                    a.autoreverses = true
                    a.repeatCount = .infinity
                    a.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
                    b.add(a, forKey: "dance")
                } else {
                    b.transform = CATransform3DMakeScale(1, rest[i] * 0.4, 1)
                }
            }
            if playing { bars.forEach { $0.transform = CATransform3DIdentity } }
        }
    }
}

// MARK: Open: tabs

private struct OpenNotch: View {
    @ObservedObject var model: NotchModel
    @EnvironmentObject var notchSettings: NotchSettings
    @Namespace private var tabSpace

    var body: some View {
        let n = model.geometry.notch
        VStack(spacing: 0) {
            // The strip beside the camera: tabs on the left, the menu bar's status on the right.
            HStack(spacing: 0) {
                tabBar
                Spacer(minLength: n.width + 24)
                if notchSettings.menuBarHidden {
                    StatusStrip()
                }
            }
            .padding(.horizontal, 20)
            .frame(height: max(n.height, 32))

            Group {
                switch model.tab {
                case .home: HomeTab(model: model)
                case .menus: MenusTab(model: model, menus: model.menus)
                case .dictation: NotchDictationTab()
                case .settings: NotchSettingsTab(model: model)
                }
            }
            .id(model.tab)
            .transition(.asymmetric(insertion: .opacity.combined(with: .offset(y: 8)), removal: .opacity))
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .animation(.easeOut(duration: 0.2), value: model.tab)
    }

    private var tabBar: some View {
        HStack(spacing: 4) {
            ForEach(notchSettings.tabs) { t in
                let on = model.tab == t
                Button { model.select(t) } label: {
                    HStack(spacing: 6) {
                        Image(systemName: t.icon).font(.system(size: 12, weight: .semibold))
                        if on { Text(t.title).font(.system(size: 12, weight: .semibold)).lineLimit(1).fixedSize() }
                    }
                    .padding(.horizontal, 12)
                    .frame(height: 24)
                    .foregroundColor(on ? .white : NotchStyle.secondary)
                    .background {
                        if on {
                            Capsule()
                                .fill(notchSettings.accent.color.opacity(0.32))
                                .overlay(Capsule().strokeBorder(notchSettings.accent.color.opacity(0.35), lineWidth: 0.5))
                                .matchedGeometryEffect(id: "tab", in: tabSpace)
                        }
                    }
                    .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .help(t.title)
                .hoverGrow(1.06)
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: model.tab)
    }
}

/// Colors used only inside the notch, where the background is always black.
enum NotchStyle {
    /// Secondary text on black: still easy to read (rule 13), never a faint grey.
    static let secondary = Color.white.opacity(0.62)
    static let row = Color.white.opacity(0.06)
    static let rowHover = Color.white.opacity(0.1)
    /// Cards sit a little lighter than the black, so depth comes from light, not borders.
    static let card = Color.white.opacity(0.07)
    static let cardRadius: CGFloat = 16
    static let green = Color(red: 0.45, green: 0.85, blue: 0.6)
    static let amber = Color(red: 1, green: 0.78, blue: 0.35)
}

/// Small chips in a row that wraps, for sub-pages and menu names.
struct NotchChips<Item: Hashable>: View {
    let items: [Item]
    let title: (Item) -> String
    let selected: Item?
    let pick: (Item) -> Void

    var body: some View {
        FlowLayout(spacing: 6, lineSpacing: 6) {
            ForEach(items, id: \.self) { item in
                let on = item == selected
                Button { pick(item) } label: {
                    Text(title(item))
                        .font(.system(size: 12, weight: on ? .semibold : .medium))
                        .lineLimit(1)
                        .fixedSize()
                        .padding(.horizontal, 10)
                        .frame(height: 24)
                        .foregroundColor(on ? .black : .white)
                        .background(Capsule().fill(on ? Color.white : NotchStyle.row))
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .hoverGrow(1.05)
            }
        }
        .animation(.easeOut(duration: 0.15), value: selected)
    }
}
