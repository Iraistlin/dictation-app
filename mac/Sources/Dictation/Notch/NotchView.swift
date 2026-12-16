import AppKit
import SwiftUI

/// The notch: a black shape that hides behind the camera, grows ears beside it
/// while dictating, and opens downward into tabs.
struct NotchRoot: View {
    @ObservedObject var model: NotchModel
    @ObservedObject var pill: PillModel
    @ObservedObject var settings: NotchSettings
    @ObservedObject var music: NowPlaying
    @ObservedObject var themes = ThemeStore.shared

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
        let theme = model.isOpen ? themes.theme : .standard
        let glass = model.isOpen && settings.style == .glass && theme == .standard
        let outline = NotchMask(width: s.width + 2 * flare, height: s.height, top: flare, bottom: radius)
        // The fill covers the whole window and the outline clips it, so only the outline
        // animates; the top stays on the screen's edge at every frame.
        ZStack(alignment: .top) {
            NotchFill(glass: glass, opacity: settings.glassOpacity, cameraHeight: model.geometry.notch.height,
                      outline: outline, theme: theme)
            Group {
                if model.isOpen {
                    OpenNotch(model: model)
                        .transition(.asymmetric(
                            insertion: NotchMotion.openIn.animation(NotchMotion.contentIn),
                            removal: NotchMotion.openOut.animation(NotchMotion.contentOut)))
                } else {
                    ClosedNotch(model: model, pill: pill)
                        .transition(.opacity.animation(NotchMotion.fade))
                }
            }
            .padding(.horizontal, flare)
            .compositingGroup()
            // What's inside is laid out at the notch's final size straight away, and the
            // outline reveals it as it grows; letting this frame animate too is what let
            // the notch ride off the top edge mid-open (builds 68 and 72).
            .frame(width: s.width + 2 * flare, height: s.height)
            .animation(nil, value: s)
            .animation(nil, value: model.isOpen)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .clipShape(outline)
        .contentShape(outline)
        .onTapGesture { if !model.isOpen { model.open() } }
        .background(alignment: .top) {
            // The Brim: a soft accent glow under the closed notch, breathing slowly. Optional.
            if settings.motion.glows && !model.isOpen {
                BreathingGlow(color: NSColor(settings.accentColor), motion: settings.motion,
                              strength: settings.glowStrength, edge: s.height, width: s.width)
                    .frame(width: s.width + 2 * flare + 60, height: s.height + 44)
                    .allowsHitTesting(false)
                    .transition(.opacity)
            }
        }
        .shadow(color: themes.look.shadow.opacity(model.isOpen && !glass ? 0.4 : 0), radius: 24, y: 12)
        .animation(model.grew ? NotchMotion.grow : NotchMotion.shrink, value: s)
        .animation(model.grew ? NotchMotion.grow : NotchMotion.shrink, value: model.isOpen)
        .foregroundColor(themes.look.text)
        .tint(settings.accentColor)
        .accentColor(settings.accentColor)
        .environment(\.colorScheme, .dark)
    }
}

// MARK: Closed: ears beside the camera

private struct ClosedNotch: View {
    @ObservedObject var model: NotchModel
    @ObservedObject var pill: PillModel
    @ObservedObject var music = NowPlaying.shared
    @ObservedObject var timer = NookTimer.shared
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        let n = model.geometry.notch
        VStack(spacing: 0) {
            if model.showsEars {
                HStack(spacing: 0) {
                    // Both ears hold their content against the outer edge, so every state starts in the same place.
                    leftEar.fixedSize().measuredWidth().padding(.leading, 12).frame(width: model.earWidth, alignment: .leading)
                    Color.clear.frame(width: n.width)
                    rightEar.fixedSize().measuredWidth().padding(.trailing, 12).frame(width: model.earWidth, alignment: .trailing)
                }
                // Music beside the notch is a widget: a click opens Home, where its controls are.
                .contentShape(Rectangle())
                .highPriorityGesture(TapGesture().onEnded { model.open(tapTarget) })
                .frame(height: n.height)
                .onPreferenceChange(EarWidthKey.self) { model.setEarContent($0) }
                .transition(.opacity)
            }
            if model.showsPeek {
                peek
                    .frame(height: NotchModel.peekLine)
                    .padding(.horizontal, 16)
                    .transition(.opacity.combined(with: .offset(y: -6)))
            }
        }
        .animation(NotchMotion.fade, value: model.showsPeek)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    /// Music fills the ears: nothing more pressing is showing.
    private var musicEars: Bool { model.flash == nil && model.activity == .hidden && model.showsMusic && !model.showsTimer }
    /// Music shares the sides: small cover and bars beside what you picked.
    private var musicShared: Bool { model.flash == nil && model.activity == .hidden && model.sharesMusic && !model.showsTimer }
    /// Where a click on the sides goes: the tab behind what they show.
    private var tapTarget: NotchModel.Tab? {
        if case .newMessage = model.flash { return .home }
        if timerEars { return .home }
        if musicEars || musicShared { return .home }
        guard model.flash == nil, model.activity == .hidden else { return nil }
        for e in [notch.leftEar, notch.rightEar] where model.hasContent(e) {
            switch e {
            case .music, .meeting, .battery: return .home
            case .timer: return .home
            default: continue
            }
        }
        return nil
    }

