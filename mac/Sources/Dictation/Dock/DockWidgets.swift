import AppKit
import Combine
import SwiftUI

extension WidgetBoard {
    /// Widgets in Nook's dock. Empty until you add some, so they cost nothing until then.
    static let dock = WidgetBoard(name: "dock", defaults: [])
}

/// A widget in the dock: a tile the size of an app icon with the widget's icon and one live
/// detail. A click opens the whole widget just above it, in a panel drawn like the open notch.
/// The full widget exists only while that panel is open.
struct DockWidgetTile: View {
    let kind: WidgetKind
    let side: CGFloat
    let scale: CGFloat
    let accent: Color
    @EnvironmentObject var model: DockModel
    @ObservedObject private var popup = DockWidgetPopup.shared

    private var open: Bool { popup.kind == kind }
    private var hoverID: String { "widget-" + kind.rawValue }

    var body: some View {
        let s = scale
        let w = side * s
        return ZStack {
            RoundedRectangle(cornerRadius: w * 0.26, style: .continuous)
                .fill(open ? accent.opacity(0.28) : NotchStyle.card.opacity(1.6))
            DockGlance(kind: kind, side: w, accent: accent)
                .clipShape(RoundedRectangle(cornerRadius: w * 0.26, style: .continuous))
            RoundedRectangle(cornerRadius: w * 0.26, style: .continuous)
                .strokeBorder(open ? accent.opacity(0.9) : Color.white.opacity(0.1), lineWidth: open ? 1.5 : 1)
        }
        .frame(width: w * 0.92, height: w * 0.92)
        .frame(width: w, height: side, alignment: .bottom)
        .overlay(alignment: .top) {
            if model.hovered == hoverID && !open {
                DockNameTag(text: kind.title)
                    .offset(y: -side * (s - 1) - 34)
                    .transition(.opacity)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { DockWidgetPopup.shared.toggle(kind) }
        .onHover { over in
            if over { model.hovered = hoverID } else if model.hovered == hoverID { model.hovered = nil }
        }
        .overlay(DockRightClick { DockWidgetPopup.menu(for: kind) })
        .accessibilityElement()
        .accessibilityLabel(kind.title + " widget")
        .accessibilityAddTraits(.isButton)
        .help(kind.title)
    }
}

/// What a tile shows at a glance. Only widgets with a cheap, already-running source show
/// a live detail; the rest show their icon.
private struct DockGlance: View {
    let kind: WidgetKind
    let side: CGFloat
    let accent: Color

    var body: some View {
        switch kind {
        case .music: MusicGlance(side: side, accent: accent)
        case .battery: BatteryGlance(side: side, accent: accent)
        case .timer: TimerGlance(side: side, accent: accent)
        default: IconGlance(icon: kind.icon, side: side, accent: accent)
        }
    }
}

private struct IconGlance: View {
    let icon: String
    let side: CGFloat
    let accent: Color
    var detail: Text? = nil

    var body: some View {
        VStack(spacing: side * 0.04) {
            Image(systemName: icon)
                .font(.system(size: side * (detail == nil ? 0.38 : 0.3), weight: .semibold))
                .foregroundColor(accent)
            if let detail {
                detail
                    .font(.system(size: max(9, side * 0.2), weight: .semibold).monospacedDigit())
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
        }
        .padding(side * 0.08)
        .frame(width: side, height: side)
    }
}

private struct MusicGlance: View {
    @ObservedObject var music = NowPlaying.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if music.isPlaying, let art = music.artwork {
            Image(nsImage: art).resizable().aspectRatio(contentMode: .fill).frame(width: side, height: side)
        } else {
            IconGlance(icon: "music.note", side: side, accent: accent)
        }
    }
}

private struct BatteryGlance: View {
    @ObservedObject var battery = BatteryMonitor.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if let b = battery.state {
            IconGlance(icon: b.symbol, side: side, accent: accent, detail: Text("\(b.percent)%"))
        } else {
            IconGlance(icon: "powerplug.fill", side: side, accent: accent)
        }
    }
}

private struct TimerGlance: View {
    @ObservedObject var timer = NookTimer.shared
    let side: CGFloat
    let accent: Color

    var body: some View {
        if let end = timer.endsAt, end > Date() {
            IconGlance(icon: "timer", side: side, accent: accent,
                       detail: Text(timerInterval: Date()...end, countsDown: true))
        } else if let left = timer.pausedLeft {
            IconGlance(icon: "pause.fill", side: side, accent: accent,
                       detail: Text(Duration.seconds(left).formatted(.time(pattern: .minuteSecond))))
        } else {
            IconGlance(icon: "timer", side: side, accent: accent)
        }
    }
}

/// The open widget, above the dock. One panel at a time; it's made when opened and
/// thrown away when closed, so a widget like Mirror holds nothing once you click away.
final class DockWidgetPopup: ObservableObject {
    static let shared = DockWidgetPopup()
    /// The widget that's open, if any.
    @Published private(set) var kind: WidgetKind?
    /// Set at launch, for the widgets that dictate.
    var dictator: Dictator?

