import SwiftUI

/// The panel fill a theme draws behind the open notch, the dock and a dock widget's popup,
/// in place of black or glass. Drawn once and never animated, so a theme costs nothing at rest.
struct ThemeFill: View {
    let theme: NookTheme

    var body: some View {
        switch theme {
        case .standard:
            Color.black
        case .pixel:
            PixelBands()
        case .fantasy:
            ZStack {
                // An eased gradient: the color changes slowly at the ends and faster in the middle.
                LinearGradient(stops: [
                    .init(color: Color(red: 0.07, green: 0.07, blue: 0.18), location: 0),
                    .init(color: Color(red: 0.08, green: 0.075, blue: 0.195), location: 0.25),
                    .init(color: Color(red: 0.105, green: 0.085, blue: 0.225), location: 0.6),
                    .init(color: Color(red: 0.13, green: 0.095, blue: 0.25), location: 0.85),
                    .init(color: Color(red: 0.14, green: 0.1, blue: 0.26), location: 1),
                ], startPoint: .top, endPoint: .bottom)
                // Moonlight from the top right, as in the wallpaper.
                RadialGradient(colors: [Color(red: 0.75, green: 0.78, blue: 1).opacity(0.09), .clear],
                               center: .topTrailing, startRadius: 0, endRadius: 420)
            }
        case .cyberpunk:
            CyberPanel()
        case .scriptorium:
            ScriptoriumPanel()
        case .christmas:
            ChristmasPanel()
        case .japan:
            JapanPanel()
        }
    }
}

/// The pixel panel: a dusk gradient in a few flat bands, with a checker dither where two
/// bands meet, the way pixel art blends colors.
private struct PixelBands: View {
    static let bands: [Color] = [
        Color(red: 0.1, green: 0.075, blue: 0.2),
        Color(red: 0.12, green: 0.085, blue: 0.23),
        Color(red: 0.145, green: 0.1, blue: 0.26),
        Color(red: 0.17, green: 0.11, blue: 0.29),
    ]

    var body: some View {
        Canvas(rendersAsynchronously: false) { ctx, size in
            let n = Self.bands.count
            let h = size.height / CGFloat(n)
            let px: CGFloat = 2
            for (i, c) in Self.bands.enumerated() {
                ctx.fill(Path(CGRect(x: 0, y: CGFloat(i) * h, width: size.width, height: h + 1)), with: .color(c))
            }
            // Two dithered rows at the top of each band, in the band above's color.
            for i in 1..<n {
                let y0 = CGFloat(i) * h
                var p = Path()
                for row in 0..<2 {
                    let y = (y0 + CGFloat(row) * px).rounded()
                    var x: CGFloat = CGFloat(row % 2) * px
                    while x < size.width {
                        p.addRect(CGRect(x: x, y: y, width: px, height: px))
                        x += px * 2 * CGFloat(row + 1)
                    }
                }
                ctx.fill(p, with: .color(Self.bands[i - 1]))
            }
        }
    }
}

/// A theme's edge for any shape: drawn inside the shape, so nothing spills past it.
struct ThemeEdge<S: Shape>: View {
    let theme: NookTheme
    let shape: S

    var body: some View {
        switch theme {
        case .standard:
            EmptyView()
        case .pixel:
            ZStack {
                // A 2-point lavender line with a dark line just inside it: a pixel bevel.
                shape.stroke(Color(red: 0.05, green: 0.03, blue: 0.12).opacity(0.6), lineWidth: 8)
                shape.stroke(Color(red: 0.44, green: 0.33, blue: 0.7), lineWidth: 4)
            }
            .clipShape(shape)
        case .fantasy:
            shape.stroke(Self.gold.opacity(0.7), lineWidth: 3).clipShape(shape)
        case .cyberpunk:
            // A neon tube: a soft glow under a thin bright line.
            ZStack {
                shape.stroke(ArtInk.cpCyan.opacity(0.35), lineWidth: 8).blur(radius: 3)
                shape.stroke(ArtInk.cpCyan.opacity(0.9), lineWidth: 2.5)
            }
            .clipShape(shape)
        case .scriptorium:
            ZStack {
                shape.stroke(ArtInk.scGold.opacity(0.7), lineWidth: 3)
                shape.stroke(ArtInk.scWalnutDeep, lineWidth: 1)
            }
            .clipShape(shape)
        case .christmas:
            // A candy cane: red with white stripes.
            ZStack {
                shape.stroke(ArtInk.xmRed, lineWidth: 4)
                shape.stroke(Color.white.opacity(0.92), style: StrokeStyle(lineWidth: 4, dash: [5, 7]))
            }
            .clipShape(shape)
        case .japan:
            shape.stroke(ArtInk.jpShu.opacity(0.85), lineWidth: 3).clipShape(shape)
        }
    }

