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
        case app(DockModel.Item), divider(Int), trash
        var id: String {
            switch self {
            case .app(let i): return i.id
            case .divider(let n): return "divider\(n)"
            case .trash: return "trash"
            }
        }
    }

    private var slots: [Slot] {
        var out = model.pinned.map(Slot.app)
        if !model.others.isEmpty { out.append(.divider(0)); out += model.others.map(Slot.app) }
        out.append(.divider(1))
        out.append(.trash)
        return out
    }

    private func width(_ s: Slot) -> CGFloat {
        if case .divider = s { return Self.dividerWidth }
        return side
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
                        .transition(.offset(y: 16).combined(with: .opacity))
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
        let icons = list.filter { if case .divider = $0 { return false }; return true }.count
        var x = (windowWidth - Self.baseWidth(icons: icons, dividers: list.count - icons, side: side)) / 2 + Self.hpad
        return list.map { s in
            let w = width(s)
            defer { x += w + Self.gap }
            if case .divider = s { return 1 }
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
                    DockIcon(item: item, side: side, scale: scales[i], accent: notch.accent.color)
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
        .background(alignment: .bottom) { background }
        .onHover { state.pointerInside($0) }
        .animation(.easeOut(duration: 0.12), value: pointerX)
        .compositingGroup()
    }

    /// A pill like the notch, lit from underneath in the accent color (the Brim look),
    /// so it never reads as the macOS Dock. All static: nothing animates while idle.
    private var background: some View {
        let h = side + Self.pad * 2
        let shape = Capsule(style: .continuous)
        let accent = notch.accent.color
        return ZStack {
            if settings.effectiveStyle == .glass {
                GlassFill(opacity: settings.effectiveOpacity, radius: h / 2)
                    .clipShape(shape)
            } else {
                shape.fill(Color.black.opacity(0.94))
            }
            // Rim: faint white on top, the accent along the bottom edge.
            shape.strokeBorder(
                LinearGradient(stops: [
                    .init(color: .white.opacity(0.16), location: 0),
                    .init(color: .white.opacity(0.04), location: 0.45),
                    .init(color: accent.opacity(settings.glow ? 0.75 : 0.12), location: 1),
                ], startPoint: .top, endPoint: .bottom),
                lineWidth: 1)
        }
        .frame(height: h)
        .background(alignment: .bottom) {
            if settings.glow {
                Capsule()
                    .fill(accent.opacity(0.55))
                    .padding(.horizontal, h * 0.6)
                    .frame(height: h * 0.45)
                    .blur(radius: 14)
                    .offset(y: 6)
                    .allowsHitTesting(false)
            }
        }
        .shadow(color: (settings.glow ? accent : .black).opacity(0.16), radius: 18, y: 8)
    }

    private var divider: some View {
        Capsule()
            .fill(Color.white.opacity(0.25))
            .frame(width: 1, height: side * 0.7)
            .frame(width: Self.dividerWidth, height: side, alignment: .center)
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
                            NameTag(text: item.name)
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
        .overlay(RightClick { DockController.shared.menu(for: item) })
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
                .font(.system(size: 11, weight: .semibold))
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
                        NameTag(text: "Trash").offset(y: -side * (s - 1) - 34)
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
private struct NameTag: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.system(size: 13, weight: .medium))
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
private struct RightClick: NSViewRepresentable {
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