    /// A timer or focus session fills the ears ahead of music.
    private var timerEars: Bool { model.flash == nil && model.activity == .hidden && model.showsTimer }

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
                case .timerDone(let k):
                    Image(systemName: k.icon).foregroundColor(notch.accentColor)
                case .newMessage:
                    Image(systemName: "message.fill").foregroundColor(notch.accentColor)
                case .notice(let icon, _), .level(let icon, _, _):
                    Image(systemName: icon).foregroundColor(notch.accentColor)
                }
            }
            .font(.nook(size: 15, weight: .semibold))
            .transition(.scale(scale: 0.6).combined(with: .opacity))
        } else {
            switch model.activity {
            case .listening:
                HStack(spacing: 6) {
                    PulsingDot()
                    TimelineView(.periodic(from: pill.startedAt, by: 1)) { ctx in
                        Text(PillView.clock(ctx.date.timeIntervalSince(pill.startedAt)))
                            .font(.nook(size: 12, weight: .semibold).monospacedDigit())
                    }
                }
            case .working:
                ThinkingDots()
            case .message(_, let isError):
                Image(systemName: isError ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                    .font(.nook(size: 14, weight: .semibold))
                    .foregroundColor(isError ? NotchStyle.amber : NotchStyle.green)
            case .hidden:
                if timerEars {
                    Image(systemName: timer.kind.icon)
                        .font(.nook(size: 13, weight: .semibold))
                        .foregroundColor(notch.accentColor)
                        .transition(.scale(scale: 0.7).combined(with: .opacity))
                } else if musicEars {
                    CoverArt(image: music.artwork, size: 22, radius: 6)
                        .transition(.scale(scale: 0.7).combined(with: .opacity))
                } else if musicShared {
                    HStack(spacing: 7) {
                        CoverArt(image: music.artwork, size: 18, radius: 5)
                        EarView(item: notch.leftEar == .music ? .none : notch.leftEar, leading: true)
                    }
                    .transition(.opacity)
                } else {
                    EarView(item: notch.leftEar, leading: true)
                }
            }
        }
    }

    @ViewBuilder private var rightEar: some View {
        if let f = model.flash {
            switch f {
            case .done: Text("Pasted").font(.nook(size: 12, weight: .semibold))
            case .charging(let p):
                if Features.settings.chargingBar {
                    LevelEar(value: Double(p) / 100, text: "\(p)%", color: NotchStyle.green)
                } else {
                    Text("\(p)%").font(.nook(size: 12, weight: .semibold).monospacedDigit())
                }
            case .lowBattery(let p):
                Text("\(p)%").font(.nook(size: 12, weight: .semibold).monospacedDigit())
            case .notice(_, let text):
                Text(text).font(.nook(size: 12, weight: .semibold)).lineLimit(1).truncationMode(.tail)
                    .frame(maxWidth: 70)
            case .level(_, let value, let text):
                LevelEar(value: value, text: text, color: notch.accentColor)
            case .timerDone(let k):
                Text(k == .focus ? "Break" : "Done").font(.nook(size: 12, weight: .semibold))
            case .newMessage(let from):
                Text(from).font(.nook(size: 12, weight: .semibold)).lineLimit(1).truncationMode(.tail)
                    .frame(maxWidth: 70)
            }
        } else {
            switch model.activity {
            case .listening:
                Waveform(levels: Array(pill.levels.suffix(13)), pushedAt: pill.pushedAt, interval: pill.interval)
            case .working:
                Text("Writing").font(.nook(size: 12, weight: .semibold))
            case .message:
                EmptyView()
            case .hidden:
                if timerEars {
                    TimerText(timer: timer).font(.nook(size: 12, weight: .semibold).monospacedDigit())
                } else if musicEars {
                    MusicBars(playing: music.isPlaying, color: notch.accentColor, animated: notch.idleAnimations)
                        .frame(width: 18, height: 14)
                } else if musicShared {
                    HStack(spacing: 7) {
                        EarView(item: notch.rightEar == .music ? .none : notch.rightEar, leading: false)
                        MusicBars(playing: music.isPlaying, color: notch.accentColor, animated: notch.idleAnimations)
                            .frame(width: 18, height: 14)
                    }
                    .transition(.opacity)
                } else {
                    EarView(item: notch.rightEar, leading: false)
                }
            }
        }
    }

    @ViewBuilder private var peek: some View {
        switch model.activity {
        case .message(let text, _):
            Text(text)
                .font(.nook(size: 12, weight: .medium))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        case .listening(let handsFree):
            HStack(spacing: 8) {
                if pill.liveText.isEmpty {
                    Text(pill.micName.isEmpty ? "Listening" : "Listening on \(pill.micName)")
                        .font(.nook(size: 12, weight: .medium))
                        .foregroundColor(NotchStyle.secondary)
                        .lineLimit(1)
                } else {
                    Text(pill.liveText)
                        .font(.nook(size: 12, weight: .medium))
                        .lineLimit(1)
                        .truncationMode(.head)
                }
                if handsFree {
                    KeyCap(label: PillView.keySymbol(pill.hotkeyName), dark: true)
                    Text("to finish").font(.nook(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary)
                }
            }
        case .hidden:
            if let t = music.track {
                HStack(spacing: 6) {
                    Text(t.title).font(.nook(size: 12, weight: .semibold))
                    if !t.artist.isEmpty {
                        Text(t.artist).font(.nook(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary)
                    }
                }
                .lineLimit(1)
            }
        default:
            EmptyView()
        }
    }
}

/// One side of the closed notch, as picked in Settings.
struct EarView: View {
    let item: NotchSettings.Ear
    /// The left side (art and icons sit first) or the right.
    let leading: Bool
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var music = NowPlaying.shared
    @ObservedObject var battery = BatteryMonitor.shared
    @ObservedObject var meeting = NextMeeting.shared
    @ObservedObject var timer = NookTimer.shared

    /// A side whose pick has nothing to show right now (no meeting, nothing playing,
    /// no timer) shows the default instead of sitting empty: the time on the left,
    /// the battery on the right. "Nothing" stays empty.
    private var shown: NotchSettings.Ear {
        let empty: Bool
        switch item {
        case .music: empty = !music.isPlaying
        case .meeting: empty = meeting.next == nil
        case .timer: empty = !timer.isActive
        case .battery: empty = battery.state == nil
        default: empty = false
        }
        guard empty else { return item }
        return leading || battery.state == nil ? .time : .battery
    }

    var body: some View {
        switch shown {
        case .time:
            ClockText(weekday: false)
        case .date:
            TimelineView(.everyMinute) { ctx in
                Text(ctx.date.formatted(.dateTime.month(.abbreviated).day()))
                    .font(.nook(size: 12, weight: .semibold))
            }
        case .battery:
            if let b = battery.state { BatteryBadge(state: b, percent: notch.showBatteryPercent) }
        case .music:
            if music.isPlaying {
                if leading {
                    CoverArt(image: music.artwork, size: 22, radius: 6)
                } else {
                    MusicBars(playing: true, color: notch.accentColor, animated: notch.idleAnimations)
                        .frame(width: 18, height: 14)
                }
            }
        case .meeting:
            if let m = meeting.next {
                TimelineView(.everyMinute) { ctx in
                    HStack(spacing: 4) {
                        Circle().fill(Color(m.color ?? .systemBlue)).frame(width: 6, height: 6)
                        Text(Self.short(m, now: ctx.date)).font(.nook(size: 12, weight: .semibold).monospacedDigit())
                    }
                }
            }
        case .timer:
            if timer.isActive {
                TimerText(timer: timer).font(.nook(size: 12, weight: .semibold).monospacedDigit())
            }
        case .none:
            EmptyView()
        }
    }

    /// "12m", "Now" or the start time: short enough for the side of the notch.
    static func short(_ m: NextMeeting.Meeting, now: Date) -> String {
        if m.start <= now { return "Now" }
        let mins = Int(m.start.timeIntervalSince(now) / 60) + 1
        if mins < 60 { return "\(mins)m" }
        return ClockText.format(m.start, h24: NotchSettings.shared.clock24, weekday: false)
    }
}

/// The widest side of the closed notch, as drawn.
struct EarWidthKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = max(value, nextValue()) }
}

