import SwiftUI

// MARK: Each theme's own art for the dock's previews
//
// The Mac theme keeps the drawings in DockMiniParts. Pixel art redraws them on a grid of
// whole-point squares, and Fantasy redraws them as storybook pieces in night blue and gold:
// the coffee cup becomes a tankard with gold bands and a curled handle. Like the originals,
// nothing here animates, so the art costs nothing between the once-a-minute redraws.

// MARK: Shared colors

enum ArtInk {
    // Pixel art: a dusk palette that matches the wallpaper.
    static let pxOutline = Color(red: 0.1, green: 0.06, blue: 0.2)
    static let pxBody = Color(red: 0.42, green: 0.33, blue: 0.68)
    static let pxShade = Color(red: 0.32, green: 0.24, blue: 0.56)
    static let pxLight = Color(red: 0.6, green: 0.51, blue: 0.88)
    static let pxPaper = Color(red: 0.78, green: 0.72, blue: 0.95)
    static let pxRed = Color(red: 0.93, green: 0.4, blue: 0.42)
    static let pxTrack = Color(red: 0.2, green: 0.15, blue: 0.36)
    // Fantasy: night blue, gold and old paper.
    static let gold = Color(red: 0.86, green: 0.7, blue: 0.4)
    static let goldLight = Color(red: 0.98, green: 0.86, blue: 0.56)
    static let goldDark = Color(red: 0.6, green: 0.45, blue: 0.22)
    static let night = Color(red: 0.2, green: 0.21, blue: 0.44)
    static let nightDeep = Color(red: 0.1, green: 0.11, blue: 0.27)
    static let coffee = Color(red: 0.4, green: 0.25, blue: 0.16)

    static var goldBand: LinearGradient {
        LinearGradient(colors: [goldLight, gold, goldDark], startPoint: .top, endPoint: .bottom)
    }
}

// MARK: Pixel grid

/// A small picture made of squares, `cols` by `rows`, each cell a color or empty.
struct PixelGrid {
    let cols: Int
    let rows: Int
    private(set) var cells: [Color?]

    init(_ cols: Int, _ rows: Int) {
        self.cols = max(cols, 1)
        self.rows = max(rows, 1)
        cells = Array(repeating: nil, count: self.cols * self.rows)
    }

    mutating func set(_ x: Int, _ y: Int, _ c: Color?) {
        guard x >= 0, y >= 0, x < cols, y < rows else { return }
        cells[y * cols + x] = c
    }

    mutating func fill(_ x: Int, _ y: Int, _ w: Int, _ h: Int, _ c: Color?) {
        guard w > 0, h > 0 else { return }
        for j in y..<(y + h) { for i in x..<(x + w) { set(i, j, c) } }
    }

    /// Draws the grid with squares `px` points wide, starting at `origin`.
    func draw(_ ctx: GraphicsContext, origin: CGPoint, px: CGFloat) {
        for (i, c) in cells.enumerated() {
            guard let c else { continue }
            let r = CGRect(x: origin.x + CGFloat(i % cols) * px, y: origin.y + CGFloat(i / cols) * px,
                           width: px, height: px)
            ctx.fill(Path(r), with: .color(c))
        }
    }
}

/// Lays a pixel picture out in whole points so every square stays sharp: `px` is the size
/// of one square, and the grid is as many squares as fit.
struct PixelLayout {
    let px: CGFloat
    let cols: Int
    let rows: Int
    let origin: CGPoint

    init(_ size: CGSize, rowsWanted: CGFloat, minPx: CGFloat = 1) {
        px = max(minPx, (size.height / rowsWanted).rounded(.down))
        cols = Int(size.width / px)
        rows = Int(size.height / px)
        origin = CGPoint(x: ((size.width - CGFloat(cols) * px) / 2).rounded(.down),
                         y: ((size.height - CGFloat(rows) * px) / 2).rounded(.down))
    }

    /// A rectangle of cells, in points.
    func rect(_ x: Int, _ y: Int, _ w: Int, _ h: Int) -> CGRect {
        CGRect(x: origin.x + CGFloat(x) * px, y: origin.y + CGFloat(y) * px,
               width: CGFloat(w) * px, height: CGFloat(h) * px)
    }
}