    private var panel: PopupPanel?
    private var monitors: [Any] = []
    /// A click outside closes the panel before the tile's own click arrives; this keeps
    /// a click on the open widget's own tile from opening it straight back up.
    private var lastClosed: (kind: WidgetKind, at: Date)?

    static let margin: CGFloat = 40
    static let padding: CGFloat = 14
    static let radius: CGFloat = 26

    func toggle(_ k: WidgetKind) {
        if kind == k { close(); return }
        if let c = lastClosed, c.kind == k, Date().timeIntervalSince(c.at) < 0.35 { return }
        show(k)
    }

    /// The size the widget gets: the same width as on Home, and Home's card height.
    static func size(_ k: WidgetKind) -> CGSize {
        let h = max(170, CGFloat(FeatureSettings.shared.homeHeight) - 64)
        return CGSize(width: WidgetHost.notch.width(k), height: h)
    }

    /// Opens `k`. `x` is where to centre it; the pointer when left out.
    func show(_ k: WidgetKind, x atX: CGFloat? = nil) {
        close()
        guard let screen = NSScreen.screens.first, let dictator else { return }
        let content = Self.size(k)
        let size = CGSize(width: content.width + 2 * (Self.padding + Self.margin),
                          height: content.height + 2 * (Self.padding + Self.margin))
        let f = screen.frame
        // Centred over the pointer (the tile just clicked), kept on screen, just above the dock.
        let dockTop = f.minY + DockController.bottomGap + DockController.shared.state.side + DockView.pad * 2
        var x = (atX ?? NSEvent.mouseLocation.x) - size.width / 2
        x = min(max(x, f.minX - Self.margin + 8), f.maxX - size.width + Self.margin - 8)
        let y = dockTop + 10 - Self.margin
        let p = PopupPanel(content: DockWidgetPanel(kind: k, content: content)
            .environmentObject(dictator)
            .environmentObject(AppSettings.shared)
            .environmentObject(ModelStore.shared)
            .environmentObject(History.shared)
            .environmentObject(NotchSettings.shared)
            .environment(\.colorScheme, .dark))
        p.setFrame(NSRect(x: x, y: y, width: size.width, height: size.height), display: true)
        p.orderFrontRegardless()
        p.makeKey()
        panel = p
        kind = k
        DockController.shared.state.menuOpen = true
        watch()
    }

    func close() {
        guard let k = kind else { return }
        lastClosed = (k, Date())
        for m in monitors { NSEvent.removeMonitor(m) }
        monitors = []
        panel?.orderOut(nil)
        panel?.contentView = nil
        panel = nil
        kind = nil
        DockController.shared.state.menuOpen = false
    }

    /// Closes on a click anywhere else, in any app, or on Escape.
    private func watch() {
        if let m = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown], handler: { [weak self] _ in
            DispatchQueue.main.async { self?.close() }
        }) { monitors.append(m) }
        if let m = NSEvent.addLocalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown, .keyDown], handler: { [weak self] e in
            guard let self else { return e }
            if e.type == .keyDown {
                if e.keyCode == 53 { self.close(); return nil }
                return e
            }
            if e.window !== self.panel { self.close() }
            return e
        }) { monitors.append(m) }
    }

    /// Right-click on a dock widget.
    static func menu(for k: WidgetKind) -> NSMenu {
        let menu = NSMenu()
        if !WidgetBoard.home.contains(k) {
            menu.addItem(DockMenuItem("Move to the notch") {
                shared.close()
                WidgetBoard.dock.remove(k)
                WidgetBoard.home.add(k)
            })
        }
        menu.addItem(DockMenuItem("Remove from Dock") {
            shared.close()
            WidgetBoard.dock.remove(k)
        })
        return menu
    }
}

/// The open widget, drawn the way the open notch is drawn: the notch's black or glass,
/// its corner radius and shadow, white text and the accent.
private struct DockWidgetPanel: View {
    let kind: WidgetKind
    let content: CGSize
    @ObservedObject var notch = NotchSettings.shared
    @ObservedObject var dock = DockSettings.shared
    @State private var shown = false

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: DockWidgetPopup.radius, style: .continuous)
        let glass = dock.effectiveStyle == .glass
        WidgetView(kind: kind, host: .dock, close: { DockWidgetPopup.shared.close() })
            .frame(width: content.width, height: content.height)
            .padding(DockWidgetPopup.padding)
            .background {
                if glass {
                    GlassFill(opacity: dock.effectiveOpacity, radius: DockWidgetPopup.radius)
                } else {
                    Color.black
                }
            }
            .clipShape(shape)
            .overlay {
                if glass {
                    shape.stroke(LinearGradient(colors: [.white.opacity(0.26), .white.opacity(0.06)],
                                                startPoint: .top, endPoint: .bottom), lineWidth: 1)
                }
            }
            .shadow(color: .black.opacity(glass ? 0.2 : 0.4), radius: 24, y: 12)
            // Grows up out of the dock, eased, no bounce.
            .scaleEffect(shown ? 1 : 0.94, anchor: .bottom)
            .opacity(shown ? 1 : 0)
            .offset(y: shown ? 0 : 8)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .foregroundColor(.white)
            .tint(notch.accent.color)
            .accentColor(notch.accent.color)
            .onAppear { withAnimation(.easeOut(duration: 0.22)) { shown = true } }
    }
}

