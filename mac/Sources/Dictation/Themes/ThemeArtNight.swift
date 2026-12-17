import SwiftUI

// MARK: Cyberpunk and Scriptorium art for the dock's previews
//
// Cyberpunk redraws the pieces as neon signs and cockpit readouts: a neon coffee cup, a HUD
// calendar, a segmented gauge. Scriptorium redraws them as a monk's desk: an illuminated
// clock, a parchment calendar page with red rubric, a candle that burns down for the battery.
// The glow is a fixed shadow, never animated, so the art costs nothing between redraws.

private extension View {
    /// A neon tube's glow.
    func neon(_ color: Color, _ radius: CGFloat = 3) -> some View {
        shadow(color: color.opacity(0.85), radius: radius)
    }
}

// MARK: Cyberpunk

/// A neon-sign coffee cup: a magenta outline with a cyan rim, cyan steam, the time inside in
/// a monospaced readout.
struct CyberMug: View {
    let time: String
    let line: String?
    let accent: Color

    var body: some View {
        GeometryReader { g in
            let h = g.size.height
            let cupH = h * 0.62
            let cupW = min(g.size.width * 0.72, cupH * 2.2)
            let tube = max(1.25, h * 0.04)
            VStack(spacing: 0) {
                Steam(color: ArtInk.cpCyan.opacity(0.85))
                    .frame(width: cupW * 0.34, height: h * 0.2)
                    .neon(ArtInk.cpCyan, 2)
                HStack(spacing: -cupH * 0.04) {
                    ZStack {
                        CupShape().fill(ArtInk.cpPanel.opacity(0.85))
                        CupShape().stroke(ArtInk.cpMagenta, lineWidth: tube).neon(ArtInk.cpMagenta)
                        // The rim, a second tube in cyan.
                        Capsule().fill(ArtInk.cpCyan)
                            .frame(width: cupW * 0.9, height: tube)
                            .frame(maxHeight: .infinity, alignment: .top)
                            .padding(.top, cupH * 0.08)
                            .neon(ArtInk.cpCyan, 2)
                        VStack(spacing: 0) {
                            Text(time)
                                .font(.nook(size: cupH * (line == nil ? 0.38 : 0.32), weight: .bold, design: .monospaced)
                                    .monospacedDigit())
                                .foregroundColor(ArtInk.cpCyan)
                                .neon(ArtInk.cpCyan, 2.5)
                            if let line {
                                Text(line)
                                    .font(.nook(size: cupH * 0.17, weight: .medium, design: .monospaced))
                                    .foregroundColor(ArtInk.cpMagenta.opacity(0.9))
                            }
                        }
                        .lineLimit(1)
                        .minimumScaleFactor(0.55)
                        .padding(.horizontal, cupW * 0.08)
                        .padding(.top, cupH * 0.14)
                    }
                    .frame(width: cupW, height: cupH)
                    RoundedRectangle(cornerRadius: cupH * 0.2, style: .continuous)
                        .stroke(ArtInk.cpMagenta, lineWidth: tube)
                        .neon(ArtInk.cpMagenta)
                        .frame(width: cupH * 0.36, height: cupH * 0.46)
                        .padding(.bottom, cupH * 0.16)
                }
                // A cyan bar under it, like the sign's mounting.
                Capsule().fill(ArtInk.cpCyan.opacity(0.7))
                    .frame(width: cupW * 1.1, height: max(1, h * 0.035))
                    .padding(.top, h * 0.02)
                    .offset(x: -cupH * 0.16)
                    .neon(ArtInk.cpCyan, 2)
            }
            .offset(x: cupH * 0.16)
            .frame(width: g.size.width, height: h)
        }
    }
}

/// A HUD calendar: a magenta header with the weekday, the date glowing cyan below.
struct CyberDate: View {
    let date: Date

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shape = ChamferShape(cut: 0.2)
            VStack(spacing: 0) {
                Text(date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                    .font(.nook(size: w * 0.17, weight: .heavy, design: .monospaced))
                    .tracking(1)
                    .foregroundColor(ArtInk.cpPanel)
                    .frame(maxWidth: .infinity)
                    .frame(height: h * 0.3)
                    .background(ArtInk.cpMagenta)
                Text(date.formatted(.dateTime.day()))
                    .font(.nook(size: w * 0.42, weight: .bold, design: .monospaced).monospacedDigit())
                    .foregroundColor(ArtInk.cpCyan)
                    .neon(ArtInk.cpCyan, 3)
                    .frame(maxHeight: .infinity)
            }
            .frame(width: w, height: h)
            .background(ArtInk.cpPanel)
            .clipShape(shape)
            .overlay(shape.stroke(ArtInk.cpCyan.opacity(0.8), lineWidth: 1.25))
            .neon(ArtInk.cpMagenta, 2)
        }
    }
}