    static var gold: Color { Color(red: 0.86, green: 0.7, blue: 0.4) }
}

/// The fantasy theme's second, thinner gold line, set in from the edge: the trim on a
/// storybook page.
struct FantasyTrim<S: Shape>: View {
    let inner: S

    var body: some View {
        inner.stroke(ThemeEdge<S>.gold.opacity(0.32), lineWidth: 1)
    }
}

/// A theme's second line, set in from the edge. Pixel art and Cyberpunk have none.
struct ThemeTrim<S: Shape>: View {
    let theme: NookTheme
    let inner: S

    var body: some View {
        switch theme {
        case .fantasy: FantasyTrim(inner: inner)
        case .scriptorium: inner.stroke(ArtInk.scRubric.opacity(0.5), lineWidth: 0.75)
        case .christmas: inner.stroke(ArtInk.xmGold.opacity(0.5), style: StrokeStyle(lineWidth: 1, dash: [1.5, 4]))
        case .japan: inner.stroke(ArtInk.jpSakura.opacity(0.3), lineWidth: 0.75)
        case .standard, .pixel, .cyberpunk: EmptyView()
        }
    }
}

/// A small mark set on the middle of a panel's edge: a gold diamond in Fantasy, a neon bar in
/// Cyberpunk, a red and gold fleuron in Scriptorium, a star at Christmas, a blossom in Japan.
struct ThemeCrest: View {
    let theme: NookTheme

    var body: some View {
        switch theme {
        case .fantasy:
            GoldDiamond()
        case .cyberpunk:
            Capsule().fill(ArtInk.cpMagenta)
                .frame(width: 26, height: 3)
                .shadow(color: ArtInk.cpMagenta.opacity(0.9), radius: 4)
        case .scriptorium:
            HStack(spacing: 3) {
                Circle().fill(ArtInk.scGold).frame(width: 3, height: 3)
                Rectangle().fill(ArtInk.scRubric).frame(width: 6, height: 6).rotationEffect(.degrees(45))
                Circle().fill(ArtInk.scGold).frame(width: 3, height: 3)
            }
        case .christmas:
            StarShape().fill(ArtInk.xmGold).frame(width: 11, height: 11)
                .shadow(color: ArtInk.xmGold.opacity(0.7), radius: 3)
        case .japan:
            Blossom().fill(ArtInk.jpSakura).frame(width: 10, height: 10)
        case .standard, .pixel:
            EmptyView()
        }
    }
}

/// A small gold diamond, set on the middle of a panel's edge.
struct GoldDiamond: View {
    var body: some View {
        Rectangle()
            .fill(ThemeEdge<Rectangle>.gold)
            .frame(width: 7, height: 7)
            .rotationEffect(.degrees(45))
    }
}

/// The fill behind a card on Home and in the tabs: a little lighter than the panel,
/// with the theme's soft edge when it has one.
struct CardFill: View {
    var body: some View {
        let look = ThemeStore.look
        let shape = RoundedRectangle(cornerRadius: look.cardRadius, style: .continuous)
        shape.fill(look.card)
            .overlay {
                if let e = look.cardEdge { shape.strokeBorder(e, lineWidth: look.theme == .pixel || look.theme == .christmas ? 2 : 1) }
            }
    }
}
