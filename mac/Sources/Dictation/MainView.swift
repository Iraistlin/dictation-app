import AVFoundation
import DictationText
import SwiftUI

/// The Dictation window: a sidebar on the left, the chosen page on the right,
/// like System Settings. Setup steps show above every page until they're done.
struct MainView: View {
    enum Page: String, CaseIterable, Identifiable {
        case dictate = "Dictate"
        case history = "History"
        case words = "Your words"
        case snippets = "Snippets"
        case settings = "Settings"
        var id: String { rawValue }
        var icon: String {
            switch self {
            case .dictate: return "mic"
            case .history: return "clock.arrow.circlepath"
            case .words: return "character.book.closed"
            case .snippets: return "text.badge.plus"
            case .settings: return "gearshape"
            }
        }
    }

    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State var page: Page? = .dictate
    /// Text to start the Dictate page with (for pictures of the app).
    var draft = ""

    var body: some View {
        NavigationSplitView {
            List(Page.allCases, selection: $page) { p in
                Label(p.rawValue, systemImage: p.icon).tag(p)
            }
            .navigationSplitViewColumnWidth(min: 170, ideal: 190, max: 240)
            .safeAreaInset(edge: .bottom) { SidebarFooter() }
        } detail: {
            VStack(spacing: 0) {
                SetupCard()
                // A new page slides up a little as it fades in.
                Group {
                    switch page ?? .dictate {
                    case .dictate: DictateTab(text: draft)
                    case .history: HistoryTab()
                    case .words: WordsTab()
                    case .snippets: SnippetsTab()
                    case .settings: SettingsTab()
                    }
                }
                .id(page)
                .transition(.asymmetric(insertion: .offset(y: 8).combined(with: .opacity), removal: .opacity))
            }
            .animation(.easeOut(duration: 0.22), value: page)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(Color(nsColor: .windowBackgroundColor))
        }
        .frame(minWidth: 760, minHeight: 520)
    }
}

/// How to dictate, always in view at the bottom of the sidebar.
private struct SidebarFooter: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var dictator: Dictator

    var body: some View {
        HStack(spacing: 8) {
            Circle()
                .fill(dot)
                .frame(width: 7, height: 7)
            Text(line).font(.caption).foregroundColor(.secondary).lineLimit(2)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var dot: Color {
        switch dictator.phase {
        case .recording: return .red
        case .working: return .orange
        case .idle: return ModelStore.shared.hasModel ? .green : .secondary
        }
    }

    private var line: String {
        switch dictator.phase {
        case .recording: return "Listening"
        case .working: return "Writing"
        case .idle: return ModelStore.shared.hasModel ? "Ready. Hold \(settings.hotkey.shortLabel) anywhere." : "Not set up yet"
        }
    }
}
