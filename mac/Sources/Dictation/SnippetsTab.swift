import AVFoundation
import DictationText
import SwiftUI

struct SnippetsTab: View {
    @EnvironmentObject var settings: AppSettings

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Snippets", "Say a short cue, and it types the longer text for you.")
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    Text("One per line: the cue, =, then the text.")
                    Token(text: "my address = 12 Main St, Springfield")
                }
                Text("Say the cue on its own, or \"insert\" and the cue in the middle of a sentence. Write \\n for a new line.")
            }
            .font(.callout)
            .foregroundColor(.secondary)
            .padding(.horizontal, 28)
            .padding(.bottom, 14)
            Panel {
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $settings.snippets)
                        .font(.system(size: 14, design: .monospaced))
                        .lineSpacing(3)
                        .scrollContentBackground(.hidden)
                        .padding(12)
                    if settings.snippets.isEmpty {
                        Text("my address = 12 Main St, Springfield\nsign off = Thanks,\\nZach\nzoom link = https://zoom.us/j/123")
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
