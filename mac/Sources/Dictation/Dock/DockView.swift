import AppKit
import SwiftUI
import UniformTypeIdentifiers

/// The dock itself: one glass shape with the icons sitting on it.
///
/// The window is sized once for full magnification and never changes while you hover;
/// only the drawn icons grow, the same trick that keeps the notch smooth.
struct DockView: View {
    @ObservedObject var model: DockModel
    @ObservedObject var settings = DockSettings.shared
    @ObservedObject var notch = NotchSettings.shared
    @ObservedObject var widgets = WidgetBoard.dock
    @ObservedObject var themes = ThemeStore.shared
    /// Shown, or slid away at the bottom edge.
    @ObservedObject var state: DockController.State
    /// Where the pointer is across the window, for magnification.
    @State private var pointerX: CGFloat?

    static let pad: CGFloat = 8
    /// Extra room at the two round ends, so the end icons sit inside the curve.
    static let hpad: CGFloat = 12
    static let gap: CGFloat = 4
    static let magnifyBy: CGFloat = 0.45
    static let reach: CGFloat = 2.6
    static let dividerWidth: CGFloat = 9

    init(model: DockModel, state: DockController.State) {
        self.model = model
        self.state = state
    }

    private var side: CGFloat { state.side }

    /// Everything in the dock, left to right.
    private enum Slot: Identifiable {
        case app(DockModel.Item), widget(WidgetKind), discordVoice(DockModel.Item), divider(Int), trash
        var id: String {
            switch self {
            case .app(let i): return i.id
            case .widget(let k): return "widget-" + k.rawValue
            case .discordVoice: return "discord-voice"
            case .divider(let n): return "divider\(n)"
            case .trash: return "trash"
            }
        }
    }

    private var slots: [Slot] {
        let discord = model.openDiscord
        // Discord's voice buttons sit right after Discord's own icon.
        func apps(_ items: [DockModel.Item]) -> [Slot] {
            items.flatMap { i -> [Slot] in i.id == discord?.id ? [.app(i), .discordVoice(i)] : [.app(i)] }
        }
        var out = apps(model.pinned)
        if !model.others.isEmpty { out.append(.divider(0)); out += apps(model.others) }
        out.append(.divider(1))
        if !widgets.kinds.isEmpty {
            out += widgets.kinds.map(Slot.widget)
            out.append(.divider(2))
        }
        out.append(.trash)
        return out
    }

    private func width(_ s: Slot) -> CGFloat {
        switch s {
        case .divider: return Self.dividerWidth
        case .discordVoice: return Self.voiceWidth(side)
        case .widget(let k): return Self.unitWidth(k.dockUnits, side)
        default: return side
        }
    }

    /// Discord's buttons take the room of two icons and the gap between them.
    static func voiceWidth(_ side: CGFloat) -> CGFloat { unitWidth(2, side) }

    /// How many icons' room a slot takes, for the dock's width.
    private func units(_ s: Slot) -> Int {
        switch s {
        case .divider: return 0
        case .discordVoice: return 2
        case .widget(let k): return k.dockUnits
        default: return 1
        }
    }

    /// The dock's width with nothing magnified.
    static func baseWidth(icons: Int, dividers: Int, side: CGFloat) -> CGFloat {
        let n = icons + dividers
        return hpad * 2 + CGFloat(icons) * side + CGFloat(dividers) * dividerWidth + gap * CGFloat(max(n - 1, 0))
    }

    var body: some View {
        GeometryReader { g in
            let list = slots
            let scales = scales(for: list, windowWidth: g.size.width)
            VStack(spacing: 0) {
                Spacer(minLength: 0)
                if state.shown {
                    dock(list, scales)
                        .transition(.offset(y: attached ? side + Self.pad * 2 + 24 : 16).combined(with: .opacity))
                }
            }
            .padding(.bottom, DockController.bottomGap)
            .frame(width: g.size.width, height: g.size.height)
        }
        .coordinateSpace(name: "win")
        .onContinuousHover(coordinateSpace: .named("win")) { phase in
            switch phase {
            case .active(let p): pointerX = settings.magnify && state.shown ? p.x : nil
            case .ended: pointerX = nil
            }
        }
        .animation(.easeOut(duration: 0.22), value: state.shown)
        .environment(\.colorScheme, .dark)
    }

