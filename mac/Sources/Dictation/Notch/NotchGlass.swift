import AppKit
import SwiftUI

/// What the notch is drawn with. Closed, it's always black so it melts into the
/// camera housing; open, it's black or glass, as picked in Settings.
///
/// It covers the whole window and the notch's own outline clips it, so nothing here
/// changes size while the notch springs open: only the outline moves, and its top
/// never leaves the screen's edge (build 72 still let the fill drop a few points).
struct NotchFill: View {
    let glass: Bool
    /// How solid the glass looks, 0 to 1 (Settings > Look > Glass). 1 is build 67's glass.
    var opacity: Double = 1
    /// The camera's height: the top of the glass stays black there so the notch still hides it.
    let cameraHeight: CGFloat
    /// The notch's outline, for the glass's own edge.
    var outline: NotchMask

    /// The theme's panel, for the open notch; Nook's own look leaves black or glass.
    var theme: NookTheme = .standard

    var body: some View {
        ZStack(alignment: .top) {
            if theme != .standard {
                ThemeFill(theme: theme)
                ThemeEdge(theme: theme, shape: NotchMask(width: outline.width, height: outline.height,
                                                          top: outline.top, bottom: outline.bottom, edgeOnly: true))
                let inset: CGFloat = 6
                ThemeTrim(theme: theme, inner: NotchMask(width: outline.width - 2 * inset, height: outline.height - inset,
                                                         top: outline.top, bottom: max(outline.bottom - inset, 0), edgeOnly: true))
                ThemeCrest(theme: theme).offset(y: outline.height - 5)
                // The theme's moving touches, below the camera's strip and inside the outline.
                GeometryReader { g in
                    let b = outline.body(in: CGRect(origin: .zero, size: g.size))
                    let top = cameraHeight + 4
                    AmbientOverlay(spots: AmbientSlot.spots(.panel, theme).map { spot in
                        var s = spot
                        s.corner = outline.bottom
                        s.clips = true
                        return s
                    })
                    .frame(width: b.width, height: max(b.height - top, 0))
                    .offset(x: b.minX, y: top)
                }
                // The camera's strip stays black, so the open notch still hides it.
                LinearGradient(colors: [.black, .black, .black.opacity(0)], startPoint: .top, endPoint: .bottom)
                    .frame(height: cameraHeight + 14)
            } else {
                Color.black.opacity(glass ? 0 : 1)
                if glass {
                    GlassFill(opacity: opacity, outline: outline)
                    LinearGradient(colors: [.black, .black, .black.opacity(0)], startPoint: .top, endPoint: .bottom)
                        .frame(height: cameraHeight + 14)
                }
            }
        }
        .animation(.easeOut(duration: 0.2), value: glass)
        .animation(.easeOut(duration: 0.2), value: theme)
    }
}

/// The notch's outline, sized and centred at the top of whatever it's drawn in. Every
/// measure animates as the outline itself, so growing and settling move only the bottom
/// and sides; the top stays on the screen's edge at every frame.
struct NotchMask: Shape {
    var width: CGFloat
    var height: CGFloat
    /// The flare where the top corners curve into the screen's edge.
    var top: CGFloat
    /// The bottom corners' radius.
    var bottom: CGFloat
    /// Just the sides and bottom, for an edge light.
    var edgeOnly = false

    var animatableData: AnimatablePair<AnimatablePair<CGFloat, CGFloat>, AnimatablePair<CGFloat, CGFloat>> {
        get { AnimatablePair(AnimatablePair(width, height), AnimatablePair(top, bottom)) }
        set {
            width = newValue.first.first; height = newValue.first.second
            top = newValue.second.first; bottom = newValue.second.second
        }
    }

    /// The body's rectangle inside `r`, without the flare.
    func body(in r: CGRect) -> CGRect {
        let t = min(top, max(width, 0) / 4)
        return CGRect(x: r.midX - max(width, 0) / 2 + t, y: r.minY,
                      width: max(width - 2 * t, 0), height: max(height, 0))
    }

    func path(in r: CGRect) -> Path {
        let rect = CGRect(x: r.midX - max(width, 0) / 2, y: r.minY, width: max(width, 0), height: max(height, 0))
        if !edgeOnly { return NotchShape(top: top, bottom: bottom).path(in: rect) }
        let b = body(in: r)
        let c = min(bottom, b.width / 2, b.height)
        var p = Path()
        p.move(to: CGPoint(x: b.minX, y: b.minY))
        p.addLine(to: CGPoint(x: b.minX, y: b.maxY - c))
        p.addQuadCurve(to: CGPoint(x: b.minX + c, y: b.maxY), control: CGPoint(x: b.minX, y: b.maxY))
        p.addLine(to: CGPoint(x: b.maxX - c, y: b.maxY))
        p.addQuadCurve(to: CGPoint(x: b.maxX, y: b.maxY - c), control: CGPoint(x: b.maxX, y: b.maxY))
        p.addLine(to: CGPoint(x: b.maxX, y: b.minY))
        return p
    }
}

/// Liquid Glass on macOS 26 and later; frosted glass before that.
///
/// Two layers. Underneath, AppKit's frosted blur with a little darkening: at 100% it is the
/// look from build 67 that Zach liked, and lower settings fade it out. On top, on macOS 26,
/// AppKit's own glass view, which does the real Liquid Glass work (light bending at the
/// edges, the moving highlight, adapting to what's behind). Fading the frost away leaves
/// that real glass, so lower settings look like clearer glass, not a ghosted picture.
///
/// Build 63 drew SwiftUI's glass on a clear view in Nook's see-through window, and on a
/// real Mac that broke, so the glass view here is AppKit's.
///
/// With an `outline` (the notch), the glass view is placed on the outline frame by frame;
/// without one (the dictation pill), it fills the view with corners of `radius`.
struct GlassFill: View {
    var opacity: Double = 1
    var radius: CGFloat = 0
    var outline: NotchMask? = nil

