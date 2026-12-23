import AppKit
import SwiftUI

// MARK: Building blocks for the dock's widget previews

/// The look the previews share, in one place, so a theme can later restyle the dock,
/// the notch and the widgets together by changing these.
enum DockLook {
    /// The fill behind a date, a gauge or the focus bars.
    static var block: Color { ThemeStore.look.block }
    /// The weekday on the calendar, as on a paper desk calendar.
    static let dayRed = Color(red: 1, green: 0.36, blue: 0.33)
    static let messagesGreen = Color(red: 0.2, green: 0.78, blue: 0.35)
    static let discordBlue = Color(red: 0.35, green: 0.4, blue: 0.95)
    /// Sizes as a share of the tile's height.
    static let visual: CGFloat = 0.78
    static let title: CGFloat = 0.25
    static let subtitle: CGFloat = 0.2
    /// Corner radius as a share of a block's width.
    static var corner: CGFloat { ThemeStore.look.blockCorner }
}

/// The shape most previews share: a picture of the thing on the left, filling most of the
/// tile's height, then the one or two facts that matter in large type. A short dock keeps the
/// first fact and drops the second rather than cutting either.
struct PreviewRow<Visual: View>: View {
    let h: CGFloat
    let title: Text
    var subtitle: Text?
    var trailing: AnyView?
    @ViewBuilder var visual: Visual

    var body: some View {
        HStack(spacing: h * 0.2) {
            visual.frame(width: h * DockLook.visual, height: h * DockLook.visual)
            VStack(alignment: .leading, spacing: h * 0.02) {
                title
                    .font(.nook(size: max(9, h * (h >= 30 ? DockLook.title : 0.36)), weight: .semibold).monospacedDigit())
                    .foregroundColor(NotchStyle.text)
                if h >= 30, let subtitle {
                    subtitle
                        .font(.nook(size: max(8, h * DockLook.subtitle), weight: .medium).monospacedDigit())
                        .foregroundColor(NotchStyle.secondary)
                }
            }
            .lineLimit(1)
            .minimumScaleFactor(0.75)
            Spacer(minLength: 0)
            if let trailing { trailing }
        }
        .padding(.leading, h * 0.11)
        .padding(.trailing, h * 0.16)
    }
}

/// The rounded square a symbol sits in, like an app icon in the dock's own style.
struct SymbolTile: View {
    let icon: String
    let tint: Color
    var badge: String?

    var body: some View {
        switch ThemeStore.look.theme {
        case .pixel: PixelTile(icon: icon, tint: tint, badge: badge)
        case .fantasy: FantasyTile(icon: icon, tint: tint, badge: badge)
        case .cyberpunk: CyberTile(icon: icon, tint: tint, badge: badge)
        case .scriptorium: ScriptoriumTile(icon: icon, tint: tint, badge: badge)
        case .christmas: PresentTile(icon: icon, tint: tint, badge: badge)
        case .japan: LacquerTile(icon: icon, tint: tint, badge: badge)
        case .standard: plain
        }
    }

    private var plain: some View {
        GeometryReader { g in
            let w = g.size.width
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: w * 0.26, style: .continuous)
                    .fill(LinearGradient(colors: [tint.opacity(0.95), tint.opacity(0.7)], startPoint: .top, endPoint: .bottom))
                    .overlay(Image(systemName: icon)
                        .font(.nook(size: w * 0.46, weight: .semibold))
                        .foregroundColor(NotchStyle.text))
                if let badge, !badge.isEmpty {
                    Text(badge)
                        .font(.nook(size: w * 0.26, weight: .bold).monospacedDigit())
                        .foregroundColor(NotchStyle.text)
                        .padding(.horizontal, w * 0.08)
                        .frame(minWidth: w * 0.4, minHeight: w * 0.4)
                        .background(Capsule().fill(Color.red))
                        .offset(x: w * 0.12, y: -w * 0.12)
                }
            }
        }
    }
}

/// A day on a desk calendar: the weekday in red over the date.
struct DateBlock: View {
    let date: Date

