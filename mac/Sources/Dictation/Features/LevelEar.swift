import SwiftUI

/// The right side of the closed notch for a level: a small bar and a number.
/// A value below zero means "no total known", so only the text shows.
struct LevelEar: View {
    let value: Double
    let text: String
    let color: Color

    var body: some View {
        HStack(spacing: 5) {
            if value >= 0 {
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.18))
                    Capsule().fill(color).frame(width: max(4, 28 * CGFloat(min(1, value))))
                }
                .frame(width: 28, height: 5)
                .animation(.easeOut(duration: 0.25), value: value)
            }
            Text(text).font(.system(size: 12, weight: .semibold).monospacedDigit()).lineLimit(1)
        }
    }
}