    private var k: Double { min(1, max(0, opacity)) }

    var body: some View {
        ZStack {
            #if compiler(>=6.2)
            if #available(macOS 26.0, *) {
                FrostedBlur(darken: 0.25 * k)
                    .opacity(pow(k, 1.5))
                if let o = outline {
                    PlacedGlass(width: o.width - 2 * min(o.top, max(o.width, 0) / 4), height: o.height,
                                radius: o.bottom, tint: 0.3 * k)
                } else {
                    AppKitGlass(tint: 0.3 * k, radius: radius)
                }
                // A touch of shade, so white text stays readable on a bright wallpaper even at 0%.
                Color.black.opacity(0.08 * (1 - k))
            } else {
                olderGlass
            }
            #else
            olderGlass
            #endif
        }
    }

    /// Before macOS 26 there's no Liquid Glass to fall back on. What's behind always stays
    /// blurred, as glass would (fading the blur let sharp text show through the notch);
    /// the slider sets how much tint sits on top. An edge light stands in for the glass's own.
    private var olderGlass: some View {
        ZStack {
            FrostedBlur(darken: 0.25 * k)
            Color.white.opacity(0.05 * (1 - k))
            Group {
                if let o = outline {
                    NotchMask(width: o.width, height: o.height, top: o.top, bottom: o.bottom, edgeOnly: true)
                        .stroke(edgeLight, lineWidth: 1.5)
                } else {
                    BottomRounded(radius: radius).stroke(edgeLight, lineWidth: 1).padding(.bottom, 0.5)
                }
            }
        }
    }

    private var edgeLight: LinearGradient {
        LinearGradient(colors: [.white.opacity(0.05), .white.opacity(0.28)], startPoint: .top, endPoint: .bottom)
    }
}

#if compiler(>=6.2)
@available(macOS 26.0, *)
private struct AppKitGlass: NSViewRepresentable {
    var tint: Double
    var radius: CGFloat

    func makeNSView(context: Context) -> NSGlassEffectView {
        let v = NSGlassEffectView()
        update(v)
        return v
    }
    func updateNSView(_ v: NSGlassEffectView, context: Context) { update(v) }

    private func update(_ v: NSGlassEffectView) {
        v.cornerRadius = radius
        v.tintColor = NSColor.black.withAlphaComponent(tint)
    }
}

/// AppKit's glass, placed by hand on the notch's body at the top centre of a view that
/// never changes size. The size animates as this view's own value, frame by frame, so the
/// glass and the outline that clips it always agree. It reaches past the top so its
/// rounded top corners never show and it meets the screen's edge squarely.
@available(macOS 26.0, *)
private struct PlacedGlass: NSViewRepresentable, Animatable {
    var width: CGFloat
    var height: CGFloat
    var radius: CGFloat
    var tint: Double

    var animatableData: AnimatablePair<AnimatablePair<CGFloat, CGFloat>, CGFloat> {
        get { AnimatablePair(AnimatablePair(width, height), radius) }
        set { width = newValue.first.first; height = newValue.first.second; radius = newValue.second }
    }

    final class Holder: NSView {
        let glass = NSGlassEffectView()
        var size = CGSize.zero
        var radius: CGFloat = 0
        override var isFlipped: Bool { true }
        override init(frame: NSRect) { super.init(frame: frame); addSubview(glass) }
        required init?(coder: NSCoder) { nil }
        override func layout() { super.layout(); place() }
        func place() {
            let w = max(size.width, 0), h = max(size.height, 0)
            glass.frame = CGRect(x: (bounds.width - w) / 2, y: -(radius + 2), width: w, height: h + radius + 2)
        }
    }

    func makeNSView(context: Context) -> Holder {
        let v = Holder()
        updateNSView(v, context: context)
        return v
    }

    func updateNSView(_ v: Holder, context: Context) {
        v.size = CGSize(width: width, height: height)
        v.radius = radius
        v.glass.cornerRadius = radius
        v.glass.tintColor = NSColor.black.withAlphaComponent(tint)
        v.place()
    }
}
#endif

/// AppKit's frosted blur of whatever is behind the window, darkened a little so white text stays readable.
private struct FrostedBlur: View {
    var darken: Double = 0.25

    var body: some View {
        ZStack {
            VisualEffect(material: .hudWindow)
            Color.black.opacity(darken)
        }
    }
}

/// The sides and rounded bottom of the notch's body, for an edge light. Open at the top,
/// which the camera's black covers anyway.
private struct BottomRounded: Shape {
    var radius: CGFloat

    func path(in r: CGRect) -> Path {
        let c = min(radius, r.width / 2, r.height)
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addLine(to: CGPoint(x: r.minX, y: r.maxY - c))
        p.addQuadCurve(to: CGPoint(x: r.minX + c, y: r.maxY), control: CGPoint(x: r.minX, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX - c, y: r.maxY))
        p.addQuadCurve(to: CGPoint(x: r.maxX, y: r.maxY - c), control: CGPoint(x: r.maxX, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.minY))
        return p
    }
}