    var body: some View {
        switch ThemeStore.look.theme {
        case .pixel: PixelDate(date: date)
        case .fantasy: FantasyDate(date: date)
        case .cyberpunk: CyberDate(date: date)
        case .scriptorium: ScriptoriumDate(date: date)
        case .christmas: ChristmasDate(date: date)
        case .japan: ScrollDate(date: date)
        case .standard: plain
        }
    }

    private var plain: some View {
        GeometryReader { g in
            let w = g.size.width
            VStack(spacing: -w * 0.04) {
                Text(date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                    .font(.nook(size: w * 0.2, weight: .bold))
                    .foregroundColor(DockLook.dayRed)
                Text(date.formatted(.dateTime.day()))
                    .font(.nook(size: w * 0.46, weight: .medium).monospacedDigit())
                    .tracking(-0.5)
                    .foregroundColor(NotchStyle.text)
            }
            .frame(width: w, height: g.size.height)
            .background(RoundedRectangle(cornerRadius: w * DockLook.corner, style: .continuous).fill(DockLook.block))
        }
    }
}

/// A ring gauge that fills to `value` (0 to 1) around a number or a symbol.
struct GaugeRing<Inner: View>: View {
    let value: Double
    let color: Color
    @ViewBuilder var inner: Inner

    var body: some View { art.ambience(AmbientSlot.ring) }

    @ViewBuilder private var art: some View {
        switch ThemeStore.look.theme {
        case .pixel: PixelRing(value: value, color: color) { inner }
        case .fantasy: FantasyRing(value: value, color: color) { inner }
        case .cyberpunk: CyberRing(value: value, color: color) { inner }
        case .scriptorium: ScriptoriumRing(value: value, color: color) { inner }
        case .christmas: WreathRing(value: value, color: color) { inner }
        case .japan: BrushRing(value: value, color: color) { inner }
        case .standard: plain
        }
    }

