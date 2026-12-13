import AVFoundation
import DictationText
import SwiftUI

struct WordsTab: View {
    @EnvironmentObject var settings: AppSettings
    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Your words", "Names and terms it should know, written the way you want them.")
            VStack(alignment: .leading, spacing: 6) {
                Text("Put commas or new lines between them. It listens for them and writes them as you type them here.")
                FlowLayout(spacing: 6, lineSpacing: 6) {
                    Text("To fix something it keeps mishearing, write what it hears, =, then the fix:")
                    Token(text: "s t = ST")
                }
            }
            .font(.callout)
            .foregroundColor(.secondary)
            .padding(.horizontal, DS.page)
            .padding(.bottom, 16)
            Panel(focused: focused) {
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $settings.words)
                        .focused($focused)
                        .font(DS.mono(size: 14))
                        .lineSpacing(3)
                        .scrollContentBackground(.hidden)
                        .padding(12)
                    if settings.words.isEmpty {
                        Text("Maya Okafor\nKubernetes\nWispr\ns t = ST")
                            .font(DS.mono(size: 14))
                            .lineSpacing(3)
                            .foregroundColor(Color(nsColor: .placeholderTextColor))
                            .padding(.horizontal, 17)
                            .padding(.vertical, 12)
                            .allowsHitTesting(false)
                    }
                }
            }
            .padding(.horizontal, DS.page)
            .padding(.bottom, 24)
        }
    }
}
