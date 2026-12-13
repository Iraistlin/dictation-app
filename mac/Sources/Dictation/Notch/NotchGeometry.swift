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
        NSScreen.screens.first { $0.safeAreaInsets.top > 0 } ?? NSScreen.main ?? NSScreen.screens.first
    }

    static func of(_ screen: NSScreen) -> NotchGeometry {
        if screen.safeAreaInsets.top > 0, let left = screen.auxiliaryTopLeftArea, let right = screen.auxiliaryTopRightArea {
            let w = screen.frame.width - left.width - right.width
            return NotchGeometry(notch: CGSize(width: w.rounded(), height: screen.safeAreaInsets.top), hasNotch: true)
        }
        // No camera housing (an external display or an older Mac): a slim pill
        // the height of the menu bar, in the same place.
        let bar = screen.frame.maxY - screen.visibleFrame.maxY
        let h = bar > 4 ? bar : max(24, NSStatusBar.system.thickness)
        return NotchGeometry(notch: CGSize(width: 180, height: h.rounded()), hasNotch: false)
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
