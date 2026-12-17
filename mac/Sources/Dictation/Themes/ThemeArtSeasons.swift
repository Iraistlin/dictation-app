import SwiftUI

// MARK: Christmas and Feudal Japan art for the dock's previews
//
// Christmas redraws the pieces as a holiday table: a red knit mug with a candy-cane handle,
// a gift-tag calendar, a wreath for the timer, a candy-cane battery and stacked presents.
// Feudal Japan redraws them in lacquer, washi paper and ink: a tea bowl, a hanging-scroll
// calendar, a brushed ring, a bamboo battery. Nothing animates.

// MARK: Christmas

/// A red Christmas mug: a white knit band with a zigzag, whipped cream on top, a candy-cane
/// handle and the time in white.
struct ChristmasMug: View {
    let time: String
    let line: String?
    let accent: Color

    var body: some View {
        GeometryReader { g in
            let h = g.size.height
            let cupH = h * 0.64
            let cupW = min(g.size.width * 0.72, cupH * 2.1)
            let band = cupH * 0.16
            VStack(spacing: 0) {
                Steam(color: Color.white.opacity(0.4))
                    .frame(width: cupW * 0.34, height: h * 0.15)
                HStack(spacing: -cupH * 0.05) {
                    ZStack {
                        CupShape().fill(LinearGradient(colors: [ArtInk.xmRed, ArtInk.xmRedDark], startPoint: .top, endPoint: .bottom))
                        // The knit band, with a zigzag.
                        ZStack {
                            Rectangle().fill(ArtInk.xmSnow)
                            ZigZag().stroke(ArtInk.xmGreen, lineWidth: max(1, band * 0.22))
                                .padding(.vertical, band * 0.22)
                        }
                        .frame(height: band)
                        .frame(maxHeight: .infinity, alignment: .bottom)
                        .padding(.bottom, cupH * 0.2)
                        .clipShape(CupShape())
                        VStack(spacing: 0) {
                            Text(time)
                                .font(.nook(size: cupH * (line == nil ? 0.34 : 0.3), weight: .bold, design: .rounded)
                                    .monospacedDigit())
                                .foregroundColor(ArtInk.xmSnow)
                            if let line {
                                Text(line)
                                    .font(.nook(size: cupH * 0.15, weight: .semibold, design: .rounded))
                                    .foregroundColor(ArtInk.xmGold)
                            }
                        }
                        .lineLimit(1)
                        .minimumScaleFactor(0.55)
                        .padding(.horizontal, cupW * 0.08)
                        .frame(maxHeight: .infinity, alignment: .top)
                        .padding(.top, cupH * 0.14)
                        // Whipped cream over the rim.
                        HStack(spacing: -cupW * 0.1) {
                            ForEach(0..<5, id: \.self) { i in
                                Ellipse().fill(ArtInk.xmSnow)
                                    .frame(width: cupW * 0.26, height: cupH * (i % 2 == 0 ? 0.2 : 0.26))
                            }
                        }
                        .frame(maxHeight: .infinity, alignment: .top)
                        .offset(y: -cupH * 0.1)
                    }
                    .frame(width: cupW, height: cupH)
                    .overlay(alignment: .bottomLeading) {
                        Holly().frame(width: cupH * 0.42, height: cupH * 0.3).offset(x: -cupH * 0.12, y: cupH * 0.06)
                    }
                    // A candy-cane handle.
                    ZStack {
                        RoundedRectangle(cornerRadius: cupH * 0.2, style: .continuous)
                            .stroke(ArtInk.xmSnow, lineWidth: max(2, h * 0.07))
                        RoundedRectangle(cornerRadius: cupH * 0.2, style: .continuous)
                            .stroke(ArtInk.xmRed, style: StrokeStyle(lineWidth: max(2, h * 0.07), dash: [2.5, 2.5]))
                    }
                    .frame(width: cupH * 0.36, height: cupH * 0.48)
                    .padding(.bottom, cupH * 0.14)
                }
                Capsule().fill(Color.white.opacity(0.2))
                    .frame(width: cupW * 1.1, height: max(1.5, h * 0.05))
                    .padding(.top, h * 0.015)
                    .offset(x: -cupH * 0.15)
            }
            .offset(x: cupH * 0.15)
            .frame(width: g.size.width, height: h)
        }
    }
}

