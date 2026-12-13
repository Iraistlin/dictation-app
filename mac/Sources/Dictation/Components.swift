import SwiftUI

/// A page's title and one line under it.
struct PageHeader<Trailing: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder var trailing: () -> Trailing

    init(_ title: String, _ subtitle: String, @ViewBuilder trailing: @escaping () -> Trailing = { EmptyView() }) {
        self.title = title
        self.subtitle = subtitle
        self.trailing = trailing
    }

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.system(size: 24, weight: .bold)).tracking(-0.5)
                if !subtitle.isEmpty {
                    Text(subtitle).font(.callout).foregroundColor(.secondary)
                }
            }
            Spacer()
            trailing()
        }
        .padding(.horizontal, DS.page)
        .padding(.top, 8)
        .padding(.bottom, 16)
    }
}

/// A rounded panel the content sits on.
struct Panel<Content: View>: View {
    var focused = false
    @ViewBuilder var content: () -> Content
    var body: some View {
        content()
            .background(
                RoundedRectangle(cornerRadius: DS.radius, style: .continuous)
                    .fill(Color(nsColor: .textBackgroundColor))
            )
            .overlay(
                RoundedRectangle(cornerRadius: DS.radius, style: .continuous)
                    .strokeBorder(Color(nsColor: .separatorColor), lineWidth: 0.5)
            )
            .focusRing(focused, radius: DS.radius)
    }
}

/// A small rounded word, like a voice command you can say.
struct Token: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.system(size: 11.5, weight: .medium))
            .foregroundColor(.secondary)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(Capsule().fill(Color.primary.opacity(0.07)))
    }
}