extension View {
    /// Reports this view's width to the closed notch, which sizes its sides to fit.
    func measuredWidth() -> some View {
        background(GeometryReader { g in Color.clear.preference(key: EarWidthKey.self, value: g.size.width) })
    }
}

/// A width measured for one view only, kept apart from the closed notch's own.
private struct MeasuredWidthKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = max(value, nextValue()) }
}

extension View {
    /// Hands this view's drawn width to `report` whenever it changes.
    func measured(_ report: @escaping (CGFloat) -> Void) -> some View {
        background(GeometryReader { g in Color.clear.preference(key: MeasuredWidthKey.self, value: g.size.width) })
            .onPreferenceChange(MeasuredWidthKey.self, perform: report)
    }
}

/// Time left on a timer. The system ticks a running countdown itself, so the app stays asleep.
struct TimerText: View {
    @ObservedObject var timer: NookTimer

    var body: some View {
        if let end = timer.endsAt {
            Text(timerInterval: Date()...max(end, Date()), countsDown: true)
                .frame(minWidth: 36, alignment: .trailing)
        } else if let left = timer.pausedLeft {
            Text(Duration.seconds(Int(left.rounded(.up))).formatted(.time(pattern: left >= 3600 ? .hourMinuteSecond : .minuteSecond)))
                .opacity(0.6)
        }
    }
}

