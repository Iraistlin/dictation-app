import AppKit
import SwiftUI

/// The Dictation window's pages, moved into the notch.
struct NotchDictationTab: View {
    enum Page: String, CaseIterable, Hashable {
        case dictate = "Dictate"
        case history = "History"
        case words = "Your words"
        case snippets = "Snippets"
    }

    @State private var page: Page = .dictate

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            NotchChips(items: Page.allCases, title: { $0.rawValue }, selected: page) { page = $0 }
                .padding(.horizontal, 20)
                .padding(.top, 4)
                .padding(.bottom, 4)
            SetupCard()
            Group {
                switch page {
                case .dictate: DictateTab()
                case .history: HistoryTab()
                case .words: WordsTab()
                case .snippets: SnippetsTab()
                }
            }
            .id(page)
            .transition(.opacity)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .animation(.easeOut(duration: 0.18), value: page)
    }
}

/// Settings for the notch itself, and Dictation's own settings, side by side.
struct NotchSettingsTab: View {
    enum Page: String, CaseIterable, Hashable {
        case notch = "Notch"
        case dictation = "Dictation"
    }

    @State private var page: Page = .notch

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            NotchChips(items: Page.allCases, title: { $0.rawValue }, selected: page) { page = $0 }
                .padding(.horizontal, 20)
                .padding(.top, 4)
                .padding(.bottom, 4)
            Group {
                switch page {
                case .notch: NotchOptions()
                case .dictation: SettingsTab()
                }
            }
            .id(page)
            .transition(.opacity)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .animation(.easeOut(duration: 0.18), value: page)
    }
}

private struct NotchOptions: View {
    @EnvironmentObject var notch: NotchSettings
    @EnvironmentObject var settings: AppSettings

    var body: some View {
        Form {
            Section("Opening") {
                Toggle(isOn: $notch.openOnHover) {
                    Text("Open when the pointer reaches the notch")
                    Text("Off: click the notch to open it")
                }
                Toggle(isOn: $notch.dictationInNotch) {
                    Text("Show dictation in the notch")
                    Text("Off: a floating pill near the bottom of the screen")
                }
            }
            Section("Menu bar") {
                Toggle(isOn: Binding(get: { notch.menuBarHidden }, set: { notch.setMenuBarHidden($0) })) {
                    Text("Hide the menu bar")
                    Text("It comes back when you move to the top of the screen. The time and battery show beside the notch.")
                }
                Button("Open the same setting in System Settings") { MenuBarHider.openSystemSettings() }
                    .buttonStyle(.link)
            }
            Section("Memory") {
                Toggle(isOn: $settings.oneModelAtATime) {
                    Text("Lighter on memory")
                    Text("Keeps one model in memory at a time, so dictating uses about half as much. Cleanup starts a moment after you stop talking.")
                }
                MemoryRow(label: "Using now", read: SelfCheck.footprintMB)
                MemoryRow(label: "Most since the app opened", read: SelfCheck.peakFootprintMB)
            }
            Section {
                HStack {
                    Text("Quit closes the notch and dictation until you open the app again.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Button("Quit") { (NSApp.delegate as? AppDelegate)?.quit() }
                }
            }
        }
        .formStyle(.grouped)
        .scrollContentBackground(.hidden)
    }
}

/// This app's memory as Activity Monitor counts it, read every two seconds.
private struct MemoryRow: View {
    let label: String
    let read: () -> Int

    var body: some View {
        TimelineView(.periodic(from: .now, by: 2)) { _ in
            HStack {
                Text(label)
                Spacer()
                Text("\(read()) MB").monospacedDigit().foregroundColor(.secondary)
            }
        }
    }
}
