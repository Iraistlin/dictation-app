import AVFoundation
import SwiftUI

struct MainView: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State private var tab = 0

    var body: some View {
        VStack(spacing: 0) {
            SetupCard()
            TabView(selection: $tab) {
                DictateTab().tabItem { Text("Dictate") }.tag(0)
                HistoryTab().tabItem { Text("History") }.tag(1)
                WordsTab().tabItem { Text("Your words") }.tag(2)
                SettingsTab().tabItem { Text("Settings") }.tag(3)
            }
            .padding(12)
        }
        .frame(minWidth: 560, minHeight: 480)
    }
}

// MARK: - Setup

/// Shows only what's still missing: the model, the mic permission, Accessibility.
struct SetupCard: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State private var mic = Permissions.micStatus
    @State private var trusted = Inserter.hasAccessibility
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var allSet: Bool { model.state == .ready && mic == .authorized && trusted }

    var body: some View {
        Group {
            if !allSet {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Three things to set up").font(.headline)
                    StepRow(done: model.state == .ready,
                            title: "Download the speech model",
                            detail: modelDetail) {
                        switch model.state {
                        case .downloading: Button("Cancel") { model.cancel() }
                        case .ready: EmptyView()
                        default: Button("Download") { model.download() }.keyboardShortcut(.defaultAction)
                        }
                    }
                    StepRow(done: mic == .authorized,
                            title: "Allow the microphone",
                            detail: "So it can hear you. Recordings stay on this Mac.") {
                        if mic == .notDetermined {
                            Button("Allow") { Permissions.requestMic { _ in mic = Permissions.micStatus } }
                        } else if mic != .authorized {
                            Button("Open Settings") { Permissions.openMicSettings() }
                        }
                    }
                    StepRow(done: trusted,
                            title: "Turn on Accessibility for Dictation",
                            detail: "So it can see the \(settings.hotkey.shortLabel) key and paste into other apps.") {
                        if !trusted { Button("Open Settings") { Permissions.openAccessibilitySettings() } }
                    }
                }
                .padding(14)
                .background(RoundedRectangle(cornerRadius: 10).fill(Color.accentColor.opacity(0.08)))
                .padding([.horizontal, .top], 12)
            }
        }
        .onReceive(timer) { _ in
            mic = Permissions.micStatus
            trusted = Inserter.hasAccessibility
            if allSet && !settings.setupDone { settings.setupDone = true }
        }
    }

    private var modelDetail: String {
        switch model.state {
        case .missing: return "Cohere Transcribe 2 Nano, about 500 MB. Once, then it works offline."
        case .downloading(let done, let total):
            let d = ByteCountFormatter.string(fromByteCount: done, countStyle: .file)
            if total > 0 {
                let t = ByteCountFormatter.string(fromByteCount: total, countStyle: .file)
                return "Downloading \(d) of \(t)"
            }
            return "Downloading \(d)"
        case .ready: return "Ready"
        case .failed(let why): return why
        }
    }
}

private struct StepRow<Trailing: View>: View {
    let done: Bool
    let title: String
    let detail: String
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: done ? "checkmark.circle.fill" : "circle")
                .foregroundColor(done ? .green : .secondary)
                .font(.system(size: 16))
            VStack(alignment: .leading, spacing: 2) {
                Text(title).fontWeight(.medium)
                Text(detail).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            trailing()
        }
    }
}

// MARK: - Dictate

struct DictateTab: View {
    @EnvironmentObject var dictator: Dictator
    @EnvironmentObject var settings: AppSettings
    @State private var text = ""
    @State private var player: AVAudioPlayer?

    var recording: Bool { if case .recording = dictator.phase { return true }; return false }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hold \(settings.hotkey.shortLabel) and talk. Let go and the text appears where your cursor is.")
                Text("Double-tap it to talk hands-free, then tap it once to finish. Esc cancels.")
                    .foregroundColor(.secondary)
                Text("Say \"new line\", \"new paragraph\", \"period\", \"comma\" or \"scratch that\".")
                    .foregroundColor(.secondary)
            }
            .font(.callout)

            HStack {
                Button(action: {
                    dictator.toggleIntoWindow { t in text = text.isEmpty ? t : text + "\n" + t }
                }) {
                    Label(recording ? "Stop" : (dictator.phase == .working ? "Writing" : "Dictate here"),
                          systemImage: recording ? "stop.fill" : "mic.fill")
                        .frame(minWidth: 120)
                }
                .controlSize(.large)
                .disabled(dictator.phase == .working)

                Button("Copy") { Inserter.setClipboard(text, transient: false) }.disabled(text.isEmpty)
                Button("Clear") { text = "" }.disabled(text.isEmpty)
                Spacer()
                Button {
                    play()
                } label: {
                    Label("Play last recording", systemImage: "play.fill")
                }
                .disabled(!FileManager.default.fileExists(atPath: Dictator.lastRecordingURL.path))
            }

            TextEditor(text: $text)
                .font(.system(size: 14))
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.3)))

            if !dictator.lastDetails.isEmpty {
                Text("Last: " + dictator.lastDetails).font(.caption).foregroundColor(.secondary)
            }
        }
        .padding(8)
    }

    private func play() {
        player = try? AVAudioPlayer(contentsOf: Dictator.lastRecordingURL)
        player?.play()
    }
}