/// A zigzag across the middle of its frame.
struct ZigZag: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        let step = max(3, r.height)
        var x = r.minX
        var up = true
        p.move(to: CGPoint(x: x, y: r.maxY))
        while x < r.maxX {
            x += step
            p.addLine(to: CGPoint(x: x, y: up ? r.minY : r.maxY))
            up.toggle()
        }
        return p
    }
}

/// A gift-tag calendar: a red top with the weekday, the date in pine green on snow white,
/// and a sprig of holly.
struct ChristmasDate: View {
    let date: Date

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shape = RoundedRectangle(cornerRadius: w * 0.18, style: .continuous)
            VStack(spacing: 0) {
                Text(date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                    .font(.nook(size: w * 0.17, weight: .heavy, design: .rounded))
                    .foregroundColor(ArtInk.xmSnow)
                    .frame(maxWidth: .infinity)
                    .frame(height: h * 0.32)
                    .background(ArtInk.xmRed)
                Text(date.formatted(.dateTime.day()))
                    .font(.nook(size: w * 0.42, weight: .bold, design: .rounded).monospacedDigit())
                    .foregroundColor(ArtInk.xmGreenDeep)
                    .frame(maxHeight: .infinity)
            }
            .frame(width: w, height: h)
            .background(ArtInk.xmSnow)
            .clipShape(shape)
            .overlay(shape.strokeBorder(ArtInk.xmGold, lineWidth: 1.25))
            .overlay(alignment: .topTrailing) {
                Holly().frame(width: w * 0.36, height: w * 0.26).offset(x: w * 0.1, y: -w * 0.1)
            }
        }
    }
}

/// A wreath for the timer: a ring of green leaves with red berries, the time left as a gold
/// ribbon over it.
struct WreathRing<Inner: View>: View {
    let value: Double
    let color: Color
    @ViewBuilder var inner: Inner