/// A box with a dark outline, its corners stepped in by one square, shaded at the bottom
/// and right and lit at the top and left: the pixel theme's basic block.
func pixelBox(_ g: inout PixelGrid, _ x: Int, _ y: Int, _ w: Int, _ h: Int,
              body: Color, light: Color, shade: Color, outline: Color = ArtInk.pxOutline) {
    guard w >= 4, h >= 4 else { g.fill(x, y, w, h, body); return }
    g.fill(x + 1, y, w - 2, h, outline)
    g.fill(x, y + 1, w, h - 2, outline)
    g.fill(x + 1, y + 1, w - 2, h - 2, body)
    g.fill(x + 1, y + 1, w - 2, 1, light)
    g.fill(x + 1, y + 1, 1, h - 2, light)
    g.fill(x + 1, y + h - 2, w - 2, 1, shade)
    g.fill(x + w - 2, y + 2, 1, h - 3, shade)
}

// MARK: Coffee cup clock

/// A pixel-art mug: steam rising in steps, the coffee in the theme's peach, the time on the
/// side in the pixel font, on a little saucer.
struct PixelMug: View {
    let time: String
    let line: String?
    let accent: Color

    var body: some View {
        GeometryReader { g in
            let lay = PixelLayout(g.size, rowsWanted: 26, minPx: 2)
            let steam = max(3, lay.rows / 5)
            let mugRows = max(8, lay.rows - steam - 3)
            let mugW = max(10, min(Int(Double(lay.cols) * 0.7), Int(Double(mugRows) * 2.4)))
            let x0 = max(2, (lay.cols - mugW - 4) / 2)
            let y0 = steam + 1
            ZStack(alignment: .topLeading) {
                Canvas { ctx, _ in
                    var p = PixelGrid(lay.cols, lay.rows)
                    // Steam: three wisps that zigzag up and fade.
                    let zig = [0, 0, 1, 1, 0, 0, -1, -1]
                    for (n, fx) in [0.28, 0.5, 0.72].enumerated() {
                        let bx = x0 + Int(Double(mugW) * fx)
                        for r in 0..<steam {
                            let fade = 0.5 * (1 - Double(r) / Double(steam + 1))
                            p.set(bx + zig[(r + n * 3) % zig.count], y0 - 2 - r, ArtInk.pxPaper.opacity(fade))
                        }
                    }
                    // The handle, a ring on the right.
                    let hy = y0 + 2, hh = max(5, mugRows * 6 / 10)
                    p.fill(x0 + mugW - 1, hy, 5, hh, ArtInk.pxOutline)
                    p.fill(x0 + mugW - 1, hy + 1, 4, hh - 2, ArtInk.pxBody)
                    p.fill(x0 + mugW - 1, hy + 2, 3, hh - 4, nil)
                    // The mug.
                    pixelBox(&p, x0, y0, mugW, mugRows, body: ArtInk.pxBody, light: ArtInk.pxLight, shade: ArtInk.pxShade)
                    // The coffee, seen over the rim.
                    p.fill(x0 + 1, y0 + 1, mugW - 2, 1, accent)
                    p.fill(x0 + 1, y0 + 2, mugW - 2, 1, ArtInk.pxOutline.opacity(0.55))
                    // The saucer.
                    let sy = y0 + mugRows
                    p.fill(x0 - 2, sy, mugW + 4, 1, ArtInk.pxPaper)
                    p.fill(x0 - 1, sy + 1, mugW + 2, 1, ArtInk.pxOutline)
                    p.draw(ctx, origin: lay.origin, px: lay.px)
                }
                let text = lay.rect(x0 + 2, y0 + 3, mugW - 4, mugRows - 5)
                VStack(spacing: lay.px) {
                    Text(time)
                        .font(.nook(size: text.height * (line == nil ? 0.62 : 0.5)))
                        .foregroundColor(ThemeStore.look.text)
                    if let line {
                        Text(line)
                            .font(.nook(size: text.height * 0.34))
                            .foregroundColor(ArtInk.pxPaper)
                    }
                }
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .frame(width: text.width, height: text.height)
                .offset(x: text.minX, y: text.minY)
            }
            .frame(width: g.size.width, height: g.size.height, alignment: .topLeading)
        }
    }
}

