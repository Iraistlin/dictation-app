import AppKit
import SwiftUI

/// What the notch is drawn with. Closed, it's always black so it melts into the
/// camera housing; open, it's black or glass, as picked in Settings.
struct NotchFill: View {
    let glass: Bool
    /// How solid the glass looks, 0 to 1 (Settings > Look > Glass). 1 is build 67's glass.
    var opacity: Double = 1
    /// The camera's height: the top of the glass stays black there so the notch still hides it.
    let cameraHeight: CGFloat
    /// How far the notch's body sits in from the drawn area (the flare at the top corners).
    var inset: CGFloat = 0
    /// The body's bottom corner radius, so the glass's own edge light follows the shape.
    var radius: CGFloat = 0

    var body: some View {
        ZStack(alignment: .top) {
            Color.black.opacity(glass ? 0 : 1)
            if glass {
                GlassFill(opacity: opacity, inset: inset, radius: radius)
                LinearGradient(colors: [.black, .black, .black.opacity(0)], startPoint: .top, endPoint: .bottom)
                    .frame(height: cameraHeight + 14)
            }
        }
        .animation(.easeOut(duration: 0.2), value: glass)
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
struct GlassFill: View {
    var opacity: Double = 1
    var inset: CGFloat = 0
    var radius: CGFloat = 0

    private var k: Double { min(1, max(0, opacity)) }

    var body: some View {
        ZStack {
            #if compiler(>=6.2)
            if #available(macOS 26.0, *) {
                FrostedBlur(darken: 0.25 * k)
                    .opacity(pow(k, 1.5))
                AppKitGlass(tint: 0.3 * k, radius: radius)
                    // The glass rounds all four corners; reach past the top so only the
                    // bottom two show and the glass meets the screen's top edge squarely.
                    .padding(.top, -(radius + 2))
                    .padding(.horizontal, inset)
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
            BottomRounded(radius: radius)
                .stroke(LinearGradient(colors: [.white.opacity(0.05), .white.opacity(0.28)],
                                       startPoint: .top, endPoint: .bottom), lineWidth: 1)
                .padding(.horizontal, inset + 0.5)
                .padding(.bottom, 0.5)
        }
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