/// The open widget's window. It can take the keyboard (quick capture, to-dos, replies)
/// without making Nook the active app.
private final class PopupPanel: NSPanel {
    init<V: View>(content: V) {
        super.init(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        isFloatingPanel = true
        level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.dockWindow)) + 1)
        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        hidesOnDeactivate = false
        isMovable = false
        isReleasedWhenClosed = false
        collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary, .ignoresCycle]
        let host = FirstClickHostingView(rootView: content)
        host.sizingOptions = []
        contentView = host
    }
    override var canBecomeKey: Bool { true }
    override var canBecomeMain: Bool { false }
}

/// Settings > Dock > Widgets: which widgets sit in the dock, in order.
struct DockWidgetList: View {
    @ObservedObject var board = WidgetBoard.dock
    @ObservedObject var home = WidgetBoard.home

    private var ordered: [WidgetKind] { board.kinds + board.available }

    var body: some View {
        Section {
            ForEach(ordered) { kind in
                HStack(spacing: 10) {
                    Image(systemName: kind.icon).frame(width: 18).foregroundColor(.secondary)
                    Toggle(isOn: Binding(get: { board.contains(kind) }, set: { board.set(kind, on: $0) })) {
                        Text(kind.title)
                        Text(home.contains(kind) ? kind.blurb + " Also on Home; both share one copy of its data." : kind.blurb)
                    }
                    if board.contains(kind) {
                        ControlGroup {
                            Button { board.move(kind, by: -1) } label: { Image(systemName: "chevron.left") }
                                .help("Move left")
                            Button { board.move(kind, by: 1) } label: { Image(systemName: "chevron.right") }
                                .help("Move right")
                        }
                        .controlSize(.small)
                        .fixedSize()
                    }
                }
            }
        } header: {
            Text("Widgets in the dock")
        } footer: {
            Text("Each widget is a tile beside your apps. Click it to open the whole widget above the dock; "
                 + "click anywhere else to close it. Right-click a tile to move it to the notch.")
                .font(.caption).foregroundColor(.secondary)
        }
    }
}

/// Mute and deafen beside Discord's icon, there only while Discord is open. Each sends
/// Discord its own shortcut, so it works while you're in another app. Discord doesn't
/// say whether you're muted, so they're toggles; the button lights up briefly to show
/// the press went through.
struct DiscordVoiceTile: View {
    let side: CGFloat
    let accent: Color
    let app: () -> NSRunningApplication?
    @EnvironmentObject var model: DockModel
    @State private var lit: String?

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: side * 0.26, style: .continuous)
        HStack(spacing: side * 0.12) {
            button("Mute", icon: "mic.slash.fill") { DiscordControl.toggleMute($0) }
            button("Deafen", icon: "headphones") { DiscordControl.toggleDeafen($0) }
        }
        .frame(width: DockView.voiceWidth(side) * 0.94, height: side * 0.92)
        .background(shape.fill(NotchStyle.card.opacity(1.6)))
        .overlay(shape.strokeBorder(Color.white.opacity(0.1), lineWidth: 1))
        .frame(width: DockView.voiceWidth(side), height: side, alignment: .bottom)
        .overlay(alignment: .top) {
            if let l = lit ?? (model.hovered?.hasPrefix("discord-") == true ? hoverText : nil) {
                DockNameTag(text: l).offset(y: -34).transition(.opacity)
            }
        }
        .animation(.easeOut(duration: 0.2), value: lit)
    }

    private var hoverText: String? {
        switch model.hovered {
        case "discord-Mute": return "Mute or unmute in Discord"
        case "discord-Deafen": return "Deafen or undeafen in Discord"
        default: return nil
        }
    }

    private func button(_ title: String, icon: String, _ press: @escaping (NSRunningApplication) -> Void) -> some View {
        let on = lit?.hasPrefix(title) == true
        return Button {
            guard let a = app() else { return }
            press(a)
            lit = AXIsProcessTrusted() ? "\(title) toggled in Discord" : "Allow Accessibility in Settings > Dock first"
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) { if lit?.hasPrefix(title) == true || lit?.hasPrefix("Allow") == true { lit = nil } }
        } label: {
            VStack(spacing: 1) {
                Image(systemName: icon)
                    .font(.system(size: side * 0.3, weight: .semibold))
                    .foregroundColor(on ? .white : accent)
                    .frame(width: side * 0.56, height: side * 0.56)
                    .background(Circle().fill(on ? accent : Color.white.opacity(0.08)))
                Text(title)
                    .font(.system(size: max(8, side * 0.17), weight: .medium))
                    .foregroundColor(NotchStyle.secondary)
                    .lineLimit(1)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(PressGrow())
        .onHover { over in
            let id = "discord-" + title
            if over { model.hovered = id } else if model.hovered == id { model.hovered = nil }
        }
        .accessibilityLabel("\(title) or un\(title.lowercased()) in Discord")
    }
}