/// The fantasy coffee cup: a night-blue tankard with gold bands, a curled gold handle and a
/// gold diamond, steam turning into gold sparkles, and the time in a storybook serif.
struct FantasyMug: View {
    let time: String
    let line: String?
    let accent: Color

    var body: some View {
        GeometryReader { g in
            let h = g.size.height
            let cupH = h * 0.66
            let cupW = min(g.size.width * 0.7, cupH * 2.2)
            let band = max(2.5, cupH * 0.11)
            VStack(spacing: 0) {
                Wisps()
                    .frame(width: cupW * 0.6, height: h * 0.24)
                HStack(spacing: 0) {
                    ZStack {
                        TankardShape()
                            .fill(LinearGradient(colors: [ArtInk.night, ArtInk.nightDeep], startPoint: .top, endPoint: .bottom))
                        // The coffee over the rim.
                        Ellipse().fill(ArtInk.coffee)
                            .frame(width: cupW * 0.84, height: band * 0.9)
                            .frame(maxHeight: .infinity, alignment: .top)
                            .offset(y: -band * 0.35)
                        // Gold bands at the lip and the foot.
                        VStack(spacing: 0) {
                            Rectangle().fill(ArtInk.goldBand).frame(height: band)
                            Spacer(minLength: 0)
                            Rectangle().fill(ArtInk.goldBand).frame(height: band)
                        }
                        .clipShape(TankardShape())
                        TankardShape().stroke(ArtInk.gold.opacity(0.8), lineWidth: 1)
                        // A gold diamond set in the foot band.
                        Rectangle().fill(ArtInk.goldLight)
                            .overlay(Rectangle().stroke(ArtInk.goldDark, lineWidth: 0.75))
                            .frame(width: band * 1.1, height: band * 1.1)
                            .rotationEffect(.degrees(45))
                            .frame(maxHeight: .infinity, alignment: .bottom)
                            .offset(y: band * 0.35)
                        VStack(spacing: 0) {
                            Text(time)
                                .font(.nook(size: cupH * (line == nil ? 0.36 : 0.3), weight: .semibold, design: .serif)
                                    .monospacedDigit())
                                .foregroundColor(ThemeStore.look.text)
                            if let line {
                                Text(line)
                                    .font(.nook(size: cupH * 0.17, weight: .medium, design: .serif))
                                    .foregroundColor(ArtInk.gold)
                            }
                        }
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                        .padding(.horizontal, cupW * 0.08)
                        .padding(.vertical, band)
                    }
                    .frame(width: cupW, height: cupH)
                    TankardHandle()
                        .stroke(ArtInk.goldBand, style: StrokeStyle(lineWidth: max(1.5, h * 0.055), lineCap: .round))
                        .frame(width: cupH * 0.38, height: cupH * 0.72)
                        .padding(.leading, -1)
                }
                // A soft pool of candlelight under it.
                Ellipse().fill(ArtInk.gold.opacity(0.18))
                    .frame(width: cupW * 1.1, height: max(2, h * 0.06))
                    .offset(x: -cupH * 0.19)
            }
            .offset(x: cupH * 0.19)
            .frame(width: g.size.width, height: h)
        }
    }
}

/// A tankard's body: straight sides that widen a little toward the foot.
struct TankardShape: Shape {
    func path(in r: CGRect) -> Path {
        let lip = r.width * 0.04
        let round = r.height * 0.12
        var p = Path()
        p.move(to: CGPoint(x: r.minX + lip, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX - lip, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.maxY - round))
        p.addQuadCurve(to: CGPoint(x: r.maxX - round, y: r.maxY), control: CGPoint(x: r.maxX, y: r.maxY))
        p.addLine(to: CGPoint(x: r.minX + round, y: r.maxY))
        p.addQuadCurve(to: CGPoint(x: r.minX, y: r.maxY - round), control: CGPoint(x: r.minX, y: r.maxY))
        p.closeSubpath()
        return p
    }
}