    var body: some View {
        GeometryReader { g in
            let w = min(g.size.width, g.size.height)
            ZStack {
                Circle().stroke(ArtInk.xmGreenDeep, lineWidth: w * 0.18).padding(w * 0.09)
                ForEach(0..<16, id: \.self) { i in
                    Ellipse().fill(i % 2 == 0 ? ArtInk.xmGreen : Color(red: 0.18, green: 0.55, blue: 0.34))
                        .frame(width: w * 0.12, height: w * 0.2)
                        .rotationEffect(.degrees(40))
                        .offset(y: -w * 0.41)
                        .rotationEffect(.degrees(Double(i) * 22.5))
                }
                Circle().trim(from: 0, to: max(0.02, min(1, value)))
                    .stroke(color, style: StrokeStyle(lineWidth: w * 0.06, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .padding(w * 0.09)
                ForEach(0..<4, id: \.self) { i in
                    Circle().fill(ArtInk.xmRed)
                        .frame(width: w * 0.08, height: w * 0.08)
                        .offset(y: -w * 0.41)
                        .rotationEffect(.degrees(45 + Double(i) * 90))
                }
                inner
            }
            .padding(w * 0.02)
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

/// A candy-cane battery: red and white stripes filling to the charge, on pine green.
struct CandyCaneBattery: View {
    let percent: Int
    let charging: Bool
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let inset = h * 0.14
            let fill = (w - 2 * inset) * CGFloat(min(max(percent, 0), 100)) / 100
            ZStack(alignment: .leading) {
                Capsule().fill(ArtInk.xmGreenDeep)
                Canvas(rendersAsynchronously: false) { ctx, size in
                    ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .color(ArtInk.xmSnow))
                    var stripes = Path()
                    let step = max(4, size.height * 0.9)
                    var x = -size.height
                    while x < size.width {
                        stripes.move(to: CGPoint(x: x, y: size.height))
                        stripes.addLine(to: CGPoint(x: x + step * 0.5, y: size.height))
                        stripes.addLine(to: CGPoint(x: x + step * 0.5 + size.height, y: 0))
                        stripes.addLine(to: CGPoint(x: x + size.height, y: 0))
                        stripes.closeSubpath()
                        x += step
                    }
                    ctx.fill(stripes, with: .color(percent <= 20 ? color : ArtInk.xmRed))
                }
                .frame(width: max(h * 0.4, fill))
                .clipShape(Capsule())
                .padding(inset)
                Capsule().strokeBorder(ArtInk.xmGold, lineWidth: 1.5)
                HStack(spacing: h * 0.06) {
                    if charging {
                        Image(systemName: "bolt.fill").font(.nook(size: h * 0.38, weight: .bold))
                    }
                    Text("\(percent)%").font(.nook(size: h * 0.44, weight: .heavy, design: .rounded).monospacedDigit())
                }
                .foregroundColor(.white)
                // A green tag under the number, so it reads over the stripes.
                .padding(.horizontal, h * 0.2)
                .background(Capsule().fill(ArtInk.xmGreenDeep.opacity(0.85)))
                .frame(maxWidth: .infinity)
            }
            .frame(width: w, height: h)
        }
    }
}

/// A wrapped present: the app's color with a gold ribbon and bow, the symbol in white.
struct PresentTile: View {
    let icon: String
    let tint: Color
    var badge: String?

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            let shape = RoundedRectangle(cornerRadius: w * 0.18, style: .continuous)
            ZStack(alignment: .topTrailing) {
                ZStack {
                    shape.fill(LinearGradient(colors: [tint, tint.opacity(0.7)], startPoint: .top, endPoint: .bottom))
                        .background(shape.fill(ArtInk.xmGreenDeep))
                    // The ribbon, crossing behind the symbol.
                    Rectangle().fill(ArtInk.xmGold.opacity(0.85)).frame(width: w * 0.12)
                    Rectangle().fill(ArtInk.xmGold.opacity(0.85)).frame(height: w * 0.12)
                    Circle().fill(tint).frame(width: w * 0.56, height: w * 0.56)
                        .overlay(Circle().strokeBorder(ArtInk.xmGold, lineWidth: 1))
                    Image(systemName: icon)
                        .font(.nook(size: w * 0.3, weight: .bold))
                        .foregroundColor(.white)
                }
                .clipShape(shape)
                .overlay(shape.strokeBorder(Color.white.opacity(0.35), lineWidth: 1))
                // The bow on top.
                HStack(spacing: 0) {
                    Ellipse().fill(ArtInk.xmGold).frame(width: w * 0.2, height: w * 0.13).rotationEffect(.degrees(20))
                    Ellipse().fill(ArtInk.xmGold).frame(width: w * 0.2, height: w * 0.13).rotationEffect(.degrees(-20))
                }
                .frame(maxWidth: .infinity)
                .offset(y: -w * 0.06)
                if let badge, !badge.isEmpty {
                    // A red bauble with a gold cap.
                    Text(badge)
                        .font(.nook(size: w * 0.24, weight: .heavy, design: .rounded).monospacedDigit())
                        .foregroundColor(.white)
                        .padding(.horizontal, w * 0.06)
                        .frame(minWidth: w * 0.4, minHeight: w * 0.4)
                        .background(Circle().fill(ArtInk.xmRed))
                        .overlay(alignment: .top) {
                            Rectangle().fill(ArtInk.xmGold).frame(width: w * 0.1, height: w * 0.06).offset(y: -w * 0.04)
                        }
                        .offset(x: w * 0.12, y: -w * 0.12)
                }
            }
        }
    }
}

/// Focus rounds as stacked presents: each round a box, taller for longer rounds.
struct PresentBars: View {
    let minutes: [Int]
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shown = Array(minutes.suffix(5))
            let top = max(shown.max() ?? 1, 25)
            let shape = RoundedRectangle(cornerRadius: w * 0.18, style: .continuous)
            HStack(alignment: .bottom, spacing: w * 0.07) {
                if shown.isEmpty {
                    ForEach(0..<4, id: \.self) { _ in
                        Rectangle().fill(ArtInk.xmSnow.opacity(0.2)).frame(height: h * 0.1)
                    }
                } else {
                    ForEach(Array(shown.enumerated()), id: \.offset) { i, m in
                        ZStack {
                            Rectangle().fill(i % 2 == 0 ? ArtInk.xmRed : ArtInk.xmGreen)
                            Rectangle().fill(ArtInk.xmGold).frame(width: max(1, w * 0.025))
                        }
                        .frame(height: max(h * 0.12, h * 0.56 * CGFloat(m) / CGFloat(top)))
                        .overlay(alignment: .top) {
                            Circle().fill(ArtInk.xmGold).frame(width: w * 0.06, height: w * 0.06).offset(y: -w * 0.03)
                        }
                    }
                }
            }
            .padding(w * 0.16)
            .frame(width: w, height: h, alignment: .bottom)
            .background(shape.fill(ArtInk.xmGreenDeep))
            .overlay(shape.strokeBorder(ArtInk.xmGold.opacity(0.7), lineWidth: 1.25))
        }
    }
}