/// An accent glow just under the notch's bottom edge, in the style and strength picked in
/// Settings. Core Animation runs it in the window server, so the app doesn't wake for it.
struct BreathingGlow: NSViewRepresentable {
    let color: NSColor
    let motion: NotchSettings.Motion
    let strength: NotchSettings.GlowStrength
    /// How far down the view the notch's bottom edge sits.
    let edge: CGFloat
    /// How wide the closed notch is.
    let width: CGFloat
    /// Light going up instead of down, for the dock at the bottom of the screen. `edge` is
    /// then measured up from the view's bottom.
    var upward = false

    func makeNSView(context: Context) -> GlowView { GlowView() }

    func updateNSView(_ view: GlowView, context: Context) {
        view.upward = upward
        view.color = color
        view.edge = edge
        view.barWidth = width
        view.strength = strength
        view.motion = motion
    }

    final class GlowView: NSView {
        /// Everything that fades together.
        private let group = CALayer()
        /// The wide, soft light spilling out under the notch.
        private let halo = CALayer()
        /// A thin bright line right along the notch's bottom edge.
        private let rim = CALayer()
        /// Light washing down from the edge and fading out, faded at both ends too.
        /// The halo's shadow alone was too faint on a light wallpaper (build 65).
        private let spill = CAGradientLayer()
        private let spillEnds = CAGradientLayer()

        var upward = false { didSet { if upward != oldValue { needsLayout = true } } }
        var color: NSColor = .systemPurple { didSet { paint() } }
        var edge: CGFloat = 32 { didSet { if edge != oldValue { needsLayout = true } } }
        var barWidth: CGFloat = 180 { didSet { if barWidth != oldValue { needsLayout = true } } }
        var strength: NotchSettings.GlowStrength = .normal {
            didSet { if strength != oldValue { paint(); needsLayout = true; animate() } }
        }
        var motion: NotchSettings.Motion = .breathe {
            didSet { if motion != oldValue { needsLayout = true; animate() } }
        }

