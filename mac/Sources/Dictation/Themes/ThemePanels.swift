import SwiftUI

// MARK: The newer themes' panels and shared shapes
//
// Each panel is drawn once, in a Canvas or a few gradients, and never animated, so a theme
// costs nothing at rest. Patterns come from fixed numbers, not random ones, so a panel looks
// the same every time it is drawn.

extension ArtInk {
    // Cyberpunk: neon on near-black violet glass.
    static let cpCyan = Color(red: 0.16, green: 0.92, blue: 1.0)
    static let cpMagenta = Color(red: 1.0, green: 0.2, blue: 0.68)
    static let cpViolet = Color(red: 0.56, green: 0.32, blue: 1.0)
    static let cpPanel = Color(red: 0.045, green: 0.03, blue: 0.1)
    static let cpPanelHi = Color(red: 0.11, green: 0.06, blue: 0.21)
    // Scriptorium: walnut, parchment, iron-gall ink, red rubric, lapis and gold leaf.
    static let scWalnut = Color(red: 0.2, green: 0.12, blue: 0.08)
    static let scWalnutDeep = Color(red: 0.1, green: 0.06, blue: 0.04)
    static let scParchment = Color(red: 0.94, green: 0.87, blue: 0.71)
    static let scParchmentDark = Color(red: 0.83, green: 0.73, blue: 0.55)
    static let scInk = Color(red: 0.2, green: 0.12, blue: 0.08)
    static let scRubric = Color(red: 0.74, green: 0.2, blue: 0.13)
    static let scLapis = Color(red: 0.16, green: 0.26, blue: 0.62)
    static let scGold = Color(red: 0.86, green: 0.67, blue: 0.32)
    static let scGoldLight = Color(red: 0.98, green: 0.85, blue: 0.52)
    // Christmas: pine, snow, candy-cane red and gold.
    static let xmRed = Color(red: 0.84, green: 0.16, blue: 0.19)
    static let xmRedDark = Color(red: 0.55, green: 0.07, blue: 0.1)
    static let xmGreen = Color(red: 0.12, green: 0.44, blue: 0.28)
    static let xmGreenDeep = Color(red: 0.04, green: 0.2, blue: 0.13)
    static let xmGold = Color(red: 0.98, green: 0.8, blue: 0.42)
    static let xmSnow = Color(red: 0.97, green: 0.98, blue: 1.0)
    // Feudal Japan: sumi ink, washi paper, vermilion lacquer, cherry blossom and indigo.
    static let jpSumi = Color(red: 0.1, green: 0.09, blue: 0.12)
    static let jpWashi = Color(red: 0.96, green: 0.93, blue: 0.87)
    static let jpShu = Color(red: 0.84, green: 0.25, blue: 0.16)
    static let jpSakura = Color(red: 1.0, green: 0.72, blue: 0.8)
    static let jpSakuraDeep = Color(red: 0.92, green: 0.45, blue: 0.6)
    static let jpIndigo = Color(red: 0.14, green: 0.13, blue: 0.3)
    static let jpMatcha = Color(red: 0.5, green: 0.66, blue: 0.3)
}

// MARK: Panels

/// Cyberpunk's panel: violet-black glass with a faint grid, fine scanlines and a magenta
/// haze rising from the bottom, like a cockpit screen at night.
struct CyberPanel: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [ArtInk.cpPanel, ArtInk.cpPanelHi], startPoint: .top, endPoint: .bottom)
            RadialGradient(colors: [ArtInk.cpMagenta.opacity(0.16), .clear], center: .bottom, startRadius: 0, endRadius: 360)
            RadialGradient(colors: [ArtInk.cpCyan.opacity(0.08), .clear], center: .topLeading, startRadius: 0, endRadius: 320)
            Canvas(rendersAsynchronously: false) { ctx, size in
                var grid = Path()
                let step: CGFloat = 22
                var x: CGFloat = 0
                while x < size.width {
                    grid.move(to: CGPoint(x: x, y: 0))
                    grid.addLine(to: CGPoint(x: x, y: size.height))
                    x += step
                }
                var y: CGFloat = 0
                while y < size.height {
                    grid.move(to: CGPoint(x: 0, y: y))
                    grid.addLine(to: CGPoint(x: size.width, y: y))
                    y += step
                }
                ctx.stroke(grid, with: .color(ArtInk.cpCyan.opacity(0.05)), lineWidth: 0.5)
                var lines = Path()
                var row: CGFloat = 0
                while row < size.height {
                    lines.addRect(CGRect(x: 0, y: row, width: size.width, height: 1))
                    row += 3
                }
                ctx.fill(lines, with: .color(Color.black.opacity(0.18)))
            }
        }
    }
}

