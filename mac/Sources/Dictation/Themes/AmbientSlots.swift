import AppKit

/// Where each theme moves, when it's alive. Areas are fractions of the widget or picture,
/// measured from the top left.
enum AmbientSlot: Equatable {
    /// Over the clock's cup (the whole tile).
    case cup
    /// Over the drawn steam above a cup.
    case steam(NSColor)
    case battery
    /// A ring gauge's tile.
    case ring
    case note
    /// The dock's or the open notch's own panel.
    case panel
    /// The weather symbol, from its WMO code.
    case weather(Int)

    /// The size the wallpapers are drawn at.
    static let pictureSize = CGSize(width: 2880, height: 1800)

    private static func rect(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGRect {
        CGRect(x: x, y: y, width: w, height: h)
    }

    private static let white = NSColor.white
    private static let gold = NSColor(red: 1, green: 0.84, blue: 0.45, alpha: 1)
    private static let flame = NSColor(red: 1, green: 0.72, blue: 0.32, alpha: 1)
    private static let ember = NSColor(red: 1, green: 0.55, blue: 0.2, alpha: 1)
    private static let cyan = NSColor(red: 0.2, green: 0.95, blue: 1, alpha: 1)
    private static let magenta = NSColor(red: 1, green: 0.25, blue: 0.75, alpha: 1)
    private static let pixelCream = NSColor(red: 1, green: 0.93, blue: 0.7, alpha: 1)

    static func spots(_ slot: AmbientSlot, _ theme: NookTheme) -> [AmbientSpot] {
        switch slot {
        // The moving wisps rise a little higher than the drawn ones.
        case .steam(let c): return [AmbientSpot(.steam(c), rect(0, -0.4, 1, 1.4))]
        case .cup: return cup(theme)
        case .battery: return battery(theme)
        case .ring: return ring(theme)
        case .note: return note(theme)
        case .panel: return panel(theme)
        case .weather(let code): return weather(code)
        }
    }

    /// The cups whose steam isn't drawn with `Steam` get theirs here.
    private static func cup(_ theme: NookTheme) -> [AmbientSpot] {
        switch theme {
        case .pixel: return [AmbientSpot(.pixelSteam(white.withAlphaComponent(0.8)), rect(0.3, -0.05, 0.3, 0.3))]
        case .fantasy: return [AmbientSpot(.steam(white.withAlphaComponent(0.4)), rect(0.25, -0.3, 0.4, 0.45)),
                               AmbientSpot(.glint(gold), rect(0.18, 0.3, 0.55, 0.6), clips: true)]
        case .cyberpunk: return [AmbientSpot(.scan(cyan), rect(0.15, 0.25, 0.6, 0.65), clips: true)]
        case .scriptorium: return [AmbientSpot(.glint(gold), rect(0, 0.1, 0.4, 0.8), clips: true)]
        case .christmas: return [AmbientSpot(.twinkle(gold, count: 4, pixel: false), rect(0, 0.55, 0.45, 0.45))]
        case .japan, .standard: return []
        }
    }

    private static func battery(_ theme: NookTheme) -> [AmbientSpot] {
        switch theme {
        case .standard: return [AmbientSpot(.glint(white), corner: 6)]
        case .pixel: return [AmbientSpot(.twinkle(pixelCream, count: 3, pixel: true), rect(0, -0.3, 1, 1.6))]
        case .fantasy: return [AmbientSpot(.glint(gold), corner: 4)]
        case .cyberpunk: return [AmbientSpot(.scan(cyan), clips: true)]
        // The candle's flame sits low on the left; its height moves with the charge, so the glow is tall.
        case .scriptorium: return [AmbientSpot(.flicker(flame), rect(-0.1, -0.35, 0.4, 1.4))]
        case .christmas: return [AmbientSpot(.twinkle(gold, count: 4, pixel: false), rect(-0.05, -0.3, 1.1, 1.6))]
        case .japan: return [AmbientSpot(.petals, rect(-0.1, -0.6, 1.2, 2.2))]
        }
    }

    private static func ring(_ theme: NookTheme) -> [AmbientSpot] {
        switch theme {
        case .standard: return [AmbientSpot(.glint(white), corner: .infinity)]
        case .pixel: return [AmbientSpot(.twinkle(pixelCream, count: 3, pixel: true))]
        case .fantasy: return [AmbientSpot(.glint(gold), corner: .infinity)]
        case .cyberpunk: return [AmbientSpot(.scan(cyan), corner: .infinity)]
        case .scriptorium: return [AmbientSpot(.glint(gold), corner: .infinity)]
        case .christmas: return [AmbientSpot(.twinkle(gold, count: 5, pixel: false))]
        case .japan: return [AmbientSpot(.petals, rect(-0.2, -0.4, 1.4, 1.6))]
        }
    }

    private static func note(_ theme: NookTheme) -> [AmbientSpot] {
        switch theme {
        case .standard: return []
        case .pixel: return [AmbientSpot(.twinkle(pixelCream, count: 3, pixel: true))]
        case .fantasy: return [AmbientSpot(.glint(gold), clips: true)]
        case .cyberpunk: return [AmbientSpot(.scan(cyan), clips: true)]
        case .scriptorium: return [AmbientSpot(.dust(gold))]
        case .christmas: return [AmbientSpot(.snow, clips: true)]
        case .japan: return [AmbientSpot(.petals, clips: true)]
        }
    }

    private static func panel(_ theme: NookTheme) -> [AmbientSpot] {
        switch theme {
        case .standard: return []
        case .pixel: return [AmbientSpot(.twinkle(white, count: 10, pixel: true))]
        case .fantasy: return [AmbientSpot(.embers(ember)), AmbientSpot(.twinkle(gold, count: 6, pixel: false))]
        case .cyberpunk: return [AmbientSpot(.rain(cyan.withAlphaComponent(0.6)), clips: true),
                                 AmbientSpot(.scan(magenta), clips: true)]
        case .scriptorium: return [AmbientSpot(.dust(gold))]
        case .christmas: return [AmbientSpot(.snow, clips: true)]
        case .japan: return [AmbientSpot(.petals, clips: true)]
        }
    }

    /// The sky's own motion over its symbol, in any theme.
    private static func weather(_ code: Int) -> [AmbientSpot] {
        let wide = rect(-0.15, -0.1, 1.3, 1.3)
        switch code {
        case 0: return [AmbientSpot(.glow(gold), rect(-0.3, -0.3, 1.6, 1.6))]
        case 1, 2: return [AmbientSpot(.glow(gold), rect(-0.2, -0.35, 1.1, 1.1)),
                           AmbientSpot(.cloud(white.withAlphaComponent(0.35)), rect(0, 0.2, 1, 0.8))]
        case 3, 45, 48: return [AmbientSpot(.cloud(white.withAlphaComponent(0.4)), rect(-0.2, 0, 1.4, 1))]
        case 51...57: return [AmbientSpot(.rain(white), rect(0.1, 0.45, 0.8, 0.7))]
        case 61...67, 80...82: return [AmbientSpot(.rain(white), rect(0, 0.45, 1, 0.75))]
        case 71...77, 85, 86: return [AmbientSpot(.snow, rect(0, 0.4, 1, 0.8))]
        case 95...99: return [AmbientSpot(.rain(white), rect(0, 0.45, 1, 0.75)), AmbientSpot(.lightning, wide, corner: 8)]
        default: return []
        }
    }

    /// The wallpaper's touches, placed on the picture as each script draws it (tools/themes).
    static func wallpaper(_ theme: NookTheme) -> [AmbientSpot] {
        switch theme {
        case .standard: return []
        case .pixel: return [
            AmbientSpot(.twinkle(white, count: 16, pixel: true), rect(0, 0, 1, 0.34)),
            AmbientSpot(.shootingStar, rect(0.1, 0.02, 0.6, 0.25)),
            AmbientSpot(.twinkle(pixelCream, count: 10, pixel: true), rect(0.64, 0.66, 0.16, 0.2)),
        ]
        case .fantasy: return [
            AmbientSpot(.twinkle(white, count: 14, pixel: false), rect(0, 0, 1, 0.28)),
            AmbientSpot(.bats, rect(0.4, 0.06, 0.6, 0.36)),
            AmbientSpot(.twinkle(flame, count: 6, pixel: false), rect(0.52, 0.38, 0.2, 0.18)),
            AmbientSpot(.flicker(flame), rect(0.49, 0.6, 0.06, 0.08)),
        ]
        case .cyberpunk: return [
            AmbientSpot(.rain(NSColor(red: 0.85, green: 0.75, blue: 1, alpha: 1))),
            AmbientSpot(.flyingLights(cyan, seconds: 9), rect(0, 0.14, 1, 0.1)),
            AmbientSpot(.flyingLights(magenta, seconds: 13), rect(0, 0.27, 1, 0.08)),
        ]
        case .scriptorium: return [
            AmbientSpot(.flicker(flame), rect(0.6, 0.34, 0.2, 0.28)),
            AmbientSpot(.dust(gold), rect(0.5, 0.18, 0.4, 0.5)),
            AmbientSpot(.twinkle(white, count: 8, pixel: false), rect(0.1, 0.08, 0.22, 0.42)),
        ]
        case .christmas: return [
            AmbientSpot(.snow),
            AmbientSpot(.smoke(NSColor(white: 0.85, alpha: 1)), rect(0.18, 0.54, 0.03, 0.1)),
            AmbientSpot(.smoke(NSColor(white: 0.85, alpha: 1)), rect(0.295, 0.6, 0.025, 0.08)),
            AmbientSpot(.twinkle(gold, count: 12, pixel: false), rect(0.73, 0.45, 0.12, 0.32)),
            AmbientSpot(.flicker(gold), rect(0.765, 0.355, 0.065, 0.09)),
        ]
        case .japan: return [
            AmbientSpot(.petals),
            AmbientSpot(.glow(NSColor(red: 1, green: 0.86, blue: 0.62, alpha: 1)), rect(0.33, 0.38, 0.13, 0.22)),
            AmbientSpot(.twinkle(NSColor(red: 1, green: 0.9, blue: 0.8, alpha: 1), count: 12, pixel: false),
                        rect(0.3, 0.8, 0.5, 0.15)),
        ]
        }
    }
}