/// A segmented gauge: twenty-four short bars round a dial, the lit ones glowing.
struct CyberRing<Inner: View>: View {
    let value: Double
    let color: Color
    @ViewBuilder var inner: Inner

    var body: some View {
        GeometryReader { g in
            let w = min(g.size.width, g.size.height)
            let lit = Int((max(0, min(1, value)) * 24).rounded(.up))
            ZStack {
                Circle().fill(ArtInk.cpPanel.opacity(0.85))
                Circle().stroke(ArtInk.cpCyan.opacity(0.35), lineWidth: 0.75).padding(w * 0.2)
                ForEach(0..<24, id: \.self) { i in
                    Rectangle()
                        .fill(i < lit ? color : ArtInk.cpViolet.opacity(0.25))
                        .frame(width: max(1.5, w * 0.06), height: w * 0.12)
                        .offset(y: -w * 0.38)
                        .rotationEffect(.degrees(Double(i) * 15))
                }
                .neon(color, 2)
                inner
            }
            .padding(w * 0.03)
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

/// A battery as ten glowing cells in a chamfered frame, the number over them.
struct CyberBattery: View {
    let percent: Int
    let charging: Bool
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let cells = 10
            let lit = Int((Double(min(max(percent, 0), 100)) / 10).rounded(.up))
            ZStack {
                ChamferShape(cut: 0.3).fill(ArtInk.cpPanel)
                HStack(spacing: max(1, w * 0.012)) {
                    ForEach(0..<cells, id: \.self) { i in
                        Rectangle().fill(i < lit ? color : ArtInk.cpViolet.opacity(0.2))
                    }
                }
                .padding(h * 0.16)
                .neon(color, 2)
                ChamferShape(cut: 0.3).stroke(ArtInk.cpCyan.opacity(0.85), lineWidth: 1.25)
                HStack(spacing: h * 0.06) {
                    if charging {
                        Image(systemName: "bolt.fill").font(.nook(size: h * 0.38, weight: .bold))
                    }
                    Text("\(percent)%").font(.nook(size: h * 0.44, weight: .bold, design: .monospaced).monospacedDigit())
                }
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.8), radius: 2)
            }
            .frame(width: w, height: h)
        }
    }
}

/// A chamfered dark tile with a neon edge and a glowing symbol.
struct CyberTile: View {
    let icon: String
    let tint: Color
    var badge: String?

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            let shape = ChamferShape(cut: 0.22)
            ZStack(alignment: .topTrailing) {
                shape.fill(LinearGradient(colors: [tint.opacity(0.32), ArtInk.cpPanel], startPoint: .top, endPoint: .bottom))
                    .background(shape.fill(ArtInk.cpPanel))
                    .overlay(shape.stroke(tint, lineWidth: 1.25).neon(tint, 2.5))
                    .overlay(Image(systemName: icon)
                        .font(.nook(size: w * 0.44, weight: .semibold))
                        .foregroundColor(tint == .white ? ArtInk.cpCyan : Color.white)
                        .neon(tint, 3))
                if let badge, !badge.isEmpty {
                    Text(badge)
                        .font(.nook(size: w * 0.24, weight: .heavy, design: .monospaced).monospacedDigit())
                        .foregroundColor(ArtInk.cpPanel)
                        .padding(.horizontal, w * 0.07)
                        .frame(minWidth: w * 0.4, minHeight: w * 0.36)
                        .background(ChamferShape(cut: 0.3).fill(ArtInk.cpMagenta))
                        .neon(ArtInk.cpMagenta, 3)
                        .offset(x: w * 0.12, y: -w * 0.12)
                }
            }
        }
    }
}