    /// Each slot's growth, from where it sits with nothing magnified, so the icons don't
    /// chase the pointer as the dock widens (the macOS Dock works the same way).
    private func scales(for list: [Slot], windowWidth: CGFloat) -> [CGFloat] {
        guard let p = pointerX else { return Array(repeating: 1, count: list.count) }
        let icons = list.reduce(0) { $0 + units($1) }
        var x = (windowWidth - Self.baseWidth(icons: icons, dividers: list.count - icons, side: side)) / 2 + Self.hpad
        return list.map { s in
            let w = width(s)
            defer { x += w + Self.gap }
            switch s {
            case .divider, .discordVoice: return 1
            case .widget(let k) where k.dockUnits > 1: return 1
            default: break
            }
            let d = abs(p - (x + w / 2)) / (side + Self.gap)
            guard d < Self.reach else { return 1 }
            let t = 1 - d / Self.reach
            return 1 + Self.magnifyBy * t * t * (3 - 2 * t) // smoothstep, rule 6
        }
    }

    private func dock(_ list: [Slot], _ scales: [CGFloat]) -> some View {
        HStack(alignment: .bottom, spacing: Self.gap) {
            ForEach(Array(list.enumerated()), id: \.element.id) { i, slot in
                switch slot {
                case .app(let item):
                    DockIcon(item: item, side: side, scale: scales[i], accent: notch.accentColor)
                        .environmentObject(model)
                case .widget(let kind):
                    DockWidgetTile(kind: kind, side: side, scale: scales[i], accent: notch.accentColor)
                        .environmentObject(model)
                case .discordVoice(let item):
                    DiscordVoiceTile(side: side, accent: notch.accentColor,
                                     app: { model.runningApp(item) })
                        .environmentObject(model)
                case .divider:
                    divider
                case .trash:
                    DockTrash(side: side, scale: scales[i]).environmentObject(model)
                }
            }
        }
        .padding(.vertical, Self.pad)
        .padding(.horizontal, Self.hpad)
        .background(alignment: .bottom) {
            GeometryReader { g in background(width: g.size.width) }
        }
        .onHover { over in
            state.pointerInside(over)
            Ambience.shared.hold(over)
        }
        .animation(.easeOut(duration: 0.12), value: pointerX)
        .compositingGroup()
    }

    private var attached: Bool { settings.shape == .attached }
    private var theme: NookTheme { themes.theme }
    private var glass: Bool { settings.effectiveStyle == .glass && theme == .standard }
    /// The flare where the sides curve into the screen's edge, as at the top of the notch.
    /// Only in black: glass meets the edge squarely, as the open notch's glass does.
    private var flare: CGFloat { attached && !glass ? 14 : 0 }
    private func radius(_ h: CGFloat) -> CGFloat { attached ? min(22, h / 2) : h / 2 }

    /// Drawn the way the notch is drawn: black or the notch's glass, with the notch's own glow
    /// (the Brim) along the top edge. Joined to the bottom edge it is the notch upside down.
    private func background(width w: CGFloat) -> some View {
        let h = side + Self.pad * 2
        let r = radius(h)
        let shape = DockOutline(attached: attached, flare: flare, radius: r)
        return ZStack(alignment: .top) {
            if theme != .standard {
                ThemeFill(theme: theme)
            } else if glass {
                // Taller than the dock when joined to the edge, so its bottom corners sit off screen.
                GlassFill(opacity: settings.effectiveOpacity, radius: r)
                    .frame(width: w, height: attached ? h + r + 2 : h)
            } else {
                Color.black
            }
        }
        .frame(width: w + 2 * flare, height: h, alignment: .top)
        .clipShape(shape)
        .ambience(AmbientSlot.spots(.panel, theme).map { spot in
            var s = spot
            s.corner = r
            s.clips = true
            return s
        })
        .overlay {
            if theme != .standard {
                ThemeEdge(theme: theme, shape: shape)
                ThemeTrim(theme: theme, inner: shape).padding(6)
                ThemeCrest(theme: theme).frame(maxHeight: .infinity, alignment: .top).offset(y: -3.5)
            }
        }
        .overlay {
            if glass {
                // The glass's edge light, brightest on top.
                shape.stroke(LinearGradient(colors: [.white.opacity(0.26), .white.opacity(attached ? 0 : 0.06)],
                                            startPoint: .top, endPoint: .bottom), lineWidth: 1)
            }
        }
        .background(alignment: .bottom) { glow(width: w, height: h) }
        .shadow(color: themes.look.shadow.opacity(glass ? 0 : 0.35), radius: 20, y: attached ? -2 : 8)
        .frame(width: w, height: h, alignment: .bottom)
    }

