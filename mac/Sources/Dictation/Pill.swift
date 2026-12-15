import AppKit
import SwiftUI

/// What the floating pill shows.
final class PillModel: ObservableObject {
    enum Phase: Equatable {
        case hidden
        case listening(handsFree: Bool)
        case working
        case message(String, isError: Bool)
    }
    @Published var phase: Phase = .hidden {
        didSet {
            if case .listening = phase {
                if case .listening = oldValue {} else { startedAt = Date() }
            }
        }
    }
    @Published var level: Float = 0
    /// 22 bars on show, plus one more sliding in from the right.
    @Published var levels: [Float] = Array(repeating: 0, count: 23)
    /// When the newest level came in. Nil when the bars are still.
    @Published var pushedAt: Date?
    /// About how often levels arrive, so the bars glide between them.
    var interval: TimeInterval = 0.1
    @Published var micName = ""
    @Published var hotkeyName = "Right Option"
    /// When listening began, for the timer.
    @Published var startedAt = Date()
    /// The last few words heard so far, when live text is on.
    @Published var liveText = ""

    func push(_ level: Float) {
        let now = Date()
        if let last = pushedAt {
            interval = interval * 0.75 + min(0.3, max(0.016, now.timeIntervalSince(last))) * 0.25
        }
        pushedAt = now
        self.level = level
        levels.removeFirst()
        levels.append(level)
    }

    func resetLevels() {
        level = 0
        pushedAt = nil
        levels = Array(repeating: 0, count: levels.count)
    }
}

/// The small dark capsule near the bottom of the screen.
///
/// - Listening: a breathing red dot, the voice as a waveform, and a timer.
///   Hands-free shows which key finishes.
/// - Writing: three dots that ripple while the model works.
/// - Done or a problem: a check or a warning with one short line.
struct PillView: View {
    @ObservedObject var model: PillModel
    /// The notch's look: Black or Glass, and the accent colour for the listening effect.
    @ObservedObject var notch = NotchSettings.shared

    private var themed: Bool { notch.useNotch }
    private var glass: Bool { themed && notch.style == .glass }
    private var accent: Color? { themed ? notch.accent.color : nil }

    var body: some View {
        content
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .frame(height: 36)
            .background(
                ZStack {
                    if glass {
                        // The same glass as the open notch, at the same Glass setting.
                        GlassFill(opacity: notch.glassOpacity, radius: 18)
                    } else {
                        VisualEffect(material: .hudWindow)
                        Color.black.opacity(themed ? 0.92 : 0.55)
                    }
                }
                .clipShape(Capsule())
            )
            .overlay(Capsule().strokeBorder(Color.white.opacity(glass ? 0.28 : 0.14), lineWidth: 1))
            .shadow(color: .black.opacity(0.22), radius: 16, y: 6)
            .fixedSize()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .environment(\.colorScheme, .dark)
            .animation(.spring(response: 0.32, dampingFraction: 0.82), value: model.phase)
    }