/// Focus rounds as an equalizer: columns of small lit segments.
struct CyberBars: View {
    let minutes: [Int]
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shown = Array(minutes.suffix(5))
            let top = max(shown.max() ?? 1, 25)
            let steps = 6
            let shape = ChamferShape(cut: 0.2)
            HStack(alignment: .bottom, spacing: w * 0.06) {
                ForEach(0..<max(4, shown.count), id: \.self) { i in
                    let m = i < shown.count ? shown[i] : 0
                    let on = m == 0 ? 0 : max(1, Int((Double(steps) * Double(m) / Double(top)).rounded()))
                    VStack(spacing: max(1, h * 0.03)) {
                        ForEach(0..<steps, id: \.self) { s in
                            Rectangle().fill(steps - s <= on ? color : ArtInk.cpViolet.opacity(0.18))
                        }
                    }
                }
            }
            .neon(color, 2)
            .padding(w * 0.15)
            .frame(width: w, height: h)
            .background(shape.fill(ArtInk.cpPanel))
            .overlay(shape.stroke(ArtInk.cpCyan.opacity(0.7), lineWidth: 1))
        }
    }
}

/// The note as a terminal window: a magenta title strip, scanlines and a block cursor.
struct CyberNote: View {
    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shape = ChamferShape(cut: 0.14)
            ZStack(alignment: .topLeading) {
                shape.fill(ArtInk.cpPanel)
                Canvas(rendersAsynchronously: false) { ctx, size in
                    var lines = Path()
                    var y: CGFloat = 0
                    while y < size.height {
                        lines.addRect(CGRect(x: 0, y: y, width: size.width, height: 0.75))
                        y += 3
                    }
                    ctx.fill(lines, with: .color(ArtInk.cpCyan.opacity(0.06)))
                }
                .clipShape(shape)
                Rectangle().fill(ArtInk.cpMagenta).frame(height: max(2, h * 0.07))
                    .padding(.leading, h * 0.14)
                Rectangle().fill(ArtInk.cpCyan)
                    .frame(width: max(3, h * 0.08), height: max(5, h * 0.16))
                    .neon(ArtInk.cpCyan, 2)
                    .frame(width: w, height: h, alignment: .bottomTrailing)
                    .offset(x: -w * 0.07, y: -h * 0.14)
                shape.stroke(ArtInk.cpCyan.opacity(0.6), lineWidth: 1)
            }
        }
    }
}

// MARK: Scriptorium

/// An illuminated clock: the time's first figure painted in gold on a lapis square, the
/// rest written in ink on a parchment leaf, with a red rubric line under it.
struct IlluminatedClock: View {
    let time: String
    let line: String?
    let accent: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let leafH = h * 0.82
            let box = leafH * 0.62
            let first = String(time.prefix(1))
            let rest = String(time.dropFirst())
            HStack(spacing: leafH * 0.06) {
                ZStack {
                    Rectangle().fill(LinearGradient(colors: [ArtInk.scLapis, ArtInk.scLapis.opacity(0.75)],
                                                    startPoint: .top, endPoint: .bottom))
                    // Little gold dots in the field, as on a painted initial.
                    ForEach(0..<4, id: \.self) { i in
                        let sx: CGFloat = i % 2 == 0 ? -1 : 1
                        let sy: CGFloat = i < 2 ? -1 : 1
                        Circle().fill(ArtInk.scGoldLight.opacity(0.7))
                            .frame(width: box * 0.07, height: box * 0.07)
                            .offset(x: sx * box * 0.32, y: sy * box * 0.32)
                    }
                    Text(first)
                        .font(.nook(size: box * 0.78, weight: .bold, design: .serif))
                        .foregroundColor(ArtInk.scGoldLight)
                        .shadow(color: ArtInk.scInk.opacity(0.6), radius: 0.5, x: 0.5, y: 0.5)
                    Rectangle().strokeBorder(ArtInk.scGold, lineWidth: max(1.5, box * 0.07))
                    Rectangle().strokeBorder(ArtInk.scRubric, lineWidth: 0.75).padding(box * 0.1)
                }
                .frame(width: box, height: box)
                VStack(alignment: .leading, spacing: 0) {
                    Text(rest)
                        .font(.nook(size: box * 0.66, weight: .semibold, design: .serif).monospacedDigit())
                        .foregroundColor(ArtInk.scInk)
                    if let line {
                        Text(line)
                            .font(.nook(size: leafH * 0.17, weight: .medium, design: .serif).italic())
                            .foregroundColor(ArtInk.scRubric)
                    } else {
                        Rectangle().fill(ArtInk.scRubric).frame(width: box * 0.9, height: max(1, h * 0.025))
                    }
                }
                .lineLimit(1)
                .minimumScaleFactor(0.55)
            }
            .padding(.horizontal, leafH * 0.14)
            .frame(height: leafH)
            .frame(maxWidth: min(w * 0.92, leafH * 3.4))
            .background(ScrollLeaf())
            .frame(width: w, height: h)
        }
    }
}

