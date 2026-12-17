import AppKit
import CoreText
import SwiftUI

/// A theme restyles the open notch, the dock, the widgets and the wallpaper together.
///
/// Nook's own look is `.standard`, and every value below matches what it was before themes,
/// so nothing changes until a theme is picked. The closed notch stays black in every theme:
/// it has to melt into the camera housing.
///
/// Colors and shapes live here and nowhere else. `NotchStyle` (the notch and its widgets)
/// and `DockLook` (the dock's previews) read from the current theme, so their call sites
/// stay as they were.
enum NookTheme: String, CaseIterable, Identifiable {
    case standard, pixel, fantasy, cyberpunk, scriptorium, christmas, japan
    var id: String { rawValue }

    var title: String {
        switch self {
        case .standard: return "Mac"
        case .pixel: return "Pixel art"
        case .fantasy: return "Fantasy"
        case .cyberpunk: return "Cyberpunk"
        case .scriptorium: return "Scriptorium"
        case .christmas: return "Christmas"
        case .japan: return "Feudal Japan"
        }
    }

    var detail: String {
        switch self {
        case .standard: return "Nook's own look, black or Liquid Glass as picked below. Your wallpaper stays yours."
        case .pixel: return "A pixel-art dusk: a lake, mountains and a cabin, with a pixel font to match."
        case .fantasy: return "A moonlit castle, with deep blue panels trimmed in gold."
        case .cyberpunk: return "A neon city in the rain, with glowing cyan and magenta on near-black glass."
        case .scriptorium: return "A candlelit monk's desk: walnut panels, parchment, red ink and an illuminated clock."
        case .christmas: return "A snowy village on Christmas Eve, with pine green panels, candy canes and gifts."
        case .japan: return "A castle and a torii on a lake at dusk, with ink, vermilion and cherry blossoms."
        }
    }

    /// The wallpaper that comes with the theme, in Nook's Resources/Themes.
    var wallpaper: String? {
        switch self {
        case .standard: return nil
        case .pixel: return "pixel.png"
        case .fantasy: return "fantasy.jpg"
        case .cyberpunk: return "cyberpunk.jpg"
        case .scriptorium: return "scriptorium.jpg"
        case .christmas: return "christmas.jpg"
        case .japan: return "japan.jpg"
        }
    }
}

/// Everything a theme decides, as plain values.
struct ThemeLook {
    let theme: NookTheme
    /// Main text, and text that's quieter but still easy to read.
    var text: Color = .white
    var secondary = Color.white.opacity(0.62)
    var row = Color.white.opacity(0.06)
    var rowHover = Color.white.opacity(0.1)
    /// Cards sit a little lighter than the panel, so depth comes from light, not borders.
    var card = Color.white.opacity(0.07)
    var cardRadius: CGFloat = 16
    /// A soft edge on cards; none in Nook's own look.
    var cardEdge: Color? = nil
    /// The edge on dock tiles and buttons.
    var tileEdge = Color.white.opacity(0.1)
    /// Corners as a share of a dock tile's or a dock block's size.
    var tileCorner: CGFloat = 0.26
    var blockCorner: CGFloat = 0.24
    /// The fill behind a date, a gauge or the focus bars in the dock.
    var block = Color.white.opacity(0.09)
    /// Overrides the accent picked in Settings, so the glow and highlights fit the wallpaper.
    var accent: Color? = nil
    var green = Color(red: 0.45, green: 0.85, blue: 0.6)
    var amber = Color(red: 1, green: 0.78, blue: 0.35)
    /// Shadows take the panel's own tint, so they never read as a grey smudge.
    var shadow: Color = .black
    /// A font drawn for the theme, used in place of the system font everywhere in Nook's panels.
    var fontName: String? = nil
    /// Or a design of the system font: monospaced for Cyberpunk, serif for Scriptorium.
    var fontDesign: Font.Design? = nil
    /// Ink for text written on a light page, like Scriptorium's parchment note.
    var paperInk: Color? = nil

    static let standard = ThemeLook(theme: .standard)