    @ViewBuilder private var content: some View {
        HStack(spacing: 10) {
            switch model.phase {
            case .hidden:
                EmptyView()
            case .listening(let handsFree):
                PulsingDot(color: accent)
                Waveform(levels: model.levels, pushedAt: model.pushedAt, interval: model.interval, color: accent ?? .white)
                TimelineView(.periodic(from: model.startedAt, by: 1)) { ctx in
                    Text(Self.clock(ctx.date.timeIntervalSince(model.startedAt)))
                        .font(.system(size: 12, weight: .semibold).monospacedDigit())
                        .foregroundColor(.white.opacity(0.9))
                }
                if handsFree {
                    separator
                    HStack(spacing: 5) {
                        KeyCap(label: Self.keySymbol(model.hotkeyName), dark: true)
                        Text("to finish").font(.system(size: 11, weight: .medium)).foregroundColor(.white.opacity(0.7))
                    }
                }
                if !model.liveText.isEmpty {
                    separator
                    Text(model.liveText)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.85))
                        .lineLimit(1)
                        .truncationMode(.head)
                        .frame(maxWidth: handsFree ? 190 : 260, alignment: .trailing)
                } else if !handsFree && !model.micName.isEmpty {
                    separator
                    Text(model.micName)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                        .lineLimit(1)
                        .frame(maxWidth: 140)
                }
            case .working:
                ThinkingDots()
                Text("Writing").font(.system(size: 12, weight: .semibold))
            case .message(let text, let isError):
                Image(systemName: isError ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(isError ? Color(red: 1, green: 0.78, blue: 0.35) : Color(red: 0.45, green: 0.85, blue: 0.6))
                Text(text)
                    .font(.system(size: 12, weight: .medium))
                    .lineLimit(2)
                    .frame(maxWidth: 340, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        // Fade the row as one layer, so overlapping parts don't show through.
        .compositingGroup()
        .transition(.opacity.combined(with: .scale(scale: 0.96)).combined(with: .offset(y: 4)))
    }

    private var separator: some View {
        Divider().frame(height: 14).overlay(Color.white.opacity(0.2))
    }

    static func clock(_ s: TimeInterval) -> String {
        let t = max(0, Int(s))
        return String(format: "%d:%02d", t / 60, t % 60)
    }

    static func keySymbol(_ name: String) -> String {
        switch name {
        case "Right Option": return "⌥"
        case "Right Command": return "⌘"
        default: return name
        }
    }
}

/// A red dot that gently breathes while the mic is open.
struct PulsingDot: View {
    /// Nil keeps the usual red.
    var color: Color? = nil
    @State private var on = false
    var body: some View {
        ZStack {
            Circle().fill((color ?? .red).opacity(0.35)).frame(width: 14, height: 14).scaleEffect(on ? 1 : 0.6)
            Circle().fill(color ?? Color(red: 1, green: 0.27, blue: 0.27)).frame(width: 8, height: 8)
        }
        .frame(width: 14, height: 14)
        .onAppear {
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { on = true }
        }
    }
}

/// Bars mirrored around the middle, newest on the right, older ones fading out.
struct Waveform: View {
    let levels: [Float]
    let pushedAt: Date?
    let interval: TimeInterval
    var color: Color = .white
    private let barW: CGFloat = 2.5
    private let gap: CGFloat = 2

    /// Levels arrive about ten times a second; the bars glide left between
    /// them at the screen's frame rate instead of jumping a step each time.
    var body: some View {
        let slots = max(1, levels.count - 1)
        TimelineView(.animation(minimumInterval: nil, paused: pushedAt == nil)) { ctx in
            let slide: CGFloat = pushedAt.map {
                CGFloat(min(1, max(0, ctx.date.timeIntervalSince($0) / max(0.016, interval))))
            } ?? 1
            Canvas { g, size in
                let step = barW + gap
                for (i, l) in levels.enumerated() {
                    let pos = CGFloat(i) - slide // 0 = left edge, slots - 1 = right edge
                    if pos < -1 || pos > CGFloat(slots - 1) { continue }
                    let v = CGFloat(sqrt(max(0, min(1, l))))
                    let h = 3 + v * 17
                    // Newer bars are brighter; the oldest fade out on an eased curve.
                    let age = DS.ease(pos / CGFloat(max(1, slots - 1)))
                    let edge = DS.ease((pos + 1) / 3)
                    let rect = CGRect(x: pos * step, y: (size.height - h) / 2, width: barW, height: h)
                    g.fill(Path(roundedRect: rect, cornerRadius: barW / 2),
                           with: .color(color.opacity(Double((0.3 + 0.65 * age) * edge))))
                }
            }
        }
        .frame(width: CGFloat(slots) * (barW + gap) - gap, height: 20)
    }
}

/// Three dots rising one after another.
struct ThinkingDots: View {
    var body: some View {
        TimelineView(.animation) { ctx in
            let t = ctx.date.timeIntervalSinceReferenceDate
            HStack(spacing: 4) {
                ForEach(0..<3) { i in
                    let phase = sin((t * 6) - Double(i) * 0.8)
                    Circle()
                        .fill(Color.white.opacity(0.55 + 0.45 * max(0, phase)))
                        .frame(width: 6, height: 6)
                        .offset(y: -3 * max(0, phase))
                }
            }
            .frame(height: 14)
        }
    }
}

/// A keyboard key, drawn small: used to show which key does what.
struct KeyCap: View {
    let label: String
    var dark = false
    var body: some View {
        Text(label)
            .font(.system(size: 11, weight: .semibold, design: .rounded))
            .padding(.horizontal, 6)
            .frame(minWidth: 20, minHeight: 18)
            .background(
                RoundedRectangle(cornerRadius: 5)
                    .fill(dark ? Color.white.opacity(0.14) : Color(nsColor: .controlBackgroundColor))
                    .shadow(color: .black.opacity(dark ? 0 : 0.18), radius: 0, y: 1)
            )
            .overlay(RoundedRectangle(cornerRadius: 5).strokeBorder(Color.primary.opacity(dark ? 0 : 0.15), lineWidth: 0.5))
    }
}

/// AppKit's blurred, translucent background, for SwiftUI.
struct VisualEffect: NSViewRepresentable {
    var material: NSVisualEffectView.Material
    func makeNSView(context: Context) -> NSVisualEffectView {
        let v = NSVisualEffectView()
        v.material = material
        v.blendingMode = .behindWindow
        v.state = .active
        return v
    }
    func updateNSView(_ v: NSVisualEffectView, context: Context) { v.material = material }
}

/// A small window at the bottom of the screen that never takes focus,
/// so the app you're typing into stays in front.
final class PillPanel: NSPanel {
    let model = PillModel()
    private var hideWork: DispatchWorkItem?
    /// Set while fadeOut() runs; a new show() clears it so the fade doesn't hide it.
    private var fading = false

    init() {
        super.init(contentRect: NSRect(x: 0, y: 0, width: 560, height: 72),
                   styleMask: [.borderless, .nonactivatingPanel],
                   backing: .buffered, defer: true)
        isFloatingPanel = true
        level = .statusBar
        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        ignoresMouseEvents = true
        hidesOnDeactivate = false
        collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        contentView = NSHostingView(rootView: PillView(model: model))
    }

    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }

    func show(_ phase: PillModel.Phase, autoHideAfter seconds: Double? = nil) {
        hideWork?.cancel()
        if NotchSettings.shared.useNotch && NotchSettings.shared.dictationInNotch {
            // The notch shows dictation: keep the model current, never the window.
            if isVisible { orderOut(nil) }
            model.phase = phase
            if let s = seconds, phase != .hidden {
                let w = DispatchWorkItem { [weak self] in self?.show(.hidden) }
                hideWork = w
                DispatchQueue.main.asyncAfter(deadline: .now() + s, execute: w)
            }
            return
        }
        if phase == .hidden {
            fadeOut()
            return
        }
        let wasHidden = !isVisible || model.phase == .hidden
        fading = false
        model.phase = phase
        if wasHidden {
            placeOnActiveScreen()
            alphaValue = 0
            orderFrontRegardless()
        }
        NSAnimationContext.runAnimationGroup { ctx in
            ctx.duration = 0.12
            animator().alphaValue = 1
        }
        if let s = seconds {
            let w = DispatchWorkItem { [weak self] in self?.show(.hidden) }
            hideWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + s, execute: w)
        }
    }