/// A handle that leaves the lip, swings out and curls back in at the foot.
struct TankardHandle: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY + r.height * 0.06))
        p.addCurve(to: CGPoint(x: r.minX + r.width * 0.32, y: r.maxY - r.height * 0.1),
                   control1: CGPoint(x: r.maxX * 1.05, y: r.minY),
                   control2: CGPoint(x: r.maxX, y: r.maxY * 0.85))
        // The curl.
        p.addCurve(to: CGPoint(x: r.minX + r.width * 0.55, y: r.maxY - r.height * 0.26),
                   control1: CGPoint(x: r.minX + r.width * 0.12, y: r.maxY - r.height * 0.02),
                   control2: CGPoint(x: r.minX + r.width * 0.2, y: r.maxY - r.height * 0.3))
        return p
    }
}

/// Steam rising off the tankard and turning into three gold sparkles.
struct Wisps: View {
    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            ZStack(alignment: .topLeading) {
                Path { p in
                    for x in [w * 0.32, w * 0.62] {
                        p.move(to: CGPoint(x: x, y: h))
                        p.addCurve(to: CGPoint(x: x + w * 0.06, y: h * 0.3),
                                   control1: CGPoint(x: x - w * 0.12, y: h * 0.7),
                                   control2: CGPoint(x: x + w * 0.14, y: h * 0.55))
                    }
                }
                .stroke(LinearGradient(colors: [ThemeStore.look.text.opacity(0.32), .clear], startPoint: .bottom, endPoint: .top),
                        style: StrokeStyle(lineWidth: max(1, h * 0.1), lineCap: .round))
                Sparkle().fill(ArtInk.goldLight)
                    .frame(width: h * 0.42, height: h * 0.42)
                    .position(x: w * 0.42, y: h * 0.22)
                Sparkle().fill(ArtInk.gold)
                    .frame(width: h * 0.28, height: h * 0.28)
                    .position(x: w * 0.78, y: h * 0.4)
                Sparkle().fill(ArtInk.gold.opacity(0.7))
                    .frame(width: h * 0.2, height: h * 0.2)
                    .position(x: w * 0.14, y: h * 0.5)
            }
        }
    }
}

/// A four-pointed star.
struct Sparkle: Shape {
    func path(in r: CGRect) -> Path {
        let c = CGPoint(x: r.midX, y: r.midY)
        let pinch = min(r.width, r.height) * 0.12
        var p = Path()
        p.move(to: CGPoint(x: c.x, y: r.minY))
        p.addQuadCurve(to: CGPoint(x: r.maxX, y: c.y), control: CGPoint(x: c.x + pinch, y: c.y - pinch))
        p.addQuadCurve(to: CGPoint(x: c.x, y: r.maxY), control: CGPoint(x: c.x + pinch, y: c.y + pinch))
        p.addQuadCurve(to: CGPoint(x: r.minX, y: c.y), control: CGPoint(x: c.x - pinch, y: c.y + pinch))
        p.addQuadCurve(to: CGPoint(x: c.x, y: r.minY), control: CGPoint(x: c.x - pinch, y: c.y - pinch))
        p.closeSubpath()
        return p
    }
}

/// A gold diamond of a given size.
struct ArtDiamond: View {
    let size: CGFloat
    var body: some View {
        Rectangle().fill(ArtInk.goldLight)
            .overlay(Rectangle().stroke(ArtInk.goldDark, lineWidth: 0.75))
            .frame(width: size, height: size)
            .rotationEffect(.degrees(45))
    }
}

// MARK: Desk calendar

/// A pixel calendar page: a red top with two binder rings, the weekday on it, the date below.
struct PixelDate: View {
    let date: Date