    /// Colors taken from the pixel wallpaper's dusk: deep violet sky, lavender hills, the
    /// peach sun. Edges are soft-contrast pixel lines, never bright outlines.
    static let pixel = ThemeLook(
        theme: .pixel,
        text: Color(red: 0.96, green: 0.93, blue: 1.0),
        secondary: Color(red: 0.74, green: 0.68, blue: 0.9),
        row: Color(red: 0.6, green: 0.5, blue: 1).opacity(0.1),
        rowHover: Color(red: 0.6, green: 0.5, blue: 1).opacity(0.18),
        card: Color(red: 0.2, green: 0.15, blue: 0.36),
        cardRadius: 4,
        cardEdge: Color(red: 0.36, green: 0.27, blue: 0.56),
        tileEdge: Color(red: 0.4, green: 0.3, blue: 0.62),
        tileCorner: 0.1,
        blockCorner: 0.1,
        block: Color(red: 0.27, green: 0.2, blue: 0.46),
        accent: Color(red: 1.0, green: 0.7, blue: 0.47),
        green: Color(red: 0.5, green: 0.9, blue: 0.62),
        amber: Color(red: 1.0, green: 0.8, blue: 0.4),
        shadow: Color(red: 0.07, green: 0.02, blue: 0.18),
        fontName: PixelFont.name)

    /// Night blue with gold trim, from the castle wallpaper's sky and lit windows.
    static let fantasy = ThemeLook(
        theme: .fantasy,
        text: Color(red: 0.97, green: 0.93, blue: 0.84),
        secondary: Color(red: 0.8, green: 0.73, blue: 0.6),
        row: Color(red: 0.95, green: 0.82, blue: 0.55).opacity(0.07),
        rowHover: Color(red: 0.95, green: 0.82, blue: 0.55).opacity(0.13),
        card: Color(red: 0.62, green: 0.58, blue: 0.95).opacity(0.1),
        cardRadius: 12,
        cardEdge: Color(red: 0.86, green: 0.7, blue: 0.4).opacity(0.28),
        tileEdge: Color(red: 0.86, green: 0.7, blue: 0.4).opacity(0.4),
        tileCorner: 0.22,
        blockCorner: 0.2,
        block: Color(red: 0.62, green: 0.58, blue: 0.95).opacity(0.14),
        accent: Color(red: 0.95, green: 0.76, blue: 0.4),
        green: Color(red: 0.55, green: 0.86, blue: 0.62),
        amber: Color(red: 1.0, green: 0.8, blue: 0.45),
        shadow: Color(red: 0.03, green: 0.03, blue: 0.14))

    /// Near-black violet glass lit by cyan and magenta neon, from the rainy city wallpaper.
    static let cyberpunk = ThemeLook(
        theme: .cyberpunk,
        text: Color(red: 0.88, green: 0.98, blue: 1.0),
        secondary: Color(red: 0.55, green: 0.7, blue: 0.86),
        row: Color(red: 0.16, green: 0.92, blue: 1).opacity(0.06),
        rowHover: Color(red: 0.16, green: 0.92, blue: 1).opacity(0.12),
        card: Color(red: 0.55, green: 0.3, blue: 1).opacity(0.1),
        cardRadius: 6,
        cardEdge: Color(red: 0.16, green: 0.92, blue: 1).opacity(0.3),
        tileEdge: Color(red: 0.16, green: 0.92, blue: 1).opacity(0.45),
        tileCorner: 0.12,
        blockCorner: 0.12,
        block: Color(red: 0.3, green: 0.15, blue: 0.55).opacity(0.3),
        accent: Color(red: 0.16, green: 0.92, blue: 1.0),
        green: Color(red: 0.4, green: 1.0, blue: 0.62),
        amber: Color(red: 1.0, green: 0.72, blue: 0.25),
        shadow: Color(red: 0.05, green: 0.0, blue: 0.12),
        fontDesign: .monospaced)