    /// The notch's glow: same accent, strength and motion as under the notch. When the notch
    /// is set to stay still, a still glow; nothing then animates at all.
    @ViewBuilder private func glow(width w: CGFloat, height h: CGFloat) -> some View {
        let accent = notch.accentColor
        if settings.glow && attached && notch.motion.glows {
            BreathingGlow(color: NSColor(accent), motion: notch.motion, strength: notch.glowStrength,
                          edge: h, width: w, upward: true)
                .frame(width: w + 60, height: h + 44)
                .allowsHitTesting(false)
        } else if settings.glow {
            // Still light: a thin accent line along the outer edge, and a soft wash beyond it.
            ZStack(alignment: attached ? .top : .bottom) {
                Capsule()
                    .fill(accent.opacity(0.5))
                    .frame(width: max(20, w - radius(h) * 2), height: 10)
                    .blur(radius: 12)
                    .offset(y: attached ? -8 : 8)
                Capsule()
                    .fill(accent)
                    .frame(width: max(20, w - radius(h) * 2), height: 1.5)
                    .shadow(color: accent, radius: 3)
                    .offset(y: attached ? -0.5 : 0.5)
            }
            .frame(width: w, height: h, alignment: attached ? .top : .bottom)
            .allowsHitTesting(false)
        }
    }

    private var divider: some View {
        Capsule()
            .fill(Color.white.opacity(0.25))
            .frame(width: 1, height: side * 0.7)
            .frame(width: Self.dividerWidth, height: side, alignment: .center)
    }
}

/// The dock's outline: the notch's shape turned upside down when it's joined to the bottom
/// edge, or a pill when it floats.
struct DockOutline: Shape {
    var attached: Bool
    var flare: CGFloat
    var radius: CGFloat

    func path(in r: CGRect) -> Path {
        guard attached else { return Capsule(style: .continuous).path(in: r) }
        let flip = CGAffineTransform(a: 1, b: 0, c: 0, d: -1, tx: 0, ty: r.minY + r.maxY)
        return NotchShape(top: flare, bottom: radius).path(in: r).applying(flip)
    }
}

/// One app: its icon, a dot when it's open, its badge, and its name while pointed at.
private struct DockIcon: View {
    let item: DockModel.Item
    let side: CGFloat
    let scale: CGFloat
    let accent: Color
    @EnvironmentObject var model: DockModel
    @State private var targeted = false

    var body: some View {
        let s = scale
        return ZStack(alignment: .bottom) {
                Image(nsImage: DockIcons.icon(item.id, side: side * (1 + DockView.magnifyBy)))
                    .resizable()
                    .interpolation(.high)
                    .frame(width: side * s, height: side * s)
                    .brightness(targeted ? 0.12 : 0)
                    .overlay(alignment: .topTrailing) { badge(s) }
                    .frame(width: side * s, height: side, alignment: .bottom)
                    .overlay(alignment: .top) {
                        if model.hovered == item.id {
                            DockNameTag(text: item.name)
                                .offset(y: -side * (s - 1) - 34)
                                .transition(.opacity)
                        }
                    }
                // Open apps get a short accent light under them (wider for the app in front).
                Capsule()
                    .fill(accent)
                    .frame(width: side * (item.front ? 0.42 : 0.24), height: 3)
                    .shadow(color: accent.opacity(0.9), radius: 3)
                    .opacity(item.running ? (item.front ? 1 : 0.7) : 0)
                    .offset(y: DockView.pad - 3)
                    .animation(.easeOut(duration: 0.2), value: item.front)
        }
        .frame(width: side * s, height: side)
        .contentShape(Rectangle())
        .onTapGesture { model.open(item) }
        .onHover { over in
            if over { model.hovered = item.id } else if model.hovered == item.id { model.hovered = nil }
        }
        .overlay(DockRightClick { DockController.shared.menu(for: item) })
        .onDrop(of: [.fileURL, .plainText], isTargeted: $targeted) { providers in drop(providers) }
        .onDrag {
            NSItemProvider(object: (DockController.dragPrefix + item.id) as NSString)
        }
        .accessibilityElement()
        .accessibilityLabel(item.name + (item.running ? ", open" : "") + (item.badge.map { ", \($0) new" } ?? ""))
        .accessibilityAddTraits(.isButton)
        .help(item.name)
    }

    @ViewBuilder private func badge(_ s: CGFloat) -> some View {
        if let b = item.badge {
            Text(b == "•" || b.isEmpty ? " " : b)
                .font(.nook(size: 11, weight: .semibold))
                .foregroundColor(.white)
                .lineLimit(1)
                .fixedSize()
                .padding(.horizontal, 5)
                .frame(minWidth: 18, minHeight: 18)
                .background(Capsule().fill(Color.red))
                .overlay(Capsule().strokeBorder(accent.opacity(0.9), lineWidth: 1.5))
                .offset(x: 4, y: -4)
        }
    }