    /// Fades out showing the last state, then hides. A new show() during the fade wins.
    private func fadeOut() {
        guard isVisible, model.phase != .hidden else {
            model.phase = .hidden
            orderOut(nil)
            return
        }
        fading = true
        NSAnimationContext.runAnimationGroup({ ctx in
            ctx.duration = 0.15
            animator().alphaValue = 0
        }, completionHandler: { [weak self] in
            guard let self = self, self.fading else { return }
            self.fading = false
            self.model.phase = .hidden
            self.orderOut(nil)
            self.alphaValue = 1
        })
    }

    private func placeOnActiveScreen() {
        let mouse = NSEvent.mouseLocation
        let screen = NSScreen.screens.first { NSMouseInRect(mouse, $0.frame, false) } ?? NSScreen.main
        guard let vf = screen?.visibleFrame else { return }
        let size = frame.size
        guard NotchSettings.shared.dictationPlace == .pointer || !NotchSettings.shared.useNotch else {
            setFrameOrigin(NSPoint(x: vf.midX - size.width / 2, y: vf.minY + 28))
            return
        }
        // Centred just under the pointer (the pill sits in the middle of this window),
        // above it near the bottom of the screen, and never past an edge.
        let gap: CGFloat = 30
        var y = mouse.y - gap - size.height / 2 - 4
        if y < vf.minY { y = mouse.y + gap - size.height / 2 + 4 }
        y = min(max(y, vf.minY), vf.maxY - size.height)
        let x = min(max(mouse.x - size.width / 2, vf.minX), vf.maxX - size.width)
        setFrameOrigin(NSPoint(x: x, y: y))
    }
}