    /// Walnut and candlelight, with cream text, red rubric and gold leaf.
    static let scriptorium = ThemeLook(
        theme: .scriptorium,
        text: Color(red: 0.96, green: 0.9, blue: 0.77),
        secondary: Color(red: 0.78, green: 0.68, blue: 0.52),
        row: Color(red: 0.9, green: 0.75, blue: 0.5).opacity(0.07),
        rowHover: Color(red: 0.9, green: 0.75, blue: 0.5).opacity(0.13),
        card: Color(red: 0.95, green: 0.82, blue: 0.6).opacity(0.08),
        cardRadius: 6,
        cardEdge: Color(red: 0.82, green: 0.62, blue: 0.32).opacity(0.3),
        tileEdge: Color(red: 0.82, green: 0.62, blue: 0.32).opacity(0.45),
        tileCorner: 0.12,
        blockCorner: 0.12,
        block: Color(red: 0.95, green: 0.82, blue: 0.6).opacity(0.1),
        accent: Color(red: 0.9, green: 0.38, blue: 0.24),
        green: Color(red: 0.55, green: 0.78, blue: 0.45),
        amber: Color(red: 0.95, green: 0.72, blue: 0.35),
        shadow: Color(red: 0.08, green: 0.04, blue: 0.02),
        fontDesign: .serif,
        paperInk: Color(red: 0.2, green: 0.12, blue: 0.08))

    /// Pine green and snow, with candy-cane red and gold, from the village wallpaper.
    static let christmas = ThemeLook(
        theme: .christmas,
        text: Color(red: 0.98, green: 0.97, blue: 0.95),
        secondary: Color(red: 0.75, green: 0.86, blue: 0.8),
        row: Color.white.opacity(0.06),
        rowHover: Color.white.opacity(0.11),
        card: Color.white.opacity(0.07),
        cardRadius: 14,
        cardEdge: Color(red: 0.98, green: 0.8, blue: 0.42).opacity(0.28),
        tileEdge: Color(red: 0.98, green: 0.8, blue: 0.42).opacity(0.4),
        tileCorner: 0.26,
        blockCorner: 0.22,
        block: Color.white.opacity(0.09),
        accent: Color(red: 0.96, green: 0.32, blue: 0.34),
        green: Color(red: 0.5, green: 0.9, blue: 0.6),
        amber: Color(red: 0.98, green: 0.8, blue: 0.42),
        shadow: Color(red: 0.0, green: 0.06, blue: 0.04),
        fontDesign: .rounded)

    /// Indigo dusk with sumi ink, vermilion lacquer and cherry blossom, from the castle wallpaper.
    static let japan = ThemeLook(
        theme: .japan,
        text: Color(red: 0.97, green: 0.94, blue: 0.91),
        secondary: Color(red: 0.8, green: 0.72, blue: 0.76),
        row: Color(red: 1, green: 0.8, blue: 0.86).opacity(0.06),
        rowHover: Color(red: 1, green: 0.8, blue: 0.86).opacity(0.12),
        card: Color(red: 1, green: 0.8, blue: 0.86).opacity(0.07),
        cardRadius: 8,
        cardEdge: Color(red: 0.84, green: 0.3, blue: 0.22).opacity(0.35),
        tileEdge: Color(red: 0.84, green: 0.3, blue: 0.22).opacity(0.5),
        tileCorner: 0.16,
        blockCorner: 0.14,
        block: Color(red: 1, green: 0.8, blue: 0.86).opacity(0.09),
        accent: Color(red: 1.0, green: 0.62, blue: 0.74),
        green: Color(red: 0.55, green: 0.82, blue: 0.55),
        amber: Color(red: 0.96, green: 0.74, blue: 0.4),
        shadow: Color(red: 0.05, green: 0.03, blue: 0.1),
        fontDesign: .serif,
        paperInk: Color(red: 0.12, green: 0.1, blue: 0.13))

    static func of(_ t: NookTheme) -> ThemeLook {
        switch t {
        case .standard: return .standard
        case .pixel: return .pixel
        case .fantasy: return .fantasy
        case .cyberpunk: return .cyberpunk
        case .scriptorium: return .scriptorium
        case .christmas: return .christmas
        case .japan: return .japan
        }
    }
}

/// The picked theme, kept in UserDefaults. Themes are optional: the Mac theme, Nook's own
/// look, is the default, so nothing changes until you pick another. Picking one can also set
/// the wallpaper; going back to the Mac theme puts your old wallpaper back.
final class ThemeStore: ObservableObject {
    static let shared = ThemeStore()
    /// What views read while they draw.
    static var look: ThemeLook { shared.look }

