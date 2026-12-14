import AppKit
import SwiftUI

/// Where the notch is and how big, on the screen the panel lives on.
struct NotchGeometry: Equatable {
    /// Size of the camera housing (or of the slim stand-in on a screen without one).
    var notch: CGSize
    var hasNotch: Bool

    static let preview = NotchGeometry(notch: CGSize(width: 185, height: 32), hasNotch: true)

    /// The built-in display with the notch if there is one, else the main display.
    static func preferredScreen() -> NSScreen? {
        NSScreen.screens.first { hasCamera($0) } ?? NSScreen.main ?? NSScreen.screens.first
    }

    /// A screen with a camera housing reports the menu bar space on either side of it.
    /// That holds even while the menu bar is set to hide itself, when the safe area
    /// at the top can read as zero, so the side areas are what count.
    static func hasCamera(_ screen: NSScreen) -> Bool {
        screen.auxiliaryTopLeftArea != nil && screen.auxiliaryTopRightArea != nil
    }

    static func of(_ screen: NSScreen) -> NotchGeometry {
        if let left = screen.auxiliaryTopLeftArea, let right = screen.auxiliaryTopRightArea {
            // The housing is what the two side areas leave between them. Their inner
            // edges give it directly; the widths give it too, and the larger of the
            // two (within reason) wins, plus a hair so nothing touches the camera.
            let f = screen.frame
            let gap = right.minX - left.maxX
            let byWidth = f.width - left.width - right.width
            let sane = (100...420).contains(gap) ? max(gap, byWidth) : byWidth
            let w = max(sane, 120) + 4
            let top = screen.safeAreaInsets.top
            let h = top > 0 ? top : max(left.height, right.height, 24)
            return NotchGeometry(notch: CGSize(width: w.rounded(), height: h.rounded()), hasNotch: true)
        }
        // No camera housing (an external display or an older Mac): a slim pill
        // the height of the menu bar, in the same place.
        let bar = screen.frame.maxY - screen.visibleFrame.maxY
        let h = bar > 4 ? bar : max(24, NSStatusBar.system.thickness)
        return NotchGeometry(notch: CGSize(width: 180, height: h.rounded()), hasNotch: false)
    }

    /// For Settings: what Nook fitted itself to.
    var summary: String {
        let size = "\(Int(notch.width)) by \(Int(notch.height)) points"
        return hasNotch ? "Fitted to your camera: \(size)." : "No camera found on this screen, so it uses a \(size) pill."
    }
}

/// The notch's outline: flat along the top edge of the screen, flaring into it
/// at the two top corners like the real camera housing, rounded at the bottom.
struct NotchShape: Shape {
    var top: CGFloat
    var bottom: CGFloat

    var animatableData: AnimatablePair<CGFloat, CGFloat> {
        get { AnimatablePair(top, bottom) }
        set { top = newValue.first; bottom = newValue.second }
    }

    func path(in r: CGRect) -> Path {
        let t = min(top, r.width / 4)
        let b = min(bottom, (r.width - 2 * t) / 2, r.height - t)
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addQuadCurve(to: CGPoint(x: r.minX + t, y: r.minY + t), control: CGPoint(x: r.minX + t, y: r.minY))
        p.addLine(to: CGPoint(x: r.minX + t, y: r.maxY - b))
        p.addQuadCurve(to: CGPoint(x: r.minX + t + b, y: r.maxY), control: CGPoint(x: r.minX + t, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX - t - b, y: r.maxY))
        p.addQuadCurve(to: CGPoint(x: r.maxX - t, y: r.maxY - b), control: CGPoint(x: r.maxX - t, y: r.maxY))
        p.addLine(to: CGPoint(x: r.maxX - t, y: r.minY + t))
        p.addQuadCurve(to: CGPoint(x: r.maxX, y: r.minY), control: CGPoint(x: r.maxX - t, y: r.minY))
        p.closeSubpath()
        return p
    }
}