        override init(frame: NSRect) {
            super.init(frame: frame)
            // A layer of our own (layer-hosting). AppKit decides whether it runs top-down or
            // bottom-up, so layout() asks before placing anything (see `down`).
            let host = CALayer()
            layer = host
            wantsLayer = true
            spillEnds.colors = [NSColor.clear.cgColor, NSColor.white.cgColor, NSColor.white.cgColor, NSColor.clear.cgColor]
            spillEnds.locations = [0, 0.22, 0.78, 1]
            spillEnds.startPoint = CGPoint(x: 0, y: 0.5)
            spillEnds.endPoint = CGPoint(x: 1, y: 0.5)
            spill.mask = spillEnds
            group.addSublayer(spill)
            for l in [halo, rim] {
                l.shadowOpacity = 1
                l.shadowOffset = .zero
                group.addSublayer(l)
            }
            host.addSublayer(group)
            paint()
        }

        required init?(coder: NSCoder) { nil }

        override var isFlipped: Bool { true }

        override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            needsLayout = true
            animate()
        }

        /// A frame given from the top of the view, whichever way up the layers run here.
        /// (Build 63 assumed top-down and drew the light 14 points below the notch.)
        private func down(_ r: CGRect) -> CGRect {
            // For the dock, the whole picture is mirrored top to bottom first.
            let r = upward ? CGRect(x: r.minX, y: bounds.height - r.maxY, width: r.width, height: r.height) : r
            if group.contentsAreFlipped() { return r }
            return CGRect(x: r.minX, y: bounds.height - r.maxY, width: r.width, height: r.height)
        }

        private func paint() {
            let k = strength
            halo.backgroundColor = color.withAlphaComponent(k.core).cgColor
            halo.shadowColor = color.cgColor
            halo.shadowRadius = k.radius
            // The rim is the accent lifted a little toward white: light, but still clearly the
            // accent. (Lifted further it turned pastel and vanished on a light wallpaper.)
            let bright = color.blended(withFraction: 0.15, of: .white) ?? color
            spill.colors = [color.withAlphaComponent(k.spill).cgColor, color.withAlphaComponent(0).cgColor]
            rim.backgroundColor = bright.cgColor
            rim.shadowColor = color.cgColor
            rim.shadowRadius = 3
        }

        /// Full width to breathe and pulse; a short spark to shimmer.
        private var full: CGFloat { max(20, barWidth - 28) }
        private var sparkWidth: CGFloat { min(72, full) }

        override func layout() {
            super.layout()
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            let w = motion == .shimmer ? sparkWidth : full
            let x = (bounds.width - full) / 2 + (motion == .shimmer ? 0 : (full - w) / 2)
            group.frame = bounds
            // The halo sits just inside the edge, so only its light spills below the notch.
            halo.frame = down(CGRect(x: x + 6, y: edge - 6, width: max(4, w - 12), height: 6))
            halo.cornerRadius = 3
            halo.shadowPath = CGPath(roundedRect: halo.bounds.insetBy(dx: -4, dy: 0), cornerWidth: 3, cornerHeight: 3, transform: nil)
            rim.frame = down(CGRect(x: x, y: edge - 0.5, width: w, height: strength.rim))
            let drop = strength.radius * 1.5
            spill.frame = down(CGRect(x: x - 10, y: edge, width: w + 20, height: drop))
            spillEnds.frame = spill.bounds
            // Brightest at the notch's edge, whichever way up the layers run.
            let top = group.contentsAreFlipped() != upward
            spill.startPoint = CGPoint(x: 0.5, y: top ? 0 : 1)
            spill.endPoint = CGPoint(x: 0.5, y: top ? 1 : 0)
            rim.cornerRadius = strength.rim / 2
            CATransaction.commit()
            if motion == .shimmer { animate() }
        }