    @Published private(set) var theme: NookTheme
    /// Off keeps your own wallpaper whatever the theme. Turning it on while a theme is picked
    /// sets that theme's wallpaper; turning it off puts yours back.
    @Published var setsWallpaper: Bool {
        didSet {
            guard setsWallpaper != oldValue else { return }
            d.set(setsWallpaper, forKey: "nook.theme.wallpaper")
            Wallpaper.apply(setsWallpaper ? theme : .standard)
        }
    }
    private(set) var look: ThemeLook
    private let d = UserDefaults.standard

    private init() {
        // `NOOK_THEME=pixel` is for the build machine's measurements; it saves nothing.
        let forced = ProcessInfo.processInfo.environment["NOOK_THEME"].flatMap(NookTheme.init(rawValue:))
        let t = forced ?? NookTheme(rawValue: d.string(forKey: "nook.theme") ?? "") ?? .standard
        theme = t
        look = .of(t)
        setsWallpaper = d.object(forKey: "nook.theme.wallpaper") as? Bool ?? true
        if t == .pixel { PixelFont.register() }
    }

    /// Where the theme files are: inside Nook.app, or `NOOK_THEMES_DIR` for a bare build.
    static var folder: URL? {
        if let p = ProcessInfo.processInfo.environment["NOOK_THEMES_DIR"] { return URL(fileURLWithPath: p) }
        return Bundle.main.resourceURL?.appendingPathComponent("Themes")
    }

    func pick(_ t: NookTheme) {
        guard t != theme else { return }
        if t == .pixel { PixelFont.register() }
        look = .of(t)
        theme = t
        d.set(t.rawValue, forKey: "nook.theme")
        if setsWallpaper { Wallpaper.apply(t) }
    }

    /// For pictures: switches the look without saving anything or touching the wallpaper.
    func preview(_ t: NookTheme) {
        if t == .pixel { PixelFont.register() }
        look = .of(t)
        theme = t
    }
}

/// Sets the theme's wallpaper on every screen, remembering what was there so Nook's own
/// look can put it back. Only runs when you pick a theme.
enum Wallpaper {
    private static let key = "nook.theme.previousWallpapers"

    static func apply(_ t: NookTheme) {
        let ws = NSWorkspace.shared
        let d = UserDefaults.standard
        if let file = t.wallpaper, let url = ThemeStore.folder?.appendingPathComponent(file),
           FileManager.default.fileExists(atPath: url.path) {
            // Remember the wallpaper only when leaving Nook's own look, not when switching themes.
            if d.dictionary(forKey: key) == nil {
                var old: [String: String] = [:]
                for s in NSScreen.screens { if let u = ws.desktopImageURL(for: s) { old[s.localizedName] = u.path } }
                d.set(old, forKey: key)
            }
            // Fill the screen; the pictures are 16:10 like a MacBook's.
            let options: [NSWorkspace.DesktopImageOptionKey: Any] = [
                .imageScaling: NSImageScaling.scaleProportionallyUpOrDown.rawValue, .allowClipping: true,
            ]
            for s in NSScreen.screens { try? ws.setDesktopImageURL(url, for: s, options: options) }
        } else if t == .standard {
            // Back to the Mac look: each screen still showing a Nook picture gets the wallpaper
            // it had before, or the Mac's own default when that one is gone. A wallpaper you
            // picked yourself in the meantime stays.
            let old = d.dictionary(forKey: key) as? [String: String] ?? [:]
            d.removeObject(forKey: key)
            for s in NSScreen.screens {
                guard let now = ws.desktopImageURL(for: s), isNooks(now) else { continue }
                let saved = old[s.localizedName].map { URL(fileURLWithPath: $0) }
                let back = saved.flatMap { FileManager.default.fileExists(atPath: $0.path) && !isNooks($0) ? $0 : nil }
                if let url = back ?? macDefault { try? ws.setDesktopImageURL(url, for: s, options: [:]) }
            }
        }
    }

