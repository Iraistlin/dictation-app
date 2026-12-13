import AVFoundation
import DictationText
import SwiftUI

struct WordsTab: View {
    @EnvironmentObject var settings: AppSettings

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Your words", "Names and terms it should know, written the way you want them.")
            VStack(alignment: .leading, spacing: 6) {
                Text("Put commas or new lines between them. It listens for them and writes them as you type them here.")
                HStack(spacing: 6) {
                    Text("To fix something it keeps mishearing, write what it hears, =, then the fix:")
                    Token(text: "s t = ST")
                }
            }
            .font(.callout)
            .foregroundColor(.secondary)
            .padding(.horizontal, 28)
            .padding(.bottom, 14)
            Panel {
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $settings.words)
                        .font(.system(size: 14, design: .monospaced))
                        .lineSpacing(3)
                        .scrollContentBackground(.hidden)
                        .padding(12)
                    if settings.words.isEmpty {
                        Text("Maya Okafor\nKubernetes\nWispr\ns t = ST")
                            .font(.system(size: 14, design: .monospaced))
                            .lineSpacing(3)
                            .foregroundColor(Color(nsColor: .placeholderTextColor))
                            .padding(.horizontal, 17)
                            .padding(.vertical, 12)
                            .allowsHitTesting(false)
                    }
                }
            }
            .padding(.horizontal, 28)
            .padding(.bottom, 24)
        }
    }
}