    private var plain: some View {
        GeometryReader { g in
            let w = min(g.size.width, g.size.height)
            ZStack {
                Circle().stroke(Color.white.opacity(0.12), lineWidth: w * 0.1)
                Circle().trim(from: 0, to: max(0.02, min(1, value)))
                    .stroke(color, style: StrokeStyle(lineWidth: w * 0.1, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                inner
            }
            .padding(w * 0.05)
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

/// A small round button for the music controls.
struct MiniControl: View {
    let icon: String
    let size: CGFloat
    var filled = false
    let help: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.nook(size: size * (filled ? 0.42 : 0.38), weight: .bold))
                .foregroundColor(NotchStyle.text)
                .frame(width: size, height: size)
                .background(Circle().fill(Color.white.opacity(filled ? 0.16 : 0.0)))
                .contentShape(Circle())
        }
        .buttonStyle(PressGrow())
        .help(help)
    }
}

/// A cup of coffee in Nook's colors, with the time on the cup. Pixel art draws a pixel mug and
/// Fantasy a gold-banded tankard (Themes/ThemeArt.swift). The steam is drawn, not
/// animated, so the cup costs nothing between the once-a-minute redraws; with the theme alive,
/// Core Animation layers add rising steam on top (Themes/Ambient.swift).
struct CoffeeCup: View {
    let time: String
    let line: String?
    let accent: Color

    var body: some View { art.ambience(AmbientSlot.cup) }

    @ViewBuilder private var art: some View {
        switch ThemeStore.look.theme {
        case .pixel: PixelMug(time: time, line: line, accent: accent)
        case .fantasy: FantasyMug(time: time, line: line, accent: accent)
        case .cyberpunk: CyberMug(time: time, line: line, accent: accent)
        case .scriptorium: IlluminatedClock(time: time, line: line, accent: accent)
        case .christmas: ChristmasMug(time: time, line: line, accent: accent)
        case .japan: TeaBowl(time: time, line: line, accent: accent)
        case .standard: plain
        }
    }

    private var plain: some View {
        GeometryReader { g in
            let h = g.size.height
            let cupH = h * 0.64
            let cupW = min(g.size.width * 0.74, cupH * 2.2)
            VStack(spacing: 0) {
                Steam(color: Color.white.opacity(0.32))
                    .frame(width: cupW * 0.34, height: h * 0.19)
                HStack(spacing: -cupH * 0.06) {
                    CupShape()
                        .fill(LinearGradient(colors: [Color.white.opacity(0.2), Color.white.opacity(0.1)],
                                             startPoint: .top, endPoint: .bottom))
                        .overlay(CupShape().stroke(Color.white.opacity(0.16), lineWidth: 0.75))
                        .overlay(alignment: .top) {
                            // The coffee's surface, in the accent color.
                            Capsule().fill(accent.opacity(0.6))
                                .frame(width: cupW * 0.86, height: max(1.5, cupH * 0.07))
                                .padding(.top, cupH * 0.05)
                        }
                        .overlay {
                            VStack(spacing: 0) {
                                Text(time)
                                    .font(.nook(size: cupH * (line == nil ? 0.42 : 0.36), weight: .semibold).monospacedDigit())
                                    .tracking(-0.3)
                                    .foregroundColor(NotchStyle.text)
                                if let line {
                                    Text(line)
                                        .font(.nook(size: cupH * 0.2, weight: .medium))
                                        .foregroundColor(NotchStyle.secondary)
                                }
                            }
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                            .padding(.horizontal, cupW * 0.08)
                            .padding(.top, cupH * 0.1)
                        }
                        .frame(width: cupW, height: cupH)
                    // The handle.
                    RoundedRectangle(cornerRadius: cupH * 0.2, style: .continuous)
                        .stroke(Color.white.opacity(0.22), lineWidth: max(1.5, h * 0.06))
                        .frame(width: cupH * 0.36, height: cupH * 0.48)
                        .padding(.bottom, cupH * 0.14)
                }
                // The saucer.
                Capsule().fill(Color.white.opacity(0.16))
                    .frame(width: cupW * 1.14, height: max(1.5, h * 0.05))
                    .padding(.top, h * 0.015)
                    .offset(x: -cupH * 0.15)
            }
            .offset(x: cupH * 0.15)
            .frame(width: g.size.width, height: h)
        }
    }
}

/// Straight sides that round off at the bottom, wider at the rim.
struct CupShape: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        let inset = r.width * 0.05
        let round = r.height * 0.42
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX - inset, y: r.maxY - round))
        p.addQuadCurve(to: CGPoint(x: r.maxX - inset - round, y: r.maxY),
                       control: CGPoint(x: r.maxX - inset, y: r.maxY))
        p.addLine(to: CGPoint(x: r.minX + inset + round, y: r.maxY))
        p.addQuadCurve(to: CGPoint(x: r.minX + inset, y: r.maxY - round),
                       control: CGPoint(x: r.minX + inset, y: r.maxY))
        p.closeSubpath()
        return p
    }
}

/// Three soft wisps rising off the cup.
struct Steam: View {
    let color: Color
    /// While the theme is alive, the moving wisps are drawn over this spot in place of these.
    @ObservedObject private var ambience = Ambience.shared

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            Path { p in
                for i in 0..<3 {
                    let x = w * (0.15 + 0.35 * CGFloat(i))
                    p.move(to: CGPoint(x: x, y: h))
                    p.addCurve(to: CGPoint(x: x, y: 0),
                               control1: CGPoint(x: x - w * 0.12, y: h * 0.62),
                               control2: CGPoint(x: x + w * 0.12, y: h * 0.38))
                }
            }
            .stroke(LinearGradient(colors: [color, color.opacity(0)], startPoint: .bottom, endPoint: .top),
                    style: StrokeStyle(lineWidth: max(1, h * 0.12), lineCap: .round))
                .opacity(ambience.alive && ambience.running ? 0 : 1)
        }
        .ambience(AmbientSlot.steam(NSColor(color)))
    }
}

/// A battery drawn as a battery, filled to its charge, with the number on it.
struct BatteryGlyph: View {
    let percent: Int
    let charging: Bool
    let color: Color

    var body: some View { art.ambience(AmbientSlot.battery) }