    var body: some View {
        GeometryReader { g in
            let lay = PixelLayout(g.size, rowsWanted: 20, minPx: 1)
            let head = max(4, lay.rows * 3 / 10)
            ZStack(alignment: .topLeading) {
                Canvas { ctx, _ in
                    var p = PixelGrid(lay.cols, lay.rows)
                    pixelBox(&p, 0, 0, lay.cols, lay.rows, body: ArtInk.pxBody, light: ArtInk.pxLight, shade: ArtInk.pxShade)
                    p.fill(1, 1, lay.cols - 2, head, ArtInk.pxRed)
                    p.fill(1, head + 1, lay.cols - 2, 1, ArtInk.pxOutline)
                    for x in [lay.cols / 4, lay.cols - 1 - lay.cols / 4] {
                        p.fill(x, 0, 1, 2, ArtInk.pxPaper)
                    }
                    p.draw(ctx, origin: lay.origin, px: lay.px)
                }
                let top = lay.rect(1, 1, lay.cols - 2, head)
                Text(date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                    .font(.nook(size: top.height * 0.8))
                    .foregroundColor(.white)
                    .frame(width: top.width, height: top.height)
                    .offset(x: top.minX, y: top.minY + lay.px * 0.5)
                let low = lay.rect(1, head + 2, lay.cols - 2, lay.rows - head - 3)
                Text(date.formatted(.dateTime.day()))
                    .font(.nook(size: low.height * 0.72))
                    .foregroundColor(ThemeStore.look.text)
                    .frame(width: low.width, height: low.height)
                    .offset(x: low.minX, y: low.minY)
            }
            .lineLimit(1)
            .minimumScaleFactor(0.5)
        }
    }
}

/// A fantasy calendar page: night blue in a gold frame, the weekday in gold, the date in serif.
struct FantasyDate: View {
    let date: Date

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            let shape = RoundedRectangle(cornerRadius: w * 0.18, style: .continuous)
            VStack(spacing: -w * 0.03) {
                Text(date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                    .font(.nook(size: w * 0.18, weight: .semibold, design: .serif))
                    .tracking(1)
                    .foregroundColor(ArtInk.gold)
                Text(date.formatted(.dateTime.day()))
                    .font(.nook(size: w * 0.46, weight: .medium, design: .serif).monospacedDigit())
                    .foregroundColor(ThemeStore.look.text)
            }
            .frame(width: w, height: g.size.height)
            .background(shape.fill(LinearGradient(colors: [ArtInk.night, ArtInk.nightDeep], startPoint: .top, endPoint: .bottom)))
            .overlay(shape.strokeBorder(ArtInk.gold.opacity(0.8), lineWidth: 1.25))
            .overlay(shape.inset(by: 3).stroke(ArtInk.gold.opacity(0.3), lineWidth: 0.75))
            .overlay(alignment: .bottom) { ArtDiamond(size: max(4, w * 0.11)).offset(y: w * 0.055) }
        }
    }
}

// MARK: Timer ring

/// A ring of sixteen square pixels; the lit ones show the time left.
struct PixelRing<Inner: View>: View {
    let value: Double
    let color: Color
    @ViewBuilder var inner: Inner

