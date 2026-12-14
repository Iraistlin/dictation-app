import AppKit
import SwiftUI

/// What the notch is drawn with. Closed, it's always black so it melts into the
/// camera housing; open, it's black or glass, as picked in Settings.
struct NotchFill: View {
    let glass: Bool
    /// The camera's height: the top of the glass stays black there so the notch still hides it.
    let cameraHeight: CGFloat

    var body: some View {
        ZStack(alignment: .top) {
            Color.black.opacity(glass ? 0 : 1)
            if glass {
                GlassFill()
                LinearGradient(colors: [.black, .black, .black.opacity(0)], startPoint: .top, endPoint: .bottom)
                    .frame(height: cameraHeight + 14)
            }
        }
        .animation(.easeOut(duration: 0.2), value: glass)
    }
}

/// Liquid Glass on macOS 26 and later; frosted glass before that.
///
/// Build 63 drew SwiftUI's glass on a clear view in Nook's see-through window, and on a
/// real Mac that broke. Now the frosted blur is always underneath (it reads what's behind
/// the window reliably), and on macOS 26 AppKit's own glass view adds the Liquid Glass
/// shine on top of it.
struct GlassFill: View {
    var body: some View {
        ZStack {
            FrostedBlur()
            #if compiler(>=6.2)
            if #available(macOS 26.0, *) {
                AppKitGlass()
            }
            #endif
        }
    }
}

#if compiler(>=6.2)
@available(macOS 26.0, *)
private struct AppKitGlass: NSViewRepresentable {
    func makeNSView(context: Context) -> NSGlassEffectView {
        let v = NSGlassEffectView()
        v.cornerRadius = 0
        v.tintColor = NSColor.black.withAlphaComponent(0.3)
        return v
    }
    func updateNSView(_ v: NSGlassEffectView, context: Context) {}
}
#endif

/// AppKit's frosted blur of whatever is behind the window, a little darkened so white text stays readable.
private struct FrostedBlur: View {
    var body: some View {
        ZStack {
            VisualEffect(material: .hudWindow)
            Color.black.opacity(0.25)
        }
    }
}
