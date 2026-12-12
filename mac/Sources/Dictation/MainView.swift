import AVFoundation
import SwiftUI

/// The Dictation window: a sidebar on the left, the chosen page on the right,
/// like System Settings. Setup steps show above every page until they're done.
struct MainView: View {
    enum Page: String, CaseIterable, Identifiable {
        case dictate = "Dictate"
        case history = "History"
        case words = "Your words"
        case settings = "Settings"
        var id: String { rawValue }
        var icon: String {
            switch self {
            case .dictate: return "mic"
            case .history: return "clock.arrow.circlepath"
            case .words: return "character.book.closed"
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
                switch page ?? .dictate {
                case .dictate: DictateTab(text: draft)
                case .history: HistoryTab()
                case .words: WordsTab()
                case .settings: SettingsTab()
                }
            }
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
                Text(title).font(.system(size: 24, weight: .bold))
                Text(subtitle).font(.callout).foregroundColor(.secondary)
            }
            Spacer()
            trailing()
        }
        .padding(.horizontal, 28)
        .padding(.top, 22)
        .padding(.bottom, 14)
    }
}

/// A rounded panel the content sits on.
struct Panel<Content: View>: View {
    @ViewBuilder var content: () -> Content
    var body: some View {
        content()
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color(nsColor: .textBackgroundColor))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .strokeBorder(Color(nsColor: .separatorColor), lineWidth: 0.5)
            )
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

// MARK: - Setup