    /// One of the themes' own pictures, from this copy of Nook or an older one.
    static func isNooks(_ url: URL) -> Bool {
        url.deletingLastPathComponent().lastPathComponent == "Themes"
            && NookTheme.allCases.contains { $0.wallpaper == url.lastPathComponent }
    }

    /// The wallpaper a new Mac starts with.
    static var macDefault: URL? {
        let fm = FileManager.default
        for p in ["/System/Library/CoreServices/DefaultDesktop.heic", "/System/Library/CoreServices/DefaultDesktop.jpg"]
        where fm.fileExists(atPath: p) { return URL(fileURLWithPath: p) }
        let dir = URL(fileURLWithPath: "/System/Library/Desktop Pictures")
        let pictures = (try? fm.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil)) ?? []
        return pictures.filter { ["heic", "jpg", "png"].contains($0.pathExtension.lowercased()) }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }.first
    }
}

/// For the build's checks only: with NOOK_WALLPAPER_TEST set, picks Pixel art and then Mac
/// twice, once with the old wallpaper remembered and once with it gone, printing the
/// wallpaper after each step.
enum WallpaperTest {
    static func startIfAsked() {
        guard ProcessInfo.processInfo.environment["NOOK_WALLPAPER_TEST"] != nil,
              let screen = NSScreen.main else { return }
        setlinebuf(stdout)
        func now() -> String { NSWorkspace.shared.desktopImageURL(for: screen)?.path ?? "none" }
        // macOS takes a moment to switch the picture, and a person switches themes seconds
        // apart, so each step waits 2 s before the next.
        var steps: [() -> Void] = []
        var start = "", themed = ""
        steps.append { start = now(); print("Wallpaper test: at start: \(start)"); Wallpaper.apply(.pixel) }
        steps.append { themed = now(); Wallpaper.apply(.standard) }
        steps.append {
            let back = now()
            print("Wallpaper check: Pixel art set it: \(Wallpaper.isNooks(URL(fileURLWithPath: themed)) ? "yes" : "no"); "
                + "Mac put the old one back: \(back == start ? "yes" : "no") (\(back))")
            Wallpaper.apply(.pixel)
        }
        steps.append {
            UserDefaults.standard.set([screen.localizedName: "/nowhere/gone.heic"], forKey: "nook.theme.previousWallpapers")
            Wallpaper.apply(.standard)
        }
        steps.append {
            let fallback = now()
            print("Wallpaper check: with the old one gone, Mac set the default: "
                + "\(fallback == Wallpaper.macDefault?.path ? "yes" : "no") (\(fallback))")
            if start != "none" { try? NSWorkspace.shared.setDesktopImageURL(URL(fileURLWithPath: start), for: screen, options: [:]) }
        }
        for (i, step) in steps.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2 * Double(i), execute: step)
        }
    }
}

/// Nook Pixel, a 5 by 7 pixel font drawn for the pixel theme (tools/themes/pixel_font.py).
enum PixelFont {
    static let name = "NookPixel-Regular"
    private static var registered = false

    static func register() {
        guard !registered, let url = ThemeStore.folder?.appendingPathComponent("NookPixel.ttf") else { return }
        registered = true
        CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
    }

    /// Every pixel lands on whole screen pixels when the size is a multiple of 5 (100 font
    /// units a pixel, 1000 an em), so sizes snap to 10, 15, 20 and so on. Small text rounds
    /// down so it still fits where the system font did.
    static func size(_ s: CGFloat) -> CGFloat {
        max(10, ((s - 1) / 5).rounded() * 5)
    }
}

extension Font {
    /// Nook's panel font: the system font, or the theme's own when it has one.
    static func nook(size: CGFloat, weight: Font.Weight? = nil, design: Font.Design? = nil) -> Font {
        if let name = ThemeStore.look.fontName {
            return .custom(name, fixedSize: PixelFont.size(size))
        }
        return .system(size: size, weight: weight, design: design ?? ThemeStore.look.fontDesign)
    }
}

extension NotchSettings {
    /// The accent picked in Settings, unless the theme brings its own.
    var accentColor: Color { ThemeStore.look.accent ?? accent.color }
}
