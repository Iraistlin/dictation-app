import AppKit
import SwiftUI

/// Tabs whose widget is on the Home board step out of the tab bar, and come
/// back as soon as the widget is removed.
extension NotchSettings {
    func onHome(_ t: NotchModel.Tab) -> Bool {
        WidgetBoard.home.kinds.contains { $0.replacesTab == t }
    }
}

/// The Tray tab as one widget: files on the left, clipboard on the right.
struct TrayWidget: View {
    var body: some View {
        HStack(spacing: 8) {
            FilesCard(tray: FileTray.shared)
            ClipboardCard(history: ClipboardHistory.shared)
        }
        .onAppear { FileTray.shared.prune() }
    }
}

/// Dictation in a widget: one button to talk into the app in front, and the
/// last thing you said, ready to copy. The full page is one click away.
struct DictationWidget: View {
    @EnvironmentObject var dictator: Dictator
    @EnvironmentObject var notch: NotchSettings
    @EnvironmentObject var history: History
    var close: () -> Void = {}
    @State private var copied = false
    private static let red = Color(red: 1, green: 0.42, blue: 0.4)

    private var last: String { history.entries.first?.text ?? dictator.lastText }

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                WidgetHeader(icon: "mic.fill", text: "Dictation") {
                    Button("All") { NotchActions.openDictation?() }
                        .buttonStyle(.plain)
                        .font(.nook(size: 12, weight: .semibold))
                        .foregroundColor(NotchStyle.secondary)
                        .help("History, your words and snippets")
                }
                HStack(spacing: 12) {
                    Button(action: talk) {
                        Image(systemName: dictator.phase.isRecording ? "stop.fill" : "mic.fill")
                            .font(.nook(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(Circle().fill(dictator.phase.isRecording ? Self.red : notch.accentColor))
                    }
                    .buttonStyle(.plain)
                    .disabled(dictator.phase == .working)
                    .help(dictator.phase.isRecording ? "Finish and paste" : "Start talking. Words go into the app in front.")
                    VStack(alignment: .leading, spacing: 2) {
                        Text(status).font(.nook(size: 14, weight: .semibold)).tracking(-0.2)
                        Text("Words go into the app in front")
                            .font(.nook(size: 12)).foregroundColor(NotchStyle.secondary).lineLimit(1)
                    }
                }
                Spacer(minLength: 0)
                if !last.isEmpty {
                    Button(action: copy) {
                        HStack(spacing: 8) {
                            Text(last).font(.nook(size: 12)).lineLimit(2).multilineTextAlignment(.leading)
                            Spacer(minLength: 0)
                            Image(systemName: copied ? "checkmark" : "doc.on.doc")
                                .font(.nook(size: 12, weight: .semibold))
                                .foregroundColor(copied ? NotchStyle.green : NotchStyle.secondary)
                        }
                        .padding(8)
                        .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(NotchStyle.rowHover))
                    }
                    .buttonStyle(.plain)
                    .help("Copy your last dictation")
                }
            }
        }
        .animation(.easeOut(duration: 0.15), value: copied)
    }

    private var status: String {
        switch dictator.phase {
        case .idle: return "Ready"
        case .recording: return "Listening"
        case .working: return "Writing it up"
        }
    }

    private func talk() {
        if dictator.phase.isRecording { dictator.toggleFromMenu(); return }
        // Close first so the app in front gets the words.
        close()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { dictator.toggleFromMenu() }
    }

    private func copy() {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(last, forType: .string)
        copied = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { copied = false }
    }
}

/// Lets a widget open a full page without knowing the notch's model.
enum NotchActions {
    static var openDictation: (() -> Void)?
    /// Opens Home and keeps it open (the focus log asks its question there).
    static var openHome: (() -> Void)?
    /// Closes the notch and takes its window off the screen, so a prompt never opens
    /// underneath it. `comeBack` puts it back once the prompt is answered.
    static var close: (() -> Void)?
    static var comeBack: (() -> Void)?
    /// True while the notch is open.
    static var isOpen: (() -> Bool)?
    /// Shows a short note beside the closed notch, for this many seconds.
    static var flash: ((NotchModel.Flash, Double) -> Void)?
}