        private func animate() {
            group.removeAllAnimations()
            halo.removeAllAnimations()
            guard window != nil else { return }
            let ease = CAMediaTimingFunction(name: .easeInEaseOut)
            let r = strength.radius
            switch motion {
            case .breathe:
                // Fades and swells together, slowly.
                group.opacity = 0.25
                let fade = CABasicAnimation(keyPath: "opacity")
                fade.fromValue = 0.25
                fade.toValue = 1.0
                let swell = CABasicAnimation(keyPath: "shadowRadius")
                swell.fromValue = r * 0.6
                swell.toValue = r * 1.25
                for a in [fade, swell] {
                    a.duration = 2.4
                    a.autoreverses = true
                    a.repeatCount = .infinity
                    a.timingFunction = ease
                }
                group.add(fade, forKey: "motion")
                halo.add(swell, forKey: "swell")
            case .pulse:
                // One clear beat, then still for a while.
                group.opacity = 0
                let a = CAKeyframeAnimation(keyPath: "opacity")
                a.values = [0, 1, 0, 0]
                a.keyTimes = [0, 0.1, 0.4, 1]
                a.timingFunctions = [ease, ease, ease]
                let swell = CAKeyframeAnimation(keyPath: "shadowRadius")
                swell.values = [r * 0.6, r * 1.4, r * 0.6, r * 0.6]
                swell.keyTimes = a.keyTimes
                for k in [a, swell] {
                    k.duration = 4
                    k.repeatCount = .infinity
                }
                group.add(a, forKey: "motion")
                halo.add(swell, forKey: "swell")
            case .shimmer:
                // A spark of light slides from one end of the notch to the other, then rests.
                group.opacity = 0
                let travel = max(0, full - sparkWidth)
                let move = CAKeyframeAnimation(keyPath: "transform.translation.x")
                move.values = [0, travel, travel]
                move.keyTimes = [0, 0.4, 1]
                move.timingFunctions = [ease, ease]
                let fade = CAKeyframeAnimation(keyPath: "opacity")
                fade.values = [0, 1, 1, 0, 0]
                fade.keyTimes = [0, 0.08, 0.32, 0.4, 1]
                let g = CAAnimationGroup()
                g.animations = [move, fade]
                g.duration = 4.5
                g.repeatCount = .infinity
                group.add(g, forKey: "motion")
            case .off, .bars:
                group.opacity = 0
            }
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
                    Image(systemName: "music.note").font(.nook(size: size * 0.42, weight: .semibold)).foregroundColor(NotchStyle.secondary)
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }
}

/// Four bars for the music beside the notch. With idle animations on, they
/// dance while music plays; Core Animation runs them in the window server, so
/// the app itself stays asleep: no timer, no redraws. Off, they stand still.
struct MusicBars: NSViewRepresentable {
    let playing: Bool
    let color: Color
    var animated = false

    func makeNSView(context: Context) -> BarsView { BarsView() }

    func updateNSView(_ view: BarsView, context: Context) {
        view.update(playing: playing && animated, color: NSColor(color))
    }

    final class BarsView: NSView {
        private var bars: [CALayer] = []
        private var running: Bool?
        private static let width: CGFloat = 3
        private static let gap: CGFloat = 2
        private static let height: CGFloat = 14

        override init(frame: NSRect) {
            super.init(frame: frame)
            let host = CALayer()
            layer = host
            wantsLayer = true
            for i in 0..<4 {
                let bar = CALayer()
                bar.cornerRadius = Self.width / 2
                bar.anchorPoint = CGPoint(x: 0.5, y: 0.5)
                bar.frame = CGRect(x: CGFloat(i) * (Self.width + Self.gap), y: 0, width: Self.width, height: Self.height)
                host.addSublayer(bar)
                bars.append(bar)
            }
        }

        required init?(coder: NSCoder) { nil }

        /// AppKit can drop a layer's animations when the view leaves a window, so they start again here.
        override func viewDidMoveToWindow() {
            super.viewDidMoveToWindow()
            guard window != nil, let on = running else { return }
            running = nil
            apply(on)
        }

        override var intrinsicContentSize: NSSize {
            NSSize(width: 4 * Self.width + 3 * Self.gap, height: Self.height)
        }

        func update(playing: Bool, color: NSColor) {
            let cg = color.cgColor
            for b in bars where b.backgroundColor != cg { b.backgroundColor = cg }
            guard playing != running else { return }
            apply(playing)
        }