/// Shows only what's still missing: the model, the mic permission, Accessibility.
struct SetupCard: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State private var mic = Permissions.micStatus
    @State private var trusted = Inserter.hasAccessibility
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    /// For pictures of the app: leaves the card out.
    static var hideForPreview = false

    var allSet: Bool { Self.hideForPreview || (model.state == .ready && mic == .authorized && trusted) }

    private var doneCount: Int { [model.state == .ready, mic == .authorized, trusted].filter { $0 }.count }

    var body: some View {
        Group {
            if !allSet {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Finish setting up").font(.headline)
                        Spacer()
                        Text("\(doneCount) of 3 done").font(.caption).foregroundColor(.secondary)
                    }
                    StepRow(done: model.state == .ready,
                            title: "Download the speech model",
                            detail: modelDetail,
                            progress: downloadFraction) {
                        switch model.state {
                        case .downloading: Button("Cancel") { model.cancel() }
                        case .ready: EmptyView()
                        default: Button("Download") { model.download() }.keyboardShortcut(.defaultAction)
                        }
                    }
                    Divider()
                    StepRow(done: mic == .authorized,
                            title: "Allow the microphone",
                            detail: "So it can hear you. Recordings stay on this Mac.") {
                        if mic == .notDetermined {
                            Button("Allow") { Permissions.requestMic { _ in mic = Permissions.micStatus } }
                        } else if mic != .authorized {
                            Button("Open Settings") { Permissions.openMicSettings() }
                        }
                    }
                    Divider()
                    StepRow(done: trusted,
                            title: "Turn on Accessibility for Dictation",
                            detail: "So it can see the \(settings.hotkey.shortLabel) key and paste into other apps.") {
                        if !trusted { Button("Open Settings") { Permissions.openAccessibilitySettings() } }
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color.accentColor.opacity(0.08))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous).strokeBorder(Color.accentColor.opacity(0.25), lineWidth: 0.5)
                )
                .padding([.horizontal, .top], 20)
            }
        }
        .onReceive(timer) { _ in
            mic = Permissions.micStatus
            trusted = Inserter.hasAccessibility
            if allSet && !settings.setupDone && !Self.hideForPreview { settings.setupDone = true }
        }
    }

    private var downloadFraction: Double? {
        if case .downloading(let done, let total) = model.state, total > 0 { return Double(done) / Double(total) }
        return nil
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
    var progress: Double? = nil
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: done ? "checkmark.circle.fill" : "circle")
                .foregroundColor(done ? .green : .secondary)
                .font(.system(size: 18))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).fontWeight(.medium).strikethrough(done, color: .secondary)
                    .foregroundColor(done ? .secondary : .primary)
                Text(detail).font(.caption).foregroundColor(.secondary)
                if let p = progress {
                    ProgressView(value: p).progressViewStyle(.linear).frame(maxWidth: 260)
                }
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
    @State var text = ""
    @State private var player: AVAudioPlayer?
    @State private var copied = false

    var recording: Bool { if case .recording = dictator.phase { return true }; return false }

    private var keySymbol: String { PillView.keySymbol(settings.hotkey.shortLabel) }
    private var wordCount: Int { text.split(whereSeparator: { $0.isWhitespace }).count }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Dictate", "Talk in any app. The text lands where your cursor is.")

            // How it works, at a glance.
            HStack(spacing: 10) {
                Tip(keys: [keySymbol], title: "Hold to talk", detail: "Let go to paste")
                Tip(keys: [keySymbol, keySymbol], title: "Hands-free", detail: "Double-tap, then tap to finish")
                Tip(keys: ["esc"], title: "Cancel", detail: "Nothing is pasted")
            }
            .padding(.horizontal, 28)

            HStack(spacing: 6) {
                Text("You can say").font(.caption).foregroundColor(.secondary)
                ForEach(["new line", "new paragraph", "period", "comma", "scratch that"], id: \.self) { Token(text: $0) }
            }
            .padding(.horizontal, 28)
            .padding(.top, 12)
            .padding(.bottom, 16)

            Panel {
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $text)
                        .font(.system(size: 15))
                        .lineSpacing(3)
                        .scrollContentBackground(.hidden)
                        .padding(12)
                    if text.isEmpty {
                        Text("Press Dictate here and talk, or type. In other apps, what you say goes straight to your cursor.")
                            .font(.system(size: 15))
                            .foregroundColor(Color(nsColor: .placeholderTextColor))
                            .padding(.horizontal, 17)
                            .padding(.vertical, 12)
                            .allowsHitTesting(false)
                    }
                }
            }
            .padding(.horizontal, 28)

            // Actions.
            HStack(spacing: 10) {
                Button(action: {
                    dictator.toggleIntoWindow { t in text = text.isEmpty ? t : text + "\n" + t }
                }) {
                    Label(recording ? "Stop" : (dictator.phase == .working ? "Writing…" : "Dictate here"),
                          systemImage: recording ? "stop.fill" : "mic.fill")
                        .frame(minWidth: 118)
                }
                .buttonStyle(.borderedProminent)
                .tint(recording ? .red : .accentColor)
                .controlSize(.large)
                .disabled(dictator.phase == .working)

                Button {
                    Inserter.setClipboard(text, transient: false)
                    copied = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) { copied = false }
                } label: {
                    Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
                }
                .controlSize(.large)
                .disabled(text.isEmpty)

                Button { text = "" } label: { Label("Clear", systemImage: "xmark") }
                    .controlSize(.large)
                    .disabled(text.isEmpty)

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    if !text.isEmpty {
                        Text(wordCount == 1 ? "1 word" : "\(wordCount) words").font(.caption).foregroundColor(.secondary)
                    }
                    if !dictator.lastDetails.isEmpty {
                        Text(dictator.lastDetails).font(.caption2).foregroundColor(.secondary)
                    }
                }

                Button { play() } label: { Image(systemName: "play.fill") }
                    .help("Play the last recording")
                    .controlSize(.large)
                    .disabled(!FileManager.default.fileExists(atPath: Dictator.lastRecordingURL.path))
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 16)
        }
    }

    private func play() {
        player = try? AVAudioPlayer(contentsOf: Dictator.lastRecordingURL)
        player?.play()
    }
}

/// One way to use the key, with the key drawn.
private struct Tip: View {
    let keys: [String]
    let title: String
    let detail: String
    var body: some View {
        HStack(spacing: 10) {
            HStack(spacing: 3) { ForEach(keys.indices, id: \.self) { KeyCap(label: keys[$0]) } }
            VStack(alignment: .leading, spacing: 1) {
                Text(title).font(.system(size: 12.5, weight: .semibold))
                Text(detail).font(.caption).foregroundColor(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(Color.primary.opacity(0.045)))
    }
}

// MARK: - History

struct HistoryTab: View {
    @EnvironmentObject var history: History
    @State private var copied: UUID?
    @State private var query = ""
    @State private var confirmClear = false

    private static let time: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .none
        f.timeStyle = .short
        return f
    }()

    private static let day: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "EEEE, MMM d"
        return f
    }()

