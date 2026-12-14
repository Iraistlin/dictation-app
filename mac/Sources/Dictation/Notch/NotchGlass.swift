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
struct GlassFill: View {
    var body: some View {
        #if compiler(>=6.2)
        if #available(macOS 26.0, *) {
            Color.clear
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .glassEffect(.regular.tint(Color.black.opacity(0.35)), in: Rectangle())
        } else {
            FrostedBlur()
        }
        #else
        FrostedBlur()
        #endif
    }
}

/// AppKit's frosted blur of whatever is behind the window, a little darkened so white text stays readable.
private struct FrostedBlur: View {
    var body: some View {
        ZStack {
            VisualEffect(material: .hudWindow)
            Color.black.opacity(0.25)
        }
    }
}