/// Scriptorium's panel: dark walnut with a soft grain, lit warm from the candle's side.
struct ScriptoriumPanel: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [ArtInk.scWalnut, ArtInk.scWalnutDeep], startPoint: .top, endPoint: .bottom)
            Canvas(rendersAsynchronously: false) { ctx, size in
                // Long, slightly wavy grain lines, the same every time.
                var grain = Path()
                var y: CGFloat = 3
                var k = 0
                while y < size.height {
                    grain.move(to: CGPoint(x: 0, y: y))
                    var x: CGFloat = 0
                    while x < size.width {
                        x += 24
                        let wave = sin(Double(x) / 61 + Double(k) * 1.7) * 1.6
                        grain.addLine(to: CGPoint(x: x, y: y + CGFloat(wave)))
                    }
                    k += 1
                    y += 5 + CGFloat((k * 7) % 5)
                }
                ctx.stroke(grain, with: .color(Color.black.opacity(0.16)), lineWidth: 1)
            }
            RadialGradient(colors: [Color(red: 1, green: 0.72, blue: 0.4).opacity(0.14), .clear],
                           center: .topTrailing, startRadius: 0, endRadius: 420)
        }
    }
}

/// Christmas's panel: deep pine green with a light, still snowfall and a warm glow below.
struct ChristmasPanel: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.05, green: 0.19, blue: 0.13), ArtInk.xmGreenDeep.opacity(0.9)],
                           startPoint: .top, endPoint: .bottom)
                .background(Color.black)
            RadialGradient(colors: [Color(red: 1, green: 0.7, blue: 0.4).opacity(0.12), .clear],
                           center: .bottom, startRadius: 0, endRadius: 360)
            Canvas(rendersAsynchronously: false) { ctx, size in
                var flakes = Path()
                var seed: UInt64 = 2_412
                func next() -> CGFloat {
                    seed = seed &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
                    return CGFloat(seed >> 33) / CGFloat(UInt32.max >> 1)
                }
                let count = Int(size.width * size.height / 900)
                for _ in 0..<count {
                    let r = 0.5 + next() * 1.1
                    flakes.addEllipse(in: CGRect(x: next() * size.width, y: next() * size.height, width: r * 2, height: r * 2))
                }
                ctx.fill(flakes, with: .color(ArtInk.xmSnow.opacity(0.16)))
            }
        }
    }
}

/// Japan's panel: indigo dusk with a faint wave pattern (seigaiha) along the bottom and a
/// few drifting petals.
struct JapanPanel: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.09, green: 0.08, blue: 0.19), Color(red: 0.17, green: 0.09, blue: 0.2)],
                           startPoint: .top, endPoint: .bottom)
            RadialGradient(colors: [Color(red: 1, green: 0.55, blue: 0.45).opacity(0.12), .clear],
                           center: .bottomLeading, startRadius: 0, endRadius: 380)
            Canvas(rendersAsynchronously: false) { ctx, size in
                // Rows of nested arcs, each row half a wave over from the last.
                let r: CGFloat = 14
                var waves = Path()
                var row = 0
                var y = size.height - r * 2.2
                while y < size.height + r {
                    var x: CGFloat = row % 2 == 0 ? 0 : r
                    while x < size.width + r {
                        for k in 1...3 {
                            let rr = r * CGFloat(k) / 3
                            waves.addArc(center: CGPoint(x: x, y: y), radius: rr,
                                         startAngle: .degrees(180), endAngle: .degrees(360), clockwise: false)
                            waves.move(to: CGPoint(x: x + r * CGFloat(k + 1) / 3, y: y))
                        }
                        x += r * 2
                    }
                    row += 1
                    y += r * 0.55
                }
                ctx.stroke(waves, with: .color(ArtInk.jpSakura.opacity(0.07)), lineWidth: 0.75)
                // A few petals, the same every time.
                let spots: [(CGFloat, CGFloat, Double)] = [(0.12, 0.2, 20), (0.34, 0.55, 75), (0.62, 0.15, 130),
                                                           (0.8, 0.42, 40), (0.92, 0.7, 100)]
                for (fx, fy, angle) in spots {
                    var petal = Path(ellipseIn: CGRect(x: -3, y: -1.6, width: 6, height: 3.2))
                    petal = petal.applying(CGAffineTransform(rotationAngle: angle * .pi / 180))
                    petal = petal.applying(CGAffineTransform(translationX: fx * size.width, y: fy * size.height))
                    ctx.fill(petal, with: .color(ArtInk.jpSakura.opacity(0.28)))
                }
            }
        }
    }
}

