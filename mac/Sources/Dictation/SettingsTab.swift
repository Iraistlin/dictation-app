import AVFoundation
import DictationText
import SwiftUI

struct SettingsTab: View {
    /// False inside the notch, where opening at log in lives under General.
    var showsLogin = true
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State private var mics: [Mic] = Mics.all()
    @State private var loginOn = LoginItem.isOn
    @State private var loginError = ""
    @State private var testing = false
    @State private var testLevel: Float = 0
    @State private var tester = Recorder()
    @State private var textLeft = TimeLeft()
    @ObservedObject private var textModel = ModelStore.text

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Settings", "How dictation listens, cleans up and pastes.")
            Form {
                Section("Dictation key") {
                    Picker("Key", selection: $settings.hotkey) {
                        ForEach(HotkeyChoice.allCases) { Text($0.label).tag($0) }
                    }
                    if settings.hotkey == .fn {
                        Text("If pressing Fn opens the emoji picker, set System Settings > Keyboard > “Press 🌐 key to” to Do Nothing.")
                            .font(.caption).foregroundColor(.secondary)
                    }
                }

                Section("Microphone") {
                    Picker("Mic", selection: $settings.micUID) {
                        Text("System default" + (Mics.defaultInput().map { " (\($0.name))" } ?? "")).tag("")
                        ForEach(mics) { Text($0.name).tag($0.uid) }
                    }
                    HStack(spacing: 10) {
                        Button(testing ? "Stop Test" : "Test Mic") { toggleTest() }
                        LevelBar(level: testing ? testLevel : 0)
                        Spacer()
                        Button { mics = Mics.all() } label: { Image(systemName: "arrow.clockwise") }
                            .buttonStyle(.borderless)
                            .help("Refresh the list of mics")
                    }
                }

                Section("Cleanup") {
                    Toggle(isOn: $settings.voiceCommands) {
                        Text("Voice commands")
                        Text("Say “new line”, “period”, “scratch that” and more")
                    }
                    Toggle(isOn: $settings.cleanMode) {
                        Text("Clean mode")
                        Text("Drops ums, ahs and repeated words")
                    }
                    Toggle("Add a space before the text when needed", isOn: $settings.smartSpacing)
                    Toggle("Put back what was on the clipboard after pasting", isOn: $settings.restoreClipboard)
                    Toggle("Play a sound when it starts and stops listening", isOn: $settings.playSounds)
                    Toggle(isOn: $settings.liveText) {
                        Text("Live words in the pill")
                        Text("Shows the last few words while you talk")
                    }
                }

                Section("Text model") {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Smart cleanup, rewrites and voice edits")
                            Text(textModelStatus).font(.caption).foregroundColor(.secondary)
                        }
                        Spacer()
                        if textModel.state == .ready {
                            Button("Delete") { textModel.delete() }
                        } else if case .downloading = textModel.state {
                            ProgressView(value: textModel.progress ?? 0).frame(width: 90)
                            Button("Cancel") { textModel.cancel() }
                        } else {
                            Button("Download") { textModel.download() }
                        }
                    }
                    Toggle(isOn: $settings.smartCleanup) {
                        Text("Smart cleanup")
                        Text("Tidies what you dictate into other apps. It never rewrites it, and keeps the rules' text if it would change a word.")
                    }
                    .disabled(!textModel.hasModel)
                    Toggle(isOn: $settings.voiceEdits) {
                        Text("Voice edits")
                        Text("Select text in any app, hold the key and say what to change, like “make this friendlier”")
                    }
                    .disabled(!textModel.hasModel)
                }

                if showsLogin {
                    Section("General") {
                        Toggle("Open Nook when you log in", isOn: Binding(get: { loginOn }, set: { on in
                            do {
                                try LoginItem.set(on)
                                loginError = ""
                            } catch {
                                loginError = "Couldn't change that: \(error.localizedDescription). Moving Nook to Applications can help."
                            }
                            loginOn = LoginItem.isOn
                        }))
                        if !loginError.isEmpty { Text(loginError).font(.caption).foregroundColor(.red) }
                    }
                }

                Section("Speech model") {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Cohere Transcribe 2 Nano")
                            Text(model.state == .ready ? "\(model.modelSizeText) on disk, runs offline" : "Not downloaded")
                                .font(.caption).foregroundColor(.secondary)
                        }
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
            .scrollContentBackground(.hidden)
        }
        .onDisappear { if testing { toggleTest() } }
        // A headset was plugged in or turned on: show it without pressing Refresh.
        .onReceive(NotificationCenter.default.publisher(for: MicWatcher.changed)) { _ in mics = Mics.all() }
    }

    private var textModelStatus: String {
        switch textModel.state {
        case .missing: return "Trained MiniCPM5 1B, about 690 MB. Runs on this Mac and unloads when idle."
        case .downloading(let done, let total):
            return total > 0 ? "Downloading, \(Int(Double(done) / Double(total) * 100))%" + textLeft.text(done: done, total: total) : "Starting the download"
        case .ready: return "\(textModel.modelSizeText) on disk, round 7"
        case .failed(let why): return why
        }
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

/// A slim level meter for the mic test: green, then amber when loud.
private struct LevelBar: View {
    let level: Float
    var body: some View {
        GeometryReader { g in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.primary.opacity(0.08))
                Capsule()
                    .fill(level > 0.8 ? Color.orange : Color.green)
                    .frame(width: g.size.width * CGFloat(sqrt(max(0, min(1, level)))))
                    .animation(.linear(duration: 0.08), value: level)
            }
        }
        .frame(width: 180, height: 6)
    }
}
