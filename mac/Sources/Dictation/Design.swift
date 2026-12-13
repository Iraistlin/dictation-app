import AppKit
import SwiftUI

/// The Mac app's design tokens and small building blocks, so every page
/// uses the same spacing, corners and behavior. The rules behind them are in
/// docs/ui-checklist.md.
enum DS {
    /// Left and right margin of every page. Headers, cards and rows share it.
    static let page: CGFloat = 28
    /// Corner radius of panels and cards.
    static let radius: CGFloat = 12
    /// Corner radius of rows inside a page, like history entries.
    static let rowRadius: CGFloat = 10
    /// Width of the keyboard focus ring drawn by custom fields.
    static let focusRing: CGFloat = 2

    /// Smoothstep: an eased 0 to 1 ramp, for fades without a hard edge.
    static func ease(_ t: CGFloat) -> CGFloat {
        let x = min(1, max(0, t))
        return x * x * (3 - 2 * x)
    }

    /// A shadow for something drawn in `color`: that color, deeper, not grey.
    static func shadow(_ color: Color) -> Color { color.opacity(0.25) }

    /// Monospaced text with slashed zeros, so 0 never reads as O.
    static func mono(size: CGFloat) -> Font {
        let base = NSFont.monospacedSystemFont(ofSize: size, weight: .regular)
        let feature: [NSFontDescriptor.FeatureKey: Int] = [
            NSFontDescriptor.FeatureKey(rawValue: "CTFeatureTypeIdentifier"): 14, // typographic extras
            NSFontDescriptor.FeatureKey(rawValue: "CTFeatureSelectorIdentifier"): 4, // slashed zero on
        ]
        let d = base.fontDescriptor.addingAttributes([.featureSettings: [feature]])
        return Font((NSFont(descriptor: d, size: size) ?? base) as CTFont)
    }

    /// Straight quotes to curly ones: "a" becomes \u{201C}a\u{201D}, it's becomes it\u{2019}s.
    static func curly(_ s: String) -> String {
        var out = ""
        var open = true
        var prev: Character = " "
        for ch in s {
            if ch == "\"" {
                out.append(open ? "\u{201C}" : "\u{201D}")
                open.toggle()
            } else if ch == "'" {
                out.append(prev.isLetter || prev.isNumber ? "\u{2019}" : "\u{2018}")
            } else {
                out.append(ch)
            }
            prev = ch
        }
        return out
    }

    /// Splits off an opening quote mark so it can hang in the margin.
    static func hangingSplit(_ s: String) -> (mark: String?, rest: String) {
        let c = curly(s)
        if let f = c.first, "\u{201C}\u{2018}".contains(f) { return (String(f), String(c.dropFirst())) }
        return (nil, c)
    }
}

/// Time left on a download, from how fast it has gone so far.
final class TimeLeft {
    private var start: Date?
    private var startDone: Int64 = 0

    /// ", about 2 min left", or "" until there's enough to judge the speed.
    func text(done: Int64, total: Int64) -> String {
        guard total > 0, done < total else { start = nil; return "" }
        if start == nil || done < startDone { start = Date(); startDone = done; return "" }
        let secs = Date().timeIntervalSince(start!)
        let got = Double(done - startDone)
        guard secs >= 2, got >= 2_000_000 else { return "" }
        let left = Double(total - done) / (got / secs)
        if left < 60 { return ", about \(max(5, Int((left + 4) / 5) * 5)) s left" }
        return ", about \(Int((left + 30) / 60)) min left"
    }
}

/// Grows a little when the pointer is over it, on an ease-out curve, so it's
/// clear what you're about to press.
struct HoverGrow: ViewModifier {
    var scale: CGFloat
    @State private var over = false
    func body(content: Content) -> some View {
        content
            .scaleEffect(over ? scale : 1)
            .animation(.easeOut(duration: 0.15), value: over)
            .onHover { over = $0 }
    }
}

extension View {
    func hoverGrow(_ scale: CGFloat = 1.04) -> some View { modifier(HoverGrow(scale: scale)) }
}

/// Text whose opening quote mark hangs in the margin, so the words line up
/// with the text above and below.
struct HangingQuote: View {
    let mark: String?
    let rest: Text

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 0) {
            if let mark {
                Text(mark).fixedSize().frame(width: 0, alignment: .trailing)
            }
            rest
        }
    }
}

/// Lays out its children in rows that wrap, left-aligned, each row centered
/// vertically. Use it instead of a row that would run off the side.
struct FlowLayout: Layout {
    var spacing: CGFloat = 6
    var lineSpacing: CGFloat = 6

    private struct Row {
        var items: [(index: Int, size: CGSize)] = []
        var height: CGFloat = 0
        var width: CGFloat = 0
    }

    private func rows(_ maxW: CGFloat, _ subviews: Subviews) -> [Row] {
        var rows = [Row()]
        for (i, s) in subviews.enumerated() {
            // Each item takes its natural size; only one wider than the row is
            // asked to wrap inside it. (Proposing the row width to every item
            // makes text report odd sizes when SwiftUI probes with a width of 0.)
            var size = s.sizeThatFits(.unspecified)
            if size.width > maxW {
                size = s.sizeThatFits(ProposedViewSize(width: maxW, height: nil))
                size.width = min(size.width, maxW)
            }
            let x = rows[rows.count - 1].width
            if !rows[rows.count - 1].items.isEmpty && x + spacing + size.width > maxW {
                rows.append(Row())
            }
            var r = rows[rows.count - 1]
            r.width += (r.items.isEmpty ? 0 : spacing) + size.width
            r.height = max(r.height, size.height)
            r.items.append((i, size))
            rows[rows.count - 1] = r
        }
        return rows.filter { !$0.items.isEmpty }
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        // SwiftUI asks for the smallest and the ideal size by proposing a width of
        // 0 or none. Answer both with one row, so a parent never thinks this needs
        // a column of one-word rows and pushes the rest of the page off screen.
        let maxW: CGFloat
        if let w = proposal.width, w.isFinite, w > 0 { maxW = w } else { maxW = .greatestFiniteMagnitude }
        let rs = rows(maxW, subviews)
        let h = rs.reduce(0) { $0 + $1.height } + lineSpacing * CGFloat(max(0, rs.count - 1))
        let w = rs.map(\.width).max() ?? 0
        return CGSize(width: w, height: h)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var y = bounds.minY
        for row in rows(bounds.width, subviews) {
            var x = bounds.minX
            for item in row.items {
                subviews[item.index].place(
                    at: CGPoint(x: x, y: y + (row.height - item.size.height) / 2),
                    proposal: ProposedViewSize(item.size)
                )
                x += item.size.width + spacing
            }
            y += row.height + lineSpacing
        }
    }
}

/// A label style that can drop the title and keep the icon, for a row of
/// buttons that runs out of room. The title stays as the button's help.
struct AdaptiveLabelStyle: LabelStyle {
    var iconOnly: Bool

    @ViewBuilder func makeBody(configuration: Configuration) -> some View {
        if iconOnly {
            configuration.icon
        } else {
            Label(configuration).lineLimit(1).fixedSize()
        }
    }
}

extension View {
    /// Draws the keyboard focus ring in the accent color around a custom field.
    func focusRing(_ on: Bool, radius: CGFloat) -> some View {
        overlay(
            RoundedRectangle(cornerRadius: radius, style: .continuous)
                .strokeBorder(Color.accentColor.opacity(on ? 0.8 : 0), lineWidth: DS.focusRing)
                .animation(.easeOut(duration: 0.15), value: on)
                .allowsHitTesting(false)
        )
    }
}