// MARK: Shared shapes

/// A rectangle with its top-left and bottom-right corners cut off at 45 degrees, the way
/// sci-fi screens are drawn.
struct ChamferShape: Shape {
    var cut: CGFloat = 0.18

    func path(in r: CGRect) -> Path {
        let c = min(r.width, r.height) * cut
        var p = Path()
        p.move(to: CGPoint(x: r.minX + c, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.maxY - c))
        p.addLine(to: CGPoint(x: r.maxX - c, y: r.maxY))
        p.addLine(to: CGPoint(x: r.minX, y: r.maxY))
        p.addLine(to: CGPoint(x: r.minX, y: r.minY + c))
        p.closeSubpath()
        return p
    }
}

/// A five-pointed star.
struct StarShape: Shape {
    func path(in r: CGRect) -> Path {
        let c = CGPoint(x: r.midX, y: r.midY + r.height * 0.04)
        let outer = min(r.width, r.height) / 2
        var p = Path()
        for k in 0..<10 {
            let a = -Double.pi / 2 + Double(k) * Double.pi / 5
            let rr = k % 2 == 0 ? outer : outer * 0.42
            let pt = CGPoint(x: c.x + rr * CGFloat(cos(a)), y: c.y + rr * CGFloat(sin(a)))
            if k == 0 { p.move(to: pt) } else { p.addLine(to: pt) }
        }
        p.closeSubpath()
        return p
    }
}

/// A five-petalled cherry blossom.
struct Blossom: Shape {
    func path(in r: CGRect) -> Path {
        let c = CGPoint(x: r.midX, y: r.midY)
        let s = min(r.width, r.height) / 2
        var p = Path()
        for k in 0..<5 {
            let a = -Double.pi / 2 + Double(k) * 2 * Double.pi / 5
            let pc = CGPoint(x: c.x + s * 0.5 * CGFloat(cos(a)), y: c.y + s * 0.5 * CGFloat(sin(a)))
            p.addEllipse(in: CGRect(x: pc.x - s * 0.42, y: pc.y - s * 0.42, width: s * 0.84, height: s * 0.84))
        }
        return p
    }
}

/// A holly sprig: two leaves and three berries.
struct Holly: View {
    var body: some View {
        GeometryReader { g in
            let s = min(g.size.width, g.size.height)
            ZStack {
                Ellipse().fill(ArtInk.xmGreen)
                    .frame(width: s * 0.62, height: s * 0.3)
                    .rotationEffect(.degrees(-30))
                    .offset(x: -s * 0.2, y: s * 0.05)
                Ellipse().fill(Color(red: 0.16, green: 0.52, blue: 0.32))
                    .frame(width: s * 0.62, height: s * 0.3)
                    .rotationEffect(.degrees(30))
                    .offset(x: s * 0.2, y: s * 0.05)
                ForEach(0..<3, id: \.self) { i in
                    Circle().fill(ArtInk.xmRed)
                        .frame(width: s * 0.22, height: s * 0.22)
                        .offset(x: CGFloat(i - 1) * s * 0.14, y: i == 1 ? -s * 0.12 : -s * 0.02)
                }
            }
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}