    @ViewBuilder private var art: some View {
        switch ThemeStore.look.theme {
        case .pixel: PixelBattery(percent: percent, charging: charging, color: color)
        case .fantasy: FantasyBattery(percent: percent, charging: charging, color: color)
        case .cyberpunk: CyberBattery(percent: percent, charging: charging, color: color)
        case .scriptorium: CandleBattery(percent: percent, charging: charging, color: color)
        case .christmas: CandyCaneBattery(percent: percent, charging: charging, color: color)
        case .japan: BambooBattery(percent: percent, charging: charging, color: color)
        case .standard: plain
        }
    }

    private var plain: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let nub = w * 0.06
            let inner = w - nub - w * 0.02 - h * 0.24
            HStack(spacing: w * 0.02) {
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: h * 0.26, style: .continuous)
                        .stroke(Color.white.opacity(0.35), lineWidth: max(1, h * 0.07))
                    RoundedRectangle(cornerRadius: h * 0.16, style: .continuous)
                        .fill(color)
                        .frame(width: max(h * 0.2, inner * CGFloat(min(max(percent, 0), 100)) / 100))
                        .padding(h * 0.12)
                    HStack(spacing: h * 0.04) {
                        if charging {
                            Image(systemName: "bolt.fill").font(.nook(size: h * 0.4, weight: .bold))
                        }
                        Text("\(percent)%").font(.nook(size: h * 0.46, weight: .bold).monospacedDigit())
                    }
                    .foregroundColor(NotchStyle.text)
                    .shadow(color: .black.opacity(0.45), radius: 1.5)
                    .frame(maxWidth: .infinity)
                }
                RoundedRectangle(cornerRadius: nub * 0.5, style: .continuous)
                    .fill(Color.white.opacity(0.35))
                    .frame(width: nub, height: h * 0.34)
            }
        }
    }
}

/// A sticky note with a folded corner.
struct StickyShape: Shape {
    func path(in r: CGRect) -> Path {
        let fold = min(r.width, r.height) * 0.3
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX - fold, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.minY + fold))
        p.addLine(to: CGPoint(x: r.maxX, y: r.maxY))
        p.addLine(to: CGPoint(x: r.minX, y: r.maxY))
        p.closeSubpath()
        return p
    }
}

/// Today's focus rounds as small bars, oldest first.
struct RoundBars: View {
    let minutes: [Int]
    let color: Color

    var body: some View {
        switch ThemeStore.look.theme {
        case .pixel: PixelBars(minutes: minutes, color: color)
        case .fantasy: FantasyBars(minutes: minutes, color: color)
        case .cyberpunk: CyberBars(minutes: minutes, color: color)
        case .scriptorium: ScriptoriumBars(minutes: minutes, color: color)
        case .christmas: PresentBars(minutes: minutes, color: color)
        case .japan: BannerBars(minutes: minutes, color: color)
        case .standard: plain
        }
    }

    private var plain: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shown = Array(minutes.suffix(5))
            let top = max(shown.max() ?? 1, 25)
            HStack(alignment: .bottom, spacing: w * 0.08) {
                if shown.isEmpty {
                    ForEach(0..<4, id: \.self) { _ in
                        Capsule().fill(Color.white.opacity(0.14)).frame(height: h * 0.14)
                    }
                } else {
                    ForEach(Array(shown.enumerated()), id: \.offset) { _, m in
                        Capsule().fill(color).frame(height: max(h * 0.14, h * 0.62 * CGFloat(m) / CGFloat(top)))
                    }
                }
            }
            .padding(w * 0.17)
            .frame(width: w, height: h, alignment: .bottom)
            .background(RoundedRectangle(cornerRadius: w * DockLook.corner, style: .continuous).fill(DockLook.block))
        }
    }
}

func dockMinutes(_ m: Int) -> String {
    m >= 60 ? "\(m / 60)h \(m % 60)m" : "\(m)m"
}

func initials(_ name: String) -> String {
    let s = name.split(separator: " ").prefix(2).compactMap { $0.first.map { String($0) } }.joined()
    return s.isEmpty ? "?" : s.uppercased()
}