    private var filtered: [HistoryEntry] {
        let q = query.trimmingCharacters(in: .whitespaces).lowercased()
        return q.isEmpty ? history.entries : history.entries.filter { $0.text.lowercased().contains(q) }
    }

    /// Entries grouped by day, newest first.
    private var groups: [(String, [HistoryEntry])] {
        let cal = Calendar.current
        var out: [(String, [HistoryEntry])] = []
        for e in filtered {
            let label = cal.isDateInToday(e.date) ? "Today"
                : cal.isDateInYesterday(e.date) ? "Yesterday" : Self.day.string(from: e.date)
            if out.last?.0 == label { out[out.count - 1].1.append(e) } else { out.append((label, [e])) }
        }
        return out
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("History", "Everything you've dictated, kept on this Mac only.") {
                if !history.entries.isEmpty {
                    Button("Clear History…") { confirmClear = true }
                }
            }

            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass").foregroundColor(.secondary)
                TextField("Search", text: $query).textFieldStyle(.plain)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(RoundedRectangle(cornerRadius: 8).fill(Color.primary.opacity(0.06)))
            .padding(.horizontal, 28)
            .padding(.bottom, 10)

            if filtered.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: history.entries.isEmpty ? "waveform" : "magnifyingglass")
                        .font(.system(size: 28)).foregroundColor(.secondary)
                    Text(history.entries.isEmpty ? "Your dictations will show up here." : "No matches")
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8, pinnedViews: []) {
                        ForEach(groups, id: \.0) { group in
                            Text(group.0)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(.secondary)
                                .padding(.top, 10)
                                .padding(.leading, 4)
                            ForEach(group.1) { e in
                                HistoryRow(entry: e, copied: copied == e.id,
                                           time: Self.time.string(from: e.date),
                                           onCopy: {
                                               Inserter.setClipboard(e.text, transient: false)
                                               copied = e.id
                                           },
                                           onDelete: { history.remove(e.id) })
                            }
                        }
                    }
                    .padding(.horizontal, 28)
                    .padding(.bottom, 20)
                }
            }
        }
        .confirmationDialog("Delete all \(history.entries.count) dictations?", isPresented: $confirmClear) {
            Button("Delete All", role: .destructive) { history.clear() }
        } message: {
            Text("This can't be undone.")
        }
    }
}

private struct HistoryRow: View {
    let entry: HistoryEntry
    let copied: Bool
    let time: String
    let onCopy: () -> Void
    let onDelete: () -> Void
    @State private var hover = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(entry.text)
                .font(.system(size: 13.5))
                .lineSpacing(2)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
            HStack(spacing: 6) {
                Text(meta).font(.caption).foregroundColor(.secondary)
                Spacer()
                Button(action: onCopy) {
                    Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
                }
                .buttonStyle(.borderless)
                .font(.caption)
                Button(action: onDelete) { Image(systemName: "trash") }
                    .buttonStyle(.borderless)
                    .help("Delete")
            }
            .opacity(hover || copied ? 1 : 0.55)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(nsColor: .textBackgroundColor))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color(nsColor: .separatorColor), lineWidth: 0.5)
        )
        .onHover { hover = $0 }
    }

    private var meta: String {
        let words = entry.text.split(whereSeparator: { $0.isWhitespace }).count
        var parts = [time]
        if let app = entry.appName { parts.append(app) }
        parts.append(words == 1 ? "1 word" : "\(words) words")
        return parts.joined(separator: " · ")
    }
}

// MARK: - Words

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
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Settings", "How dictation listens, cleans up and pastes.")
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
                        Text("\"New line\", \"period\", \"scratch that\" and more")
                    }
                    Toggle(isOn: $settings.cleanMode) {
                        Text("Clean mode")
                        Text("Drops ums, ahs and repeated words")
                    }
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