    private func drop(_ providers: [NSItemProvider]) -> Bool {
        for p in providers {
            if p.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier) {
                _ = p.loadObject(ofClass: URL.self) { url, _ in
                    guard let url else { return }
                    DispatchQueue.main.async { model.open(files: [url], with: item) }
                }
                return true
            }
            if item.pinned, p.canLoadObject(ofClass: NSString.self) {
                _ = p.loadObject(ofClass: NSString.self) { s, _ in
                    guard let ns = s as? NSString else { return }
                    let s = ns as String
                    guard s.hasPrefix(DockController.dragPrefix) else { return }
                    let id = String(s.dropFirst(DockController.dragPrefix.count))
                    DispatchQueue.main.async { model.move(id, to: item.id) }
                }
                return true
            }
        }
        return false
    }
}

private struct DockTrash: View {
    let side: CGFloat
    let scale: CGFloat
    @EnvironmentObject var model: DockModel
    @State private var targeted = false

    var body: some View {
        let s = scale
        return Image(nsImage: DockIcons.trash(side: side * (1 + DockView.magnifyBy)))
                .resizable()
                .frame(width: side * s, height: side * s)
                .brightness(targeted ? 0.12 : 0)
                .frame(width: side * s, height: side, alignment: .bottom)
                .overlay(alignment: .top) {
                    if model.hovered == "trash" {
                        DockNameTag(text: "Trash").offset(y: -side * (s - 1) - 34)
                    }
                }
        .frame(width: side * s, height: side)
        .contentShape(Rectangle())
        .onTapGesture { model.openTrash() }
        .onHover { over in
            if over { model.hovered = "trash" } else if model.hovered == "trash" { model.hovered = nil }
        }
        .onDrop(of: [.fileURL, .plainText], isTargeted: $targeted) { providers in
            for p in providers {
                if p.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier) {
                    _ = p.loadObject(ofClass: URL.self) { url, _ in
                        guard let url else { return }
                        DispatchQueue.main.async { model.trash([url]) }
                    }
                } else if p.canLoadObject(ofClass: NSString.self) {
                    // A kept app dragged here leaves the dock, as in the macOS Dock.
                    _ = p.loadObject(ofClass: NSString.self) { s, _ in
                        guard let ns = s as? NSString else { return }
                        let s = ns as String
                        guard s.hasPrefix(DockController.dragPrefix) else { return }
                        let id = String(s.dropFirst(DockController.dragPrefix.count))
                        DispatchQueue.main.async { DockSettings.shared.pins.removeAll { $0 == id } }
                    }
                }
            }
            return true
        }
        .accessibilityElement()
        .accessibilityLabel("Trash")
        .accessibilityAddTraits(.isButton)
    }
}

/// An app's name above its icon while pointed at, like the macOS Dock's.
struct DockNameTag: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.nook(size: 13, weight: .medium))
            .foregroundColor(.white)
            .lineLimit(1)
            .fixedSize()
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(Capsule().fill(Color.black.opacity(0.72)))
            .overlay(Capsule().strokeBorder(Color.white.opacity(0.12), lineWidth: 1))
    }
}

/// Catches right-clicks (and Control-clicks) and shows a menu built at that moment, so
/// window lists are read only when you ask. Other clicks pass through to the icon.
struct DockRightClick: NSViewRepresentable {
    let menu: () -> NSMenu

    final class Catcher: NSView {
        var makeMenu: () -> NSMenu = { NSMenu() }
        override func hitTest(_ point: NSPoint) -> NSView? {
            guard let e = NSApp.currentEvent else { return nil }
            let right = e.type == .rightMouseDown
                || (e.type == .leftMouseDown && e.modifierFlags.contains(.control))
            return right ? super.hitTest(point) : nil
        }
        override func rightMouseDown(with event: NSEvent) { pop(event) }
        override func mouseDown(with event: NSEvent) { pop(event) }
        private func pop(_ event: NSEvent) {
            DockController.shared.state.menuOpen = true
            NSMenu.popUpContextMenu(makeMenu(), with: event, for: self)
            DockController.shared.state.menuOpen = false
        }
    }

    func makeNSView(context: Context) -> Catcher {
        let v = Catcher()
        v.makeMenu = menu
        return v
    }
    func updateNSView(_ v: Catcher, context: Context) { v.makeMenu = menu }
}