// MARK: - History

struct HistoryTab: View {
    @EnvironmentObject var history: History
    @State private var copied: UUID?

    private static let fmt: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f
    }()

    var body: some View {
        VStack(alignment: .leading) {
            if history.entries.isEmpty {
                Spacer()
                Text("Your dictations will show up here. They're kept on this Mac only.")
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity)
                Spacer()
            } else {
                List {
                    ForEach(history.entries) { e in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(Self.fmt.string(from: e.date) + (e.appName.map { " · \($0)" } ?? ""))
                                    .font(.caption).foregroundColor(.secondary)
                                Spacer()
                                Button(copied == e.id ? "Copied" : "Copy") {
                                    Inserter.setClipboard(e.text, transient: false)
                                    copied = e.id
                                }
                                .buttonStyle(.borderless)
                                Button {
                                    history.remove(e.id)
                                } label: { Image(systemName: "trash") }
                                .buttonStyle(.borderless)
                            }
                            Text(e.text).textSelection(.enabled)
                        }
                        .padding(.vertical, 4)
                    }
                }
                HStack {
                    Spacer()
                    Button("Clear history") { history.clear() }
                }
            }
        }
        .padding(8)
    }
}

// MARK: - Words

struct WordsTab: View {
    @EnvironmentObject var settings: AppSettings

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Names and terms it should know, separated by commas or new lines. It listens for them and writes them the way you type them here.")
                .font(.callout)
            Text("To fix something it keeps mishearing, write what it hears, then =, then the fix. For example: s t = ST")
                .font(.callout).foregroundColor(.secondary)
            TextEditor(text: $settings.words)
                .font(.system(size: 14))
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.3)))
        }
        .padding(8)
    }
}

// MARK: - Settings

struct SettingsTab: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State private var mics: [Mic] = Mics.all()
    @State private var loginOn = LoginItem.isOn
    @State private var loginError = ""
    @State private var testing = false
    @State private var testLevel: Float = 0
    @State private var tester = Recorder()

    var body: some View {
        Form {
            Section("Dictation key") {
                Picker("Key", selection: $settings.hotkey) {
                    ForEach(HotkeyChoice.allCases) { Text($0.label).tag($0) }
                }
                if settings.hotkey == .fn {
                    Text("If pressing Fn opens the emoji picker, set System Settings > Keyboard > \"Press 🌐 key to\" to Do Nothing.")
                        .font(.caption).foregroundColor(.secondary)
                }
            }

            Section("Microphone") {
                Picker("Mic", selection: $settings.micUID) {
                    Text("System default" + (Mics.defaultInput().map { " (\($0.name))" } ?? "")).tag("")
                    ForEach(mics) { Text($0.name).tag($0.uid) }
                }
                HStack {
                    Button(testing ? "Stop test" : "Test mic") { toggleTest() }
                    ProgressView(value: Double(testLevel)).frame(maxWidth: 200)
                    Button("Refresh list") { mics = Mics.all() }
                }
            }

            Section("Cleanup") {
                Toggle("Voice commands (\"new line\", \"period\", \"scratch that\")", isOn: $settings.voiceCommands)
                Toggle("Clean mode (drops ums, ahs and repeated words)", isOn: $settings.cleanMode)
                Toggle("Add a space before the text when needed", isOn: $settings.smartSpacing)
                Toggle("Put back what was on the clipboard after pasting", isOn: $settings.restoreClipboard)
                Toggle("Play a sound when it starts and stops listening", isOn: $settings.playSounds)
            }

            Section("General") {
                Toggle("Open Dictation when you log in", isOn: Binding(get: { loginOn }, set: { on in
                    do {
                        try LoginItem.set(on)
                        loginError = ""
                    } catch {
                        loginError = "Couldn't change that: \(error.localizedDescription). Moving Dictation to Applications can help."
                    }
                    loginOn = LoginItem.isOn
                }))
                if !loginError.isEmpty { Text(loginError).font(.caption).foregroundColor(.red) }
            }

            Section("Speech model") {
                HStack {
                    Text(model.state == .ready ? "Cohere Transcribe 2 Nano, \(model.modelSizeText)" : "Not downloaded")
                    Spacer()
                    if model.state == .ready {
                        Button("Delete") { model.delete() }
                    } else if case .downloading = model.state {
                        Button("Cancel") { model.cancel() }
                    } else {
                        Button("Download") { model.download() }
                    }
                }
            }
        }
        .formStyle(.grouped)
        .onDisappear { if testing { toggleTest() } }
        // A headset was plugged in or turned on: show it without pressing Refresh.
        .onReceive(NotificationCenter.default.publisher(for: MicWatcher.changed)) { _ in mics = Mics.all() }
    }

    private func toggleTest() {
        if testing {
            _ = tester.stop()
            testing = false
            testLevel = 0
        } else {
            tester.onLevel = { l in testLevel = l }
            do {
                try tester.start(micUID: settings.micUID)
                testing = true
            } catch {
                testing = false
            }
        }
    }
}