/// A parchment leaf with soft, slightly darker edges and a thin ink rule round it.
struct ScrollLeaf: View {
    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 2, style: .continuous)
        shape.fill(RadialGradient(colors: [ArtInk.scParchment, ArtInk.scParchmentDark], center: .center,
                                  startRadius: 0, endRadius: 90))
            .overlay(shape.inset(by: 2).stroke(ArtInk.scInk.opacity(0.35), lineWidth: 0.6))
    }
}

/// A parchment calendar page: the weekday in red rubric, the day as a gilt initial.
struct ScriptoriumDate: View {
    let date: Date

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            VStack(spacing: h * 0.04) {
                Text(date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                    .font(.nook(size: w * 0.16, weight: .semibold, design: .serif))
                    .tracking(1.2)
                    .foregroundColor(ArtInk.scRubric)
                Text(date.formatted(.dateTime.day()))
                    .font(.nook(size: w * 0.34, weight: .bold, design: .serif).monospacedDigit())
                    .foregroundColor(ArtInk.scGoldLight)
                    .frame(width: w * 0.62, height: h * 0.5)
                    .background(ArtInk.scLapis)
                    .overlay(Rectangle().strokeBorder(ArtInk.scGold, lineWidth: max(1.25, w * 0.04)))
            }
            .frame(width: w, height: h)
            .background(ScrollLeaf())
        }
    }
}

/// An astrolabe dial: a gold rim, red hour ticks on parchment, the time left drawn in ink.
struct ScriptoriumRing<Inner: View>: View {
    let value: Double
    let color: Color
    @ViewBuilder var inner: Inner

    var body: some View {
        GeometryReader { g in
            let w = min(g.size.width, g.size.height)
            ZStack {
                Circle().fill(ArtInk.scWalnutDeep)
                Circle().strokeBorder(ArtInk.scGold, lineWidth: max(1.5, w * 0.05))
                Circle().stroke(ArtInk.scParchment.opacity(0.25), lineWidth: w * 0.1).padding(w * 0.13)
                Circle().trim(from: 0, to: max(0.02, min(1, value)))
                    .stroke(color, style: StrokeStyle(lineWidth: w * 0.1, lineCap: .butt))
                    .rotationEffect(.degrees(-90))
                    .padding(w * 0.13)
                ForEach(0..<12, id: \.self) { i in
                    Rectangle().fill(i % 3 == 0 ? ArtInk.scRubric : ArtInk.scGold.opacity(0.7))
                        .frame(width: max(1, w * 0.03), height: w * (i % 3 == 0 ? 0.09 : 0.05))
                        .offset(y: -w * 0.41)
                        .rotationEffect(.degrees(Double(i) * 30))
                }
                inner
            }
            .padding(w * 0.04)
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

/// The battery as a candle that burns down, beside the number on a parchment label.
struct CandleBattery: View {
    let percent: Int
    let charging: Bool
    let color: Color

    static let flameTop = Color(red: 1, green: 0.95, blue: 0.7)
    static let flameBottom = Color(red: 1, green: 0.62, blue: 0.2)
    static let waxLight = Color(red: 0.96, green: 0.9, blue: 0.76)
    static let waxShade = Color(red: 0.82, green: 0.72, blue: 0.56)

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let left = CGFloat(min(max(percent, 0), 100)) / 100
            let wax = max(h * 0.12, h * 0.58 * left)
            HStack(spacing: h * 0.14) {
                VStack(spacing: 0) {
                    Spacer(minLength: 0)
                    // The flame, its glow and the wick.
                    Ellipse().fill(LinearGradient(colors: [Self.flameTop, Self.flameBottom], startPoint: .top, endPoint: .bottom))
                        .frame(width: h * 0.14, height: h * 0.24)
                        .shadow(color: Color(red: 1, green: 0.7, blue: 0.3).opacity(0.9), radius: 3)
                    Rectangle().fill(ArtInk.scInk).frame(width: 1, height: h * 0.05)
                    Rectangle()
                        .fill(LinearGradient(colors: [Self.waxLight, Self.waxShade], startPoint: .leading, endPoint: .trailing))
                        .frame(width: h * 0.24, height: wax)
                        .overlay(alignment: .top) { Rectangle().fill(color).frame(height: max(1, h * 0.05)) }
                    Capsule().fill(ArtInk.scGold).frame(width: h * 0.44, height: max(2, h * 0.08))
                }
                .frame(height: h)
                HStack(spacing: h * 0.06) {
                    if charging {
                        Image(systemName: "bolt.fill")
                            .font(.nook(size: h * 0.34, weight: .bold))
                            .foregroundColor(ArtInk.scRubric)
                    }
                    Text("\(percent)%")
                        .font(.nook(size: h * 0.44, weight: .semibold, design: .serif).monospacedDigit())
                        .foregroundColor(ArtInk.scInk)
                }
                .padding(.horizontal, h * 0.2)
                .frame(maxWidth: .infinity)
                .frame(height: h * 0.76)
                .background(ScrollLeaf())
            }
            .frame(width: w, height: h)
        }
    }
}

/// A parchment tile: the symbol in ink, a thin rule inside the edge and a red flourish in
/// the corner, with the app's color as a band of wash along the bottom.
struct ScriptoriumTile: View {
    let icon: String
    let tint: Color
    var badge: String?

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            ZStack(alignment: .topTrailing) {
                ZStack {
                    ScrollLeaf()
                    LinearGradient(colors: [.clear, tint.opacity(0.35)], startPoint: .center, endPoint: .bottom)
                    Image(systemName: icon)
                        .font(.nook(size: w * 0.44, weight: .semibold))
                        .foregroundColor(ArtInk.scInk)
                    Path { p in
                        p.move(to: CGPoint(x: w * 0.1, y: w * 0.34))
                        p.addQuadCurve(to: CGPoint(x: w * 0.34, y: w * 0.1), control: CGPoint(x: w * 0.1, y: w * 0.1))
                    }
                    .stroke(ArtInk.scRubric, style: StrokeStyle(lineWidth: max(1, w * 0.035), lineCap: .round))
                    Circle().fill(ArtInk.scRubric).frame(width: w * 0.07, height: w * 0.07)
                        .position(x: w * 0.17, y: w * 0.17)
                }
                .clipShape(RoundedRectangle(cornerRadius: 2, style: .continuous))
                if let badge, !badge.isEmpty {
                    // A red wax seal.
                    Text(badge)
                        .font(.nook(size: w * 0.24, weight: .bold, design: .serif).monospacedDigit())
                        .foregroundColor(ArtInk.scParchment)
                        .padding(.horizontal, w * 0.06)
                        .frame(minWidth: w * 0.4, minHeight: w * 0.4)
                        .background(Circle().fill(ArtInk.scRubric)
                            .overlay(Circle().stroke(Color.black.opacity(0.25), lineWidth: 1)))
                        .offset(x: w * 0.12, y: -w * 0.12)
                }
            }
        }
    }
}