/// The note as a green card with a dotted gold border and a sprig of holly.
struct ChristmasNote: View {
    var body: some View {
        GeometryReader { g in
            let h = g.size.height
            let shape = RoundedRectangle(cornerRadius: 5, style: .continuous)
            ZStack(alignment: .topTrailing) {
                shape.fill(LinearGradient(colors: [ArtInk.xmGreen, ArtInk.xmGreenDeep], startPoint: .top, endPoint: .bottom))
                shape.inset(by: 2.5).stroke(ArtInk.xmGold.opacity(0.7), style: StrokeStyle(lineWidth: 1, dash: [1.5, 3]))
                Holly().frame(width: h * 0.36, height: h * 0.26).offset(x: h * 0.06, y: -h * 0.08)
            }
        }
    }
}

// MARK: Feudal Japan

/// A tea bowl: dark glaze with a vermilion band and a blossom, green tea at the rim, the time
/// in washi white.
struct TeaBowl: View {
    let time: String
    let line: String?
    let accent: Color

    var body: some View {
        GeometryReader { g in
            let h = g.size.height
            let bowlH = h * 0.6
            let bowlW = min(g.size.width * 0.82, bowlH * 2.5)
            VStack(spacing: 0) {
                Steam(color: ArtInk.jpWashi.opacity(0.32))
                    .frame(width: bowlW * 0.3, height: h * 0.18)
                ZStack {
                    BowlShape().fill(LinearGradient(colors: [Color(red: 0.2, green: 0.17, blue: 0.24), ArtInk.jpSumi],
                                                    startPoint: .top, endPoint: .bottom))
                    // The tea, seen over the rim.
                    Ellipse().fill(ArtInk.jpMatcha)
                        .frame(width: bowlW * 0.92, height: bowlH * 0.12)
                        .frame(maxHeight: .infinity, alignment: .top)
                    Rectangle().fill(ArtInk.jpShu)
                        .frame(height: max(1.5, bowlH * 0.06))
                        .frame(maxHeight: .infinity, alignment: .top)
                        .padding(.top, bowlH * 0.16)
                        .clipShape(BowlShape())
                    Blossom().fill(ArtInk.jpSakura)
                        .frame(width: bowlH * 0.2, height: bowlH * 0.2)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                        .padding(.trailing, bowlW * 0.16)
                        .padding(.bottom, bowlH * 0.2)
                    VStack(spacing: 0) {
                        Text(time)
                            .font(.nook(size: bowlH * (line == nil ? 0.36 : 0.3), weight: .semibold, design: .serif)
                                .monospacedDigit())
                            .foregroundColor(ArtInk.jpWashi)
                        if let line {
                            Text(line)
                                .font(.nook(size: bowlH * 0.16, weight: .medium, design: .serif))
                                .foregroundColor(ArtInk.jpSakura)
                        }
                    }
                    .lineLimit(1)
                    .minimumScaleFactor(0.55)
                    .padding(.horizontal, bowlW * 0.14)
                    .padding(.top, bowlH * 0.22)
                    BowlShape().stroke(ArtInk.jpShu.opacity(0.6), lineWidth: 0.75)
                }
                .frame(width: bowlW, height: bowlH)
                // The foot ring.
                Rectangle().fill(ArtInk.jpSumi)
                    .frame(width: bowlW * 0.3, height: max(2, h * 0.06))
                    .overlay(Rectangle().stroke(ArtInk.jpShu.opacity(0.5), lineWidth: 0.5))
            }
            .frame(width: g.size.width, height: h)
        }
    }
}

