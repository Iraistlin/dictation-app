import SwiftUI

// MARK: Building blocks

/// Icon, a small label, the main value and one line of detail, left to right.
struct MiniRow<Lead: View>: View {
    let side: CGFloat
    let label: String
    let value: Text
    var detail: Text?
    @ViewBuilder var lead: Lead

    var body: some View {
        HStack(spacing: side * 0.14) {
            lead.frame(width: side * 0.56, height: side * 0.56)
            VStack(alignment: .leading, spacing: 0) {
                Text(label.uppercased())
                    .font(.system(size: max(8, side * 0.16), weight: .semibold))
                    .tracking(0.3)
                    .foregroundColor(NotchStyle.secondary)
                value
                    .font(.system(size: max(11, side * 0.27), weight: .semibold).monospacedDigit())
                    .tracking(-0.3)
                    .foregroundColor(.white)
                if let detail {
                    detail
                        .font(.system(size: max(9, side * 0.19), weight: .medium).monospacedDigit())
                        .foregroundColor(NotchStyle.secondary)
                }
            }
            .lineLimit(1)
            .minimumScaleFactor(0.75)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, side * 0.14)
    }
}

/// A symbol in a soft accent circle, the lead for most rows.
struct MiniBadge: View {
    let icon: String
    let accent: Color
    var tint: Color?

    var body: some View {
        GeometryReader { g in
            ZStack {
                Circle().fill((tint ?? accent).opacity(0.2))
                Image(systemName: icon)
                    .font(.system(size: g.size.width * 0.46, weight: .semibold))
                    .foregroundColor(tint ?? accent)
            }
        }
    }
}

/// A ring that fills to `value` (0 to 1), with a symbol inside.
struct MiniRing: View {
    let value: Double
    let icon: String
    let color: Color

    var body: some View {
        GeometryReader { g in
            let w = g.size.width
            ZStack {
                Circle().stroke(Color.white.opacity(0.12), lineWidth: w * 0.12)
                Circle().trim(from: 0, to: max(0.02, min(1, value)))
                    .stroke(color, style: StrokeStyle(lineWidth: w * 0.12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Image(systemName: icon).font(.system(size: w * 0.34, weight: .bold)).foregroundColor(color)
            }
        }
    }
}

struct MiniIcon: View {
    let icon: String
    let side: CGFloat
    let accent: Color

    var body: some View {
        Image(systemName: icon)
            .font(.system(size: side * 0.38, weight: .semibold))
            .foregroundColor(accent)
            .frame(width: side, height: side)
    }
}

func dockMinutes(_ m: Int) -> String {
    m >= 60 ? "\(m / 60)h \(m % 60)m" : "\(m)m"
}