    var body: some View {
        GeometryReader { g in
            let w = min(g.size.width, g.size.height)
            let dot = max(2, (w * 0.15).rounded(.down))
            let lit = Int((max(0, min(1, value)) * 16).rounded(.up))
            ZStack {
                Canvas { ctx, size in
                    let c = CGPoint(x: size.width / 2, y: size.height / 2)
                    let r = w / 2 - dot * 0.7
                    for i in 0..<16 {
                        let a = (-90 + Double(i) * 22.5) * .pi / 180
                        let x = (c.x + r * CGFloat(cos(a)) - dot / 2).rounded()
                        let y = (c.y + r * CGFloat(sin(a)) - dot / 2).rounded()
                        let box = CGRect(x: x, y: y, width: dot, height: dot)
                        ctx.fill(Path(box.insetBy(dx: -1, dy: -1)), with: .color(ArtInk.pxOutline))
                        ctx.fill(Path(box), with: .color(i < lit ? color : ArtInk.pxTrack))
                    }
                }
                inner
            }
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

/// A gold-rimmed dial with twelve ticks, filling in the timer's color.
struct FantasyRing<Inner: View>: View {
    let value: Double
    let color: Color
    @ViewBuilder var inner: Inner

    var body: some View {
        GeometryReader { g in
            let w = min(g.size.width, g.size.height)
            ZStack {
                Circle().fill(ArtInk.nightDeep.opacity(0.7))
                Circle().stroke(ArtInk.gold.opacity(0.8), lineWidth: 1.25)
                Circle().trim(from: 0, to: max(0.02, min(1, value)))
                    .stroke(color, style: StrokeStyle(lineWidth: w * 0.09, lineCap: .butt))
                    .rotationEffect(.degrees(-90))
                    .padding(w * 0.1)
                ForEach(0..<12, id: \.self) { i in
                    Rectangle().fill(ArtInk.gold.opacity(i % 3 == 0 ? 0.9 : 0.45))
                        .frame(width: 1, height: w * (i % 3 == 0 ? 0.08 : 0.05))
                        .offset(y: -w * 0.44)
                        .rotationEffect(.degrees(Double(i) * 30))
                }
                ArtDiamond(size: max(3.5, w * 0.1)).offset(y: -w * 0.5)
                inner
            }
            .padding(w * 0.04)
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

// MARK: Battery

/// A pixel battery that fills in ten cells, the number on top.
struct PixelBattery: View {
    let percent: Int
    let charging: Bool
    let color: Color

    var body: some View {
        GeometryReader { g in
            let lay = PixelLayout(g.size, rowsWanted: 12, minPx: 2)
            let bodyW = lay.cols - 2
            let cells = 10
            let lit = Int((Double(min(max(percent, 0), 100)) / 10).rounded(.up))
            ZStack(alignment: .topLeading) {
                Canvas { ctx, _ in
                    var p = PixelGrid(lay.cols, lay.rows)
                    pixelBox(&p, 0, 0, bodyW, lay.rows, body: ArtInk.pxTrack, light: ArtInk.pxTrack, shade: ArtInk.pxTrack)
                    p.fill(bodyW, lay.rows / 3, 2, lay.rows - 2 * (lay.rows / 3), ArtInk.pxOutline)
                    // Ten cells with one-square gaps.
                    let inner = bodyW - 4
                    let cw = max(1, (inner - (cells - 1)) / cells)
                    let used = cw * cells + (cells - 1)
                    let start = 2 + (inner - used) / 2
                    for i in 0..<cells {
                        p.fill(start + i * (cw + 1), 2, cw, lay.rows - 4, i < lit ? color : ArtInk.pxShade.opacity(0.6))
                    }
                    p.draw(ctx, origin: lay.origin, px: lay.px)
                }
                let r = lay.rect(0, 0, bodyW, lay.rows)
                Text((charging ? "+" : "") + "\(percent)%")
                    .font(.nook(size: r.height * 0.62))
                    .foregroundColor(.white)
                    // A dark plate behind the number so it reads over the cells.
                    .padding(.horizontal, lay.px * 2)
                    .padding(.vertical, lay.px)
                    .background(Rectangle().fill(ArtInk.pxOutline))
                    .frame(width: r.width, height: r.height)
                    .offset(x: r.minX, y: r.minY)
            }
        }
    }
}

/// A fantasy battery: a gold-framed bar like a hero's health in a storybook game.
struct FantasyBattery: View {
    let percent: Int
    let charging: Bool
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let inset = h * 0.16
            let track = w - 2 * h * 0.3
            ZStack {
                Capsule().fill(ArtInk.nightDeep)
                Capsule()
                    .fill(LinearGradient(colors: [color.opacity(0.95), color.opacity(0.65)], startPoint: .top, endPoint: .bottom))
                    .frame(width: max(h * 0.4, (track - 2 * inset) * CGFloat(min(max(percent, 0), 100)) / 100))
                    .frame(maxWidth: track - 2 * inset, alignment: .leading)
                    .padding(.vertical, inset)
                Capsule().strokeBorder(ArtInk.goldBand, lineWidth: 1.5)
                    .frame(width: track)
                HStack(spacing: h * 0.08) {
                    if charging {
                        Image(systemName: "bolt.fill").font(.nook(size: h * 0.38, weight: .bold))
                    }
                    Text("\(percent)%").font(.nook(size: h * 0.44, weight: .semibold, design: .serif).monospacedDigit())
                }
                .foregroundColor(ThemeStore.look.text)
                .shadow(color: .black.opacity(0.5), radius: 1.5)
                HStack {
                    ArtDiamond(size: h * 0.34)
                    Spacer(minLength: 0)
                    ArtDiamond(size: h * 0.34)
                }
                .padding(.horizontal, h * 0.06)
            }
            .frame(width: w, height: h)
        }
    }
}

// MARK: App-style tiles

/// A pixel button: the symbol on a square with stepped corners, lit top-left, shaded
/// bottom-right.
struct PixelTile: View {
    let icon: String
    let tint: Color
    var badge: String?

    var body: some View {
        GeometryReader { g in
            let lay = PixelLayout(g.size, rowsWanted: 16, minPx: 2)
            ZStack(alignment: .topTrailing) {
                Canvas { ctx, _ in
                    var p = PixelGrid(lay.cols, lay.rows)
                    pixelBox(&p, 0, 0, lay.cols, lay.rows, body: tint,
                             light: Color.white.opacity(0.45), shade: Color.black.opacity(0.28))
                    p.draw(ctx, origin: lay.origin, px: lay.px)
                }
                Image(systemName: icon)
                    .font(.system(size: g.size.width * 0.44, weight: .heavy))
                    .foregroundColor(.white)
                    .shadow(color: ArtInk.pxOutline.opacity(0.8), radius: 0, x: lay.px * 0.5, y: lay.px * 0.5)
                    .frame(width: g.size.width, height: g.size.height)
                if let badge, !badge.isEmpty {
                    Text(badge)
                        .font(.nook(size: g.size.width * 0.26))
                        .foregroundColor(.white)
                        .padding(.horizontal, lay.px * 2)
                        .frame(minWidth: g.size.width * 0.4, minHeight: g.size.width * 0.4)
                        .background(Rectangle().fill(ArtInk.pxRed).overlay(Rectangle().strokeBorder(ArtInk.pxOutline, lineWidth: lay.px)))
                        .offset(x: g.size.width * 0.12, y: -g.size.width * 0.12)
                }
            }
        }
    }
}

/// A fantasy tile: the symbol on a deep jewel-toned square in a gold frame.
struct FantasyTile: View {
    let icon: String
    let tint: Color
    var badge: String?

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            let shape = RoundedRectangle(cornerRadius: w * 0.24, style: .continuous)
            ZStack(alignment: .topTrailing) {
                shape.fill(LinearGradient(colors: [tint.opacity(0.85), tint.opacity(0.45)], startPoint: .top, endPoint: .bottom))
                    .background(shape.fill(ArtInk.nightDeep))
                    .overlay(shape.strokeBorder(ArtInk.gold.opacity(0.85), lineWidth: 1.25))
                    .overlay(shape.inset(by: 3).stroke(ArtInk.gold.opacity(0.28), lineWidth: 0.75))
                    .overlay(Image(systemName: icon)
                        .font(.nook(size: w * 0.44, weight: .semibold))
                        .foregroundColor(ThemeStore.look.text))
                if let badge, !badge.isEmpty {
                    Text(badge)
                        .font(.nook(size: w * 0.26, weight: .bold, design: .serif).monospacedDigit())
                        .foregroundColor(ArtInk.nightDeep)
                        .padding(.horizontal, w * 0.08)
                        .frame(minWidth: w * 0.4, minHeight: w * 0.4)
                        .background(Capsule().fill(ArtInk.goldBand))
                        .offset(x: w * 0.12, y: -w * 0.12)
                }
            }
        }
    }
}

// MARK: Focus rounds

/// Today's focus rounds as stacks of pixel blocks.
struct PixelBars: View {
    let minutes: [Int]
    let color: Color

    var body: some View {
        GeometryReader { g in
            let lay = PixelLayout(g.size, rowsWanted: 20, minPx: 1)
            Canvas { ctx, _ in
                var p = PixelGrid(lay.cols, lay.rows)
                pixelBox(&p, 0, 0, lay.cols, lay.rows, body: ArtInk.pxTrack, light: ArtInk.pxTrack, shade: ArtInk.pxOutline.opacity(0.5))
                let shown = Array(minutes.suffix(5))
                let top = max(shown.max() ?? 1, 25)
                let n = max(shown.count, 4)
                let barW = max(1, (lay.cols - 6 - (n - 1)) / n)
                let room = lay.rows - 6
                for i in 0..<n {
                    let m = i < shown.count ? shown[i] : 0
                    let tall = shown.isEmpty ? 1 : max(1, Int(Double(room) * Double(m) / Double(top)))
                    let x = 3 + i * (barW + 1)
                    // Blocks two squares tall with a one-square gap, like a stacked meter.
                    var y = lay.rows - 3
                    var left = tall
                    while left > 0 {
                        let hgt = min(2, left)
                        p.fill(x, y - hgt + 1, barW, hgt, shown.isEmpty ? ArtInk.pxShade : color)
                        y -= 3
                        left -= 3
                    }
                }
                p.draw(ctx, origin: lay.origin, px: lay.px)
            }
        }
    }
}

/// Today's focus rounds as gold-capped bars in a framed night-blue panel.
struct FantasyBars: View {
    let minutes: [Int]
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shown = Array(minutes.suffix(5))
            let top = max(shown.max() ?? 1, 25)
            let shape = RoundedRectangle(cornerRadius: w * 0.18, style: .continuous)
            HStack(alignment: .bottom, spacing: w * 0.08) {
                if shown.isEmpty {
                    ForEach(0..<4, id: \.self) { _ in
                        Rectangle().fill(ArtInk.gold.opacity(0.25)).frame(height: h * 0.12)
                    }
                } else {
                    ForEach(Array(shown.enumerated()), id: \.offset) { _, m in
                        VStack(spacing: 0) {
                            Rectangle().fill(ArtInk.goldBand).frame(height: max(1.5, h * 0.05))
                            Rectangle().fill(LinearGradient(colors: [color, color.opacity(0.55)], startPoint: .top, endPoint: .bottom))
                        }
                        .frame(height: max(h * 0.12, h * 0.6 * CGFloat(m) / CGFloat(top)))
                    }
                }
            }
            .padding(w * 0.17)
            .frame(width: w, height: h, alignment: .bottom)
            .background(shape.fill(LinearGradient(colors: [ArtInk.night, ArtInk.nightDeep], startPoint: .top, endPoint: .bottom)))
            .overlay(shape.strokeBorder(ArtInk.gold.opacity(0.8), lineWidth: 1.25))
        }
    }
}