/// A tea bowl's side view: a flat rim curving round to a narrower base.
struct BowlShape: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.minY))
        p.addCurve(to: CGPoint(x: r.midX + r.width * 0.22, y: r.maxY),
                   control1: CGPoint(x: r.maxX, y: r.minY + r.height * 0.55),
                   control2: CGPoint(x: r.maxX - r.width * 0.12, y: r.maxY))
        p.addLine(to: CGPoint(x: r.midX - r.width * 0.22, y: r.maxY))
        p.addCurve(to: CGPoint(x: r.minX, y: r.minY),
                   control1: CGPoint(x: r.minX + r.width * 0.12, y: r.maxY),
                   control2: CGPoint(x: r.minX, y: r.minY + r.height * 0.55))
        p.closeSubpath()
        return p
    }
}

/// A hanging-scroll calendar: a vermilion lintel with the weekday, the date in ink on washi,
/// rolled ends top and bottom.
struct ScrollDate: View {
    let date: Date

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let rod = max(2, h * 0.07)
            VStack(spacing: 0) {
                Capsule().fill(ArtInk.jpSumi).frame(width: w * 0.96, height: rod)
                VStack(spacing: 0) {
                    Text(date.formatted(.dateTime.weekday(.abbreviated)).uppercased())
                        .font(.nook(size: w * 0.15, weight: .semibold, design: .serif))
                        .tracking(1)
                        .foregroundColor(ArtInk.jpWashi)
                        .frame(maxWidth: .infinity)
                        .frame(height: h * 0.26)
                        .background(ArtInk.jpShu)
                    Text(date.formatted(.dateTime.day()))
                        .font(.nook(size: w * 0.4, weight: .semibold, design: .serif).monospacedDigit())
                        .foregroundColor(ArtInk.jpSumi)
                        .frame(maxHeight: .infinity)
                }
                .frame(width: w * 0.84)
                .background(ArtInk.jpWashi)
                Capsule().fill(ArtInk.jpSumi).frame(width: w * 0.96, height: rod)
            }
            .frame(width: w, height: h)
        }
    }
}

/// A brushed ring: the time left in a thick stroke, a vermilion seal at its start, on a
/// lacquer disc.
struct BrushRing<Inner: View>: View {
    let value: Double
    let color: Color
    @ViewBuilder var inner: Inner

    var body: some View {
        GeometryReader { g in
            let w = min(g.size.width, g.size.height)
            ZStack {
                Circle().fill(ArtInk.jpSumi)
                Circle().strokeBorder(ArtInk.jpShu.opacity(0.8), lineWidth: max(1, w * 0.03))
                Circle().stroke(ArtInk.jpWashi.opacity(0.1), lineWidth: w * 0.12).padding(w * 0.14)
                Circle().trim(from: 0, to: max(0.02, min(1, value)))
                    .stroke(color, style: StrokeStyle(lineWidth: w * 0.12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .padding(w * 0.14)
                Rectangle().fill(ArtInk.jpShu)
                    .frame(width: w * 0.1, height: w * 0.1)
                    .offset(y: -w * 0.43)
                inner
            }
            .padding(w * 0.03)
            .frame(width: g.size.width, height: g.size.height)
        }
    }
}

/// A bamboo battery: a stalk in five sections that turn green as it charges.
struct BambooBattery: View {
    let percent: Int
    let charging: Bool
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let sections = 5
            let lit = Double(min(max(percent, 0), 100)) / 100 * Double(sections)
            ZStack {
                HStack(spacing: max(1.5, h * 0.06)) {
                    ForEach(0..<sections, id: \.self) { i in
                        let share = max(0, min(1, lit - Double(i)))
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: h * 0.12).fill(ArtInk.jpSumi)
                            RoundedRectangle(cornerRadius: h * 0.12)
                                .fill(LinearGradient(colors: [color.opacity(0.95), color.opacity(0.6)],
                                                     startPoint: .top, endPoint: .bottom))
                                .frame(width: (w / CGFloat(sections) - h * 0.06) * CGFloat(share))
                        }
                        .overlay(RoundedRectangle(cornerRadius: h * 0.12).stroke(ArtInk.jpWashi.opacity(0.18), lineWidth: 0.75))
                    }
                }
                .padding(.vertical, h * 0.12)
                HStack(spacing: h * 0.06) {
                    if charging {
                        Image(systemName: "bolt.fill").font(.nook(size: h * 0.36, weight: .bold))
                    }
                    Text("\(percent)%").font(.nook(size: h * 0.42, weight: .semibold, design: .serif).monospacedDigit())
                }
                .foregroundColor(ArtInk.jpWashi)
                // A sumi tag under the number, so it reads over the segments.
                .padding(.horizontal, h * 0.2)
                .background(RoundedRectangle(cornerRadius: 2).fill(ArtInk.jpSumi.opacity(0.85)))
            }
            .frame(width: w, height: h)
        }
    }
}