/// Focus rounds as inked bars with red caps, standing on a ruled line of parchment.
struct ScriptoriumBars: View {
    let minutes: [Int]
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shown = Array(minutes.suffix(5))
            let top = max(shown.max() ?? 1, 25)
            VStack(spacing: 0) {
                HStack(alignment: .bottom, spacing: w * 0.08) {
                    if shown.isEmpty {
                        ForEach(0..<4, id: \.self) { _ in
                            Rectangle().fill(ArtInk.scInk.opacity(0.2)).frame(height: h * 0.1)
                        }
                    } else {
                        ForEach(Array(shown.enumerated()), id: \.offset) { _, m in
                            VStack(spacing: 0) {
                                Rectangle().fill(ArtInk.scRubric).frame(height: max(1.5, h * 0.06))
                                Rectangle().fill(color.opacity(0.85))
                            }
                            .frame(height: max(h * 0.1, h * 0.56 * CGFloat(m) / CGFloat(top)))
                        }
                    }
                }
                Rectangle().fill(ArtInk.scInk).frame(height: max(1, h * 0.025))
            }
            .padding(w * 0.16)
            .frame(width: w, height: h, alignment: .bottom)
            .background(ScrollLeaf())
        }
    }
}

/// The note on parchment, with faint ruling and a red margin line.
struct ScriptoriumNote: View {
    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            ZStack(alignment: .leading) {
                ScrollLeaf()
                Path { p in
                    var y = h * 0.3
                    while y < h * 0.92 {
                        p.move(to: CGPoint(x: w * 0.06, y: y))
                        p.addLine(to: CGPoint(x: w * 0.94, y: y))
                        y += max(5, h * 0.2)
                    }
                }
                .stroke(ArtInk.scInk.opacity(0.12), lineWidth: 0.6)
                Rectangle().fill(ArtInk.scRubric.opacity(0.55)).frame(width: 0.8)
                    .padding(.vertical, h * 0.08)
                    .offset(x: w * 0.06)
            }
        }
    }
}