        private func apply(_ playing: Bool) {
            running = playing
            let rest: [CGFloat] = [0.55, 1.0, 0.7, 0.85]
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
                    b.transform = CATransform3DMakeScale(1, rest[i], 1)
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
    @State private var titledWidth: CGFloat = 0
    @State private var iconsWidth: CGFloat = 0

    var body: some View {
        let n = model.geometry.notch
        VStack(spacing: 0) {
            // The strip beside the camera: tabs on the left, the menu bar's status on the right.
            // Each side gets exactly the room beside the camera, so nothing slides under it.
            let side = max(0, (model.size.width - n.width) / 2 - 20 - 12)
            HStack(spacing: 0) {
                tabBar(fit: tabFit(in: side))
                    .frame(width: side, alignment: .leading)
                    .clipped()
                    .background(alignment: .leading) { tabMeasures }
                Spacer(minLength: 0)
                Group {
                    if notchSettings.menuBarHidden {
                        // The full strip when it fits beside the camera, then a shorter one.
                        StatusStrip.fitting { model.showControls() }
                    }
                }
                .frame(width: side, alignment: .trailing)
                .clipped()
            }
            .padding(.horizontal, 20)
            .frame(height: max(n.height, 32))

            Group {
                if model.controls {
                    ControlsPanel(model: model)
                } else {
                switch model.tab {
                case .home: HomeTab(model: model)
                case .menus: MenusTab(model: model, menus: model.menus)
                case .tray: TrayTab()
                case .dictation: NotchDictationTab()
                case .settings: NotchSettingsTab(model: model)
                }
                }
            }
            .id(model.controls ? "controls" : model.tab.rawValue)
            .transition(.asymmetric(insertion: .opacity.combined(with: .offset(y: 8)), removal: .opacity))
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .animation(NotchMotion.fade, value: model.tab)
        .animation(NotchMotion.fade, value: model.controls)
    }

    /// The tabs' real widths, measured off screen: with the chosen tab's name, and icons only.
    /// Guessing from letter counts left the last tab under the camera on some Macs.
    private var tabMeasures: some View {
        ZStack(alignment: .leading) {
            tabBar(fit: (true, 12), matched: false).fixedSize().measured { titledWidth = $0 }
            tabBar(fit: (false, 10), matched: false).fixedSize().measured { iconsWidth = $0 }
        }
        .hidden()
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    /// How roomy the tabs can be beside the camera: the chosen one's name when it fits,
    /// then icons, then icons packed tighter until every tab clears the camera.
    private func tabFit(in side: CGFloat) -> (titles: Bool, pad: CGFloat) {
        guard titledWidth > 0, iconsWidth > 0 else { return (false, 7) }
        if titledWidth <= side { return (true, 12) }
        if iconsWidth <= side { return (false, 10) }
        // Each tab carries two pads, so shave them evenly until it fits.
        let count = CGFloat(max(1, notchSettings.tabs.count))
        return (false, max(3, 10 - (iconsWidth - side) / (2 * count)))
    }

    /// The tabs: the chosen one with its name when there's room, icons only when tight.
    private func tabBar(fit: (titles: Bool, pad: CGFloat), matched: Bool = true) -> some View {
        let titles = fit.titles, pad = fit.pad
        return HStack(spacing: 4) {
            ForEach(notchSettings.tabs) { t in
                let on = model.tab == t && !model.controls
                Button { model.select(t) } label: {
                    HStack(spacing: 6) {
                        Image(systemName: t.icon).font(.nook(size: 12, weight: .semibold))
                        if on && titles { Text(t.title).font(.nook(size: 12, weight: .semibold)).lineLimit(1).fixedSize() }
                    }
                    .padding(.horizontal, pad)
                    .frame(height: 24)
                    .foregroundColor(on ? .white : NotchStyle.secondary)
                    .background {
                        if on {
                            Capsule()
                                .fill(notchSettings.accentColor.opacity(0.32))
                                .overlay(Capsule().strokeBorder(notchSettings.accentColor.opacity(0.35), lineWidth: 0.5))
                                .matchedGeometryEffect(id: "tab", in: tabSpace, isSource: matched)
                        }
                    }
                    .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .help(t.title)
                .hoverGrow(1.06)
            }
        }
        .animation(NotchMotion.tabSlide, value: model.tab)
    }
}

/// How the notch moves. Every change starts slowly, speeds up and slows down again at
/// the end (a strong ease in and out); getting bigger also goes a little past its mark
/// and settles back, like a bubble.
/// (`Demo.classicMotion` brings back the motion from before build 58, only for a
/// side-by-side video made on the build machine.)
enum NotchMotion {
    private static let classic = Demo.classicMotion
    /// 1 everywhere but the build machine's slow-motion recording.
    private static let k = Demo.slow
    /// The strong ease in and out every move shares: slow start, quick middle, slow finish.
    private static func eased(_ duration: Double) -> Animation {
        .timingCurve(0.68, 0, 0.3, 1, duration: duration * k)
    }
    private static func spring(_ response: Double, _ damping: Double) -> Animation {
        .spring(response: response * k, dampingFraction: damping, blendDuration: 0.1 * k)
    }
    /// Getting bigger: eases out of rest, goes a little past the mark, then settles back.
    static var grow: Animation {
        if classic { return spring(0.36, 0.82) }
        if #available(macOS 14, *) { return Animation(EasedBubble(out: 0.48 * k, back: 0.34 * k)) }
        return spring(0.5, 0.62)
    }
    /// Getting smaller: eased, with no dip below the mark (that would show the camera).
    static let shrink = classic ? spring(0.36, 0.82) : eased(0.4)
    /// What's inside fades and swells in once the shape has started growing.
    static let contentIn = classic ? Animation.easeOut(duration: 0.22 * k).delay(0.06 * k) : eased(0.34).delay(0.1 * k)
    static let contentOut = classic ? Animation.easeIn(duration: 0.1 * k) : eased(0.16)
    /// Swapping one thing for another in place.
    static let fade = classic ? Animation.easeOut(duration: 0.18 * k) : eased(0.28)
    /// The highlight sliding between tabs.
    static let tabSlide = classic ? spring(0.3, 0.8) : spring(0.34, 0.68)
    /// The open notch's content arriving and leaving.
    static var openIn: AnyTransition {
        classic ? .opacity.combined(with: .offset(y: -10)) : .opacity.combined(with: .scale(scale: 0.94, anchor: .top))
    }
    static var openOut: AnyTransition {
        classic ? .opacity : .opacity.combined(with: .scale(scale: 0.97, anchor: .top))
    }
}

/// Colors used only inside the notch, where the background is always black.
enum NotchStyle {
    // Every value comes from the picked theme (Themes/Theme.swift); Nook's own look keeps
    // the values these always had.
    /// Secondary text: still easy to read (rule 13), never a faint grey.
    static var text: Color { ThemeStore.look.text }
    static var secondary: Color { ThemeStore.look.secondary }
    static var row: Color { ThemeStore.look.row }
    static var rowHover: Color { ThemeStore.look.rowHover }
    /// Cards sit a little lighter than the panel, so depth comes from light, not borders.
    static var card: Color { ThemeStore.look.card }
    static var cardRadius: CGFloat { ThemeStore.look.cardRadius }
    static var green: Color { ThemeStore.look.green }
    static var amber: Color { ThemeStore.look.amber }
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
                        .font(.nook(size: 12, weight: on ? .semibold : .medium))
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

/// Growth that starts slowly, speeds up, slows to a stop a little past its mark (the same
/// 8% or so the spring went past before), then eases back onto it.
@available(macOS 14, *)
struct EasedBubble: CustomAnimation {
    /// Time to reach the furthest point, and to settle back from it.
    var out = 0.48
    var back = 0.34
    var past = 0.08

    func animate<V: VectorArithmetic>(value: V, time: TimeInterval, context: inout AnimationContext<V>) -> V? {
        if time >= out + back { return nil }
        return value.scaled(by: Self.progress(time, out: out, back: back, past: past))
    }

    static func progress(_ t: Double, out: Double, back: Double, past: Double) -> Double {
        if t < out { return (1 + past) * easeInOut(t / out) }
        return 1 + past * (1 - easeInOut((t - out) / back))
    }

    /// Slow, fast, slow: cubic ease in and out.
    static func easeInOut(_ x: Double) -> Double {
        let x = min(max(x, 0), 1)
        return x < 0.5 ? 4 * x * x * x : 1 - pow(-2 * x + 2, 3) / 2
    }
}