/// A lacquer tile: the app's color under black lacquer with a vermilion inner rim; a seal
/// for the badge.
struct LacquerTile: View {
    let icon: String
    let tint: Color
    var badge: String?

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            let shape = RoundedRectangle(cornerRadius: w * 0.16, style: .continuous)
            ZStack(alignment: .topTrailing) {
                shape.fill(LinearGradient(colors: [tint.opacity(0.6), ArtInk.jpSumi], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .background(shape.fill(ArtInk.jpSumi))
                    .overlay(shape.inset(by: w * 0.07).stroke(ArtInk.jpShu.opacity(0.85), lineWidth: 1))
                    .overlay(shape.strokeBorder(ArtInk.jpWashi.opacity(0.15), lineWidth: 0.75))
                    .overlay(Image(systemName: icon)
                        .font(.nook(size: w * 0.42, weight: .semibold))
                        .foregroundColor(ArtInk.jpWashi))
                if let badge, !badge.isEmpty {
                    Text(badge)
                        .font(.nook(size: w * 0.24, weight: .bold, design: .serif).monospacedDigit())
                        .foregroundColor(ArtInk.jpWashi)
                        .padding(.horizontal, w * 0.06)
                        .frame(minWidth: w * 0.38, minHeight: w * 0.38)
                        .background(RoundedRectangle(cornerRadius: 2).fill(ArtInk.jpShu))
                        .offset(x: w * 0.12, y: -w * 0.12)
                }
            }
        }
    }
}

/// Focus rounds as small banners (nobori), each topped with a black crossbar.
struct BannerBars: View {
    let minutes: [Int]
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            let shown = Array(minutes.suffix(5))
            let top = max(shown.max() ?? 1, 25)
            let shape = RoundedRectangle(cornerRadius: w * 0.14, style: .continuous)
            HStack(alignment: .bottom, spacing: w * 0.08) {
                if shown.isEmpty {
                    ForEach(0..<4, id: \.self) { _ in
                        Rectangle().fill(ArtInk.jpWashi.opacity(0.18)).frame(height: h * 0.1)
                    }
                } else {
                    ForEach(Array(shown.enumerated()), id: \.offset) { _, m in
                        VStack(spacing: 0) {
                            Rectangle().fill(ArtInk.jpSumi).frame(height: max(1.5, h * 0.05))
                                .padding(.horizontal, -w * 0.02)
                            Rectangle().fill(LinearGradient(colors: [color, color.opacity(0.6)], startPoint: .top, endPoint: .bottom))
                        }
                        .frame(height: max(h * 0.12, h * 0.58 * CGFloat(m) / CGFloat(top)))
                    }
                }
            }
            .padding(w * 0.17)
            .frame(width: w, height: h, alignment: .bottom)
            .background(shape.fill(ArtInk.jpIndigo))
            .overlay(shape.strokeBorder(ArtInk.jpShu.opacity(0.75), lineWidth: 1.25))
        }
    }
}

/// The note on washi paper with a red seal in the corner.
struct WashiNote: View {
    var body: some View {
        GeometryReader { g in
            let h = g.size.height
            let shape = RoundedRectangle(cornerRadius: 2, style: .continuous)
            ZStack(alignment: .bottomTrailing) {
                shape.fill(LinearGradient(colors: [ArtInk.jpWashi, Color(red: 0.9, green: 0.86, blue: 0.79)],
                                          startPoint: .top, endPoint: .bottom))
                shape.stroke(ArtInk.jpShu.opacity(0.4), lineWidth: 0.75)
                RoundedRectangle(cornerRadius: 1.5).fill(ArtInk.jpShu.opacity(0.85))
                    .frame(width: h * 0.18, height: h * 0.18)
                    .padding(h * 0.1)
            }
        }
    }
}