// MARK: Note paper

/// The note's paper in each theme: a sticky note on the Mac, a stepped pixel page, a small
/// scroll with rolled gold ends, a terminal, parchment, a Christmas card or washi paper.
struct NotePaper: View {
    let accent: Color

    var body: some View { art.ambience(AmbientSlot.note) }

    @ViewBuilder private var art: some View {
        switch ThemeStore.look.theme {
        case .standard:
            StickyShape()
                .fill(LinearGradient(colors: [accent.opacity(0.42), accent.opacity(0.26)], startPoint: .top, endPoint: .bottom))
                .overlay(StickyShape().stroke(accent.opacity(0.5), lineWidth: 0.75))
        case .pixel:
            GeometryReader { g in
                let lay = PixelLayout(g.size, rowsWanted: 18, minPx: 2)
                Canvas { ctx, _ in
                    var p = PixelGrid(lay.cols, lay.rows)
                    pixelBox(&p, 0, 0, lay.cols, lay.rows, body: ArtInk.pxShade, light: ArtInk.pxBody, shade: ArtInk.pxOutline.opacity(0.6))
                    // A folded corner, stepped.
                    let f = max(3, lay.rows / 4)
                    for i in 0..<f {
                        p.fill(lay.cols - f + i, 0, f - i, 1, nil)
                        p.fill(lay.cols - f + i, i, 1, 1, ArtInk.pxOutline)
                    }
                    for i in 0..<f { p.fill(lay.cols - f, i, i, 1, accent.opacity(0.75)) }
                    p.draw(ctx, origin: lay.origin, px: lay.px)
                }
            }
        case .fantasy:
            GeometryReader { g in
                let h = g.size.height
                let roll = h * 0.22
                ZStack {
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill(LinearGradient(colors: [accent.opacity(0.3), accent.opacity(0.16)], startPoint: .top, endPoint: .bottom))
                        .background(RoundedRectangle(cornerRadius: 3).fill(ArtInk.nightDeep))
                        .overlay(RoundedRectangle(cornerRadius: 3).strokeBorder(ArtInk.gold.opacity(0.45), lineWidth: 0.75))
                        .padding(.horizontal, roll * 0.6)
                    HStack {
                        Capsule().fill(ArtInk.goldBand).frame(width: roll)
                        Spacer(minLength: 0)
                        Capsule().fill(ArtInk.goldBand).frame(width: roll)
                    }
                    .padding(.vertical, -h * 0.04)
                }
            }
        case .cyberpunk: CyberNote()
        case .scriptorium: ScriptoriumNote()
        case .christmas: ChristmasNote()
        case .japan: WashiNote()
        }
    }
}
