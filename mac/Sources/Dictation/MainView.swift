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
                // A new page slides up a few points while it fades in.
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
                // Big header: tight letter spacing (about -2%) and line height.
                Text(title).font(.system(size: 24, weight: .bold)).tracking(-0.5)
                Text(subtitle).font(.callout).foregroundColor(.secondary)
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
    /// True while the field inside has keyboard focus: draws the focus ring.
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

// MARK: - Setup

/// Shows only what's still missing: the model, the mic permission, Accessibility.
struct SetupCard: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State private var mic = Permissions.micStatus
    @State private var trusted = Inserter.hasAccessibility
    @State private var timeLeft = TimeLeft()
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
                .padding(.horizontal, DS.page)
                .padding(.top, 20)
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
        case .missing: return "Cohere Transcribe 2 Nano, about 500 MB. Once, then it works offline and your voice stays on this Mac."
        case .downloading(let done, let total):
            let d = ByteCountFormatter.string(fromByteCount: done, countStyle: .file)
            if total > 0 {
                let t = ByteCountFormatter.string(fromByteCount: total, countStyle: .file)
                return "Downloading \(d) of \(t)" + timeLeft.text(done: done, total: total)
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
    @ObservedObject private var textModel = ModelStore.text
    /// The rewrite running now, if any.
    @State private var rewriting: LLM.Task?
    /// The text before the last rewrite, for Undo.
    @State private var beforeRewrite: String?
    @State private var note = ""
    @State private var asking = false
    @State private var request = ""
    /// What dictation wrote, so the user's own fixes can teach "Your words".
    @State private var dictated = ""
    @State private var suggestions: [WordLearner.Suggestion] = []
    @FocusState private var editorFocused: Bool
    /// The rewrite used last, so one click repeats it.
    @AppStorage("lastRewrite") private var lastRewrite = LLM.Task.keypoints.rawValue
    private var usualRewrite: LLM.Task { LLM.Task(rawValue: lastRewrite) ?? .keypoints }

    var recording: Bool { if case .recording = dictator.phase { return true }; return false }

    private var keySymbol: String { PillView.keySymbol(settings.hotkey.shortLabel) }
    private var wordCount: Int { text.split(whereSeparator: { $0.isWhitespace }).count }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Dictate", "Talk in any app. The text lands where your cursor is.")

            // How it works, at a glance.
            HStack(spacing: 10) {
                Tip(keys: [keySymbol], title: "Hold to talk", detail: "Let go to paste")
                Tip(keys: [keySymbol, keySymbol], title: "Hands-free", detail: "Double-tap to start")
                Tip(keys: ["esc"], title: "Cancel", detail: "Nothing is pasted")
            }
            .padding(.horizontal, DS.page)

            // Wraps onto a second line in a narrow window instead of running off the side.
            FlowLayout(spacing: 6, lineSpacing: 6) {
                Text("You can say").font(.caption).foregroundColor(.secondary)
                ForEach(["new line", "new paragraph", "period", "comma", "scratch that"], id: \.self) { Token(text: $0) }
            }
            .padding(.horizontal, DS.page)
            .padding(.top, 12)
            .padding(.bottom, 16)

            Panel(focused: editorFocused) {
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $text)
                        .focused($editorFocused)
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
            .padding(.horizontal, DS.page)

            // Actions. Labels never wrap: when the window is narrow, the
            // secondary buttons drop their titles and keep their icons.
            ViewThatFits(in: .horizontal) {
                actionRow(compact: false)
                actionRow(compact: true)
            }
            .popover(isPresented: $asking, arrowEdge: .bottom) { askBox }
            .padding(.horizontal, DS.page)
            .padding(.top, 16)
            .padding(.bottom, notesShown ? 6 : 16)

            if notesShown {
                VStack(alignment: .leading, spacing: 6) {
                    if !note.isEmpty {
                        Label(note, systemImage: "exclamationmark.circle")
                            .font(.caption).foregroundColor(.orange)
                    }
                    if !text.isEmpty && !textModel.hasModel && textModel.progress == nil {
                        Text("Rewrites need the text model. Download it in Settings (about 690 MB).")
                            .font(.caption).foregroundColor(.secondary)
                    }
                    if !suggestions.isEmpty {
                        FlowLayout(spacing: 6, lineSpacing: 6) {
                            Text("Add to Your words:").font(.caption).foregroundColor(.secondary)
                            ForEach(suggestions.indices, id: \.self) { i in
                                Button(suggestions[i].entry) {
                                    settings.addWords([suggestions[i]])
                                    suggestions.remove(at: i)
                                }
                                .controlSize(.small)
                            }
                        }
                    }
                }
                .padding(.horizontal, DS.page)
                .padding(.bottom, 14)
            }
        }
        .onChange(of: text) { new in
            guard !dictated.isEmpty, new != dictated, new.count < 6000 else { return }
            suggestions = Array(settings.wordSuggestions(original: dictated, edited: new).prefix(4))
        }
    }

    private func actionRow(compact: Bool) -> some View {
        HStack(spacing: 10) {
            Button(action: {
                dictator.toggleIntoWindow { t in
                    text = text.isEmpty ? t : text + "\n" + t
                    dictated = text
                    suggestions = []
                    beforeRewrite = nil
                    note = ""
                }
            }) {
                Label(recording ? "Stop" : (dictator.phase == .working ? "Writing…" : "Dictate here"),
                      systemImage: recording ? "stop.fill" : "mic.fill")
                    .lineLimit(1)
                    .fixedSize()
                    .frame(minWidth: 118)
            }
            .buttonStyle(.borderedProminent)
            .tint(recording ? .red : .accentColor)
            .controlSize(.large)
            // The main action casts a shadow in its own color.
            .shadow(color: DS.shadow(recording ? .red : .accentColor), radius: 10, y: 3)
            .hoverGrow(1.03)
            .disabled(dictator.phase == .working)

            Group {
                Button {
                    Inserter.setClipboard(text, transient: false)
                    copied = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) { copied = false }
                } label: {
                    Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
                }
                .help("Copy the text")
                .disabled(text.isEmpty)

                Button {
                    text = ""
                    dictated = ""
                    suggestions = []
                    beforeRewrite = nil
                    note = ""
                } label: { Label("Clear", systemImage: "xmark") }
                    .help("Clear the text")
                    .disabled(text.isEmpty)

                // Clicking repeats the rewrite used last; the arrow opens the others.
                Menu {
                    ForEach(LLM.Task.rewrites, id: \.self) { t in
                        Button { rewrite(t) } label: { Label(t.label, systemImage: t.symbol) }
                    }
                    Divider()
                    Button { asking = true } label: { Label("Ask for an edit…", systemImage: "text.bubble") }
                } label: {
                    Label(rewriting == nil ? usualRewrite.label : "Rewriting…", systemImage: "wand.and.stars")
                } primaryAction: {
                    rewrite(usualRewrite)
                }
                .fixedSize()
                .disabled(text.isEmpty || rewriting != nil || !textModel.hasModel)
                .help(textModel.hasModel ? "Rewrite the text on this Mac with the text model"
                                         : "Download the text model in Settings first")

                if beforeRewrite != nil {
                    Button {
                        if let b = beforeRewrite { text = b }
                        beforeRewrite = nil
                        note = ""
                    } label: { Label("Undo", systemImage: "arrow.uturn.backward") }
                        .help("Undo the rewrite")
                }
            }
            .labelStyle(AdaptiveLabelStyle(iconOnly: compact))
            .controlSize(.large)

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 2) {
                if !text.isEmpty {
                    Text(wordCount == 1 ? "1 word" : "\(wordCount) words").font(.caption).foregroundColor(.secondary)
                }
                if !compact && !dictator.lastDetails.isEmpty {
                    Text(dictator.lastDetails).font(.caption).foregroundColor(.secondary)
                }
            }
            .lineLimit(1)
            .fixedSize()

            Button { play() } label: { Image(systemName: "play.fill") }
                .help("Play the last recording")
                .controlSize(.large)
                .hoverGrow(1.1)
                .disabled(!FileManager.default.fileExists(atPath: Dictator.lastRecordingURL.path))
        }
    }

    private var notesShown: Bool {
        !note.isEmpty || !suggestions.isEmpty || (!text.isEmpty && !textModel.hasModel && textModel.progress == nil)
    }

    private var askBox: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("What should change?").font(.headline)
            TextField("Like: turn this into a thank-you note", text: $request)
                .textFieldStyle(.roundedBorder)
                .frame(width: 320)
                .onSubmit { ask() }
            HStack {
                Spacer()
                Button("Cancel") { asking = false }
                Button("Rewrite") { ask() }
                    .keyboardShortcut(.defaultAction)
                    .disabled(request.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding(14)
    }

    private func ask() {
        let r = request.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !r.isEmpty else { return }
        asking = false
        rewrite(.instruct, request: r)
    }

    /// Runs one rewrite on the text model's queue and swaps the text in, with Undo.
    private func rewrite(_ task: LLM.Task, request: String? = nil) {
        let source = text
        guard !source.isEmpty, rewriting == nil else { return }
        rewriting = task
        if LLM.Task.rewrites.contains(task) { lastRewrite = task.rawValue }
        note = ""
        LLM.shared.queue.async {
            let result = Swift.Result { try LLM.shared.rewrite(task, text: source, request: request) }
            DispatchQueue.main.async {
                rewriting = nil
                switch result {
                case .success(let out) where !out.isEmpty:
                    beforeRewrite = source
                    text = out
                    dictated = ""
                    suggestions = []
                    let missing = RewriteCheck.missingNumbers(source: source, output: out)
                    if !missing.isEmpty {
                        note = "Not in the new version: \(missing.joined(separator: ", ")). Check it, or Undo."
                    }
                case .success:
                    note = "The text model gave back nothing. Try again."
                case .failure(let error):
                    note = error.localizedDescription
                }
            }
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
    @FocusState private var searchFocused: Bool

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

    private var filtered: [HistoryEntry] { history.search(query) }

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

            if !history.entries.isEmpty {
                StatsRow(stats: history.stats)
                    .padding(.horizontal, DS.page)
                    .padding(.bottom, 12)
            }

            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass").foregroundColor(.secondary)
                TextField("Search", text: $query).textFieldStyle(.plain).focused($searchFocused)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(RoundedRectangle(cornerRadius: 8).fill(Color.primary.opacity(0.06)))
            .focusRing(searchFocused, radius: 8)
            .padding(.horizontal, DS.page)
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
                            ForEach(group.1) { e in
                                HistoryRow(entry: e, copied: copied == e.id, query: query,
                                           time: Self.time.string(from: e.date),
                                           onCopy: {
                                               Inserter.setClipboard(e.text, transient: false)
                                               copied = e.id
                                           },
                                           onDelete: { history.remove(e.id) })
                            }
                        }
                    }
                    .padding(.horizontal, DS.page)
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
    var query = ""
    let time: String
    let onCopy: () -> Void
    let onDelete: () -> Void
    @State private var hover = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HangingQuote(mark: split.mark, rest: Text(highlighted(split.rest)))
                .font(.system(size: 13.5))
                .lineSpacing(2)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
            HStack(spacing: 6) {
                Text(meta).font(.caption).foregroundColor(.secondary)
                Spacer()
                // Only the buttons quiet down until you point at the row;
                // the time and word count stay fully readable.
                HStack(spacing: 6) {
                    Button(action: onCopy) {
                        Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
                    }
                    .buttonStyle(.borderless)
                    .font(.caption)
                    Button(action: onDelete) { Image(systemName: "trash") }
                        .buttonStyle(.borderless)
                        .help("Delete")
                }
                .opacity(hover || copied ? 1 : 0.7)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: DS.rowRadius, style: .continuous)
                .fill(Color(nsColor: .textBackgroundColor))
        )
        // A distinct hover state: a soft tint and a stronger edge.
        .background(
            RoundedRectangle(cornerRadius: DS.rowRadius, style: .continuous)
                .fill(Color.accentColor.opacity(hover ? 0.05 : 0))
        )
        .overlay(
            RoundedRectangle(cornerRadius: DS.rowRadius, style: .continuous)
                .strokeBorder(hover ? Color.accentColor.opacity(0.35) : Color(nsColor: .separatorColor), lineWidth: hover ? 1 : 0.5)
        )
        .animation(.easeOut(duration: 0.15), value: hover)
        .onHover { hover = $0 }
    }

    private var split: (mark: String?, rest: String) { DS.hangingSplit(entry.text) }

    /// Marks each match of the search so it stands out.
    private func highlighted(_ s: String) -> AttributedString {
        var a = AttributedString(s)
        let q = query.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return a }
        var from = a.startIndex
        while from < a.endIndex, let r = a[from...].range(of: q, options: .caseInsensitive) {
            a[r][AttributeScopes.SwiftUIAttributes.BackgroundColorAttribute.self] = Color.accentColor.opacity(0.3)
            from = r.upperBound
        }
        return a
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
            .padding(.bottom, 14)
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

/// Four numbers about your dictation, over the whole history.
private struct StatsRow: View {
    let stats: HistoryTools.Stats

    var body: some View {
        HStack(spacing: 10) {
            tile("\(stats.words)", "words dictated")
            tile(stats.minutesSaved >= 60 ? String(format: "%.1f h", Double(stats.minutesSaved) / 60) : "\(stats.minutesSaved) min",
                 "saved vs typing")
            tile(stats.wordsPerMinute > 0 ? "\(stats.wordsPerMinute)" : "–", "words a minute")
            tile("\(stats.streakDays)", stats.streakDays == 1 ? "day in a row" : "days in a row")
        }
    }

    private func tile(_ value: String, _ label: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value).font(.system(size: 20, weight: .semibold).monospacedDigit())
            Text(label).font(.caption).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: DS.rowRadius).fill(Color.primary.opacity(0.05)))
    }
}

struct SnippetsTab: View {
    @EnvironmentObject var settings: AppSettings
    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Snippets", "Say a short cue, and it types the longer text for you.")
            VStack(alignment: .leading, spacing: 6) {
                FlowLayout(spacing: 6, lineSpacing: 6) {
                    Text("One per line: the cue, =, then the text.")
                    Token(text: "my address = 12 Main St, Springfield")
                }
                Text("Say the cue on its own, or \u{201C}insert\u{201D} and the cue in the middle of a sentence. Write \\n for a new line.")
            }
            .font(.callout)
            .foregroundColor(.secondary)
            .padding(.horizontal, DS.page)
            .padding(.bottom, 14)
            Panel(focused: focused) {
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $settings.snippets)
                        .focused($focused)
                        .font(DS.mono(size: 14))
                        .lineSpacing(3)
                        .scrollContentBackground(.hidden)
                        .padding(12)
                    if settings.snippets.isEmpty {
                        Text("my address = 12 Main St, Springfield\nsign off = Thanks,\\nZach\nzoom link = https://zoom.us/j/123")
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
    @ObservedObject private var textModel = ModelStore.text
    @State private var textLeft = TimeLeft()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("Settings", "How dictation listens, cleans up and pastes.")
            Form {
                Section("Dictation key") {
                    Picker("Key", selection: $settings.hotkey) {
                        ForEach(HotkeyChoice.allCases) { Text($0.label).tag($0) }
                    }
                    if settings.hotkey == .fn {
                        Text("If pressing Fn opens the emoji picker, set System Settings > Keyboard > \u{201C}Press 🌐 key to\u{201D} to Do Nothing.")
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
                        Text("Say \u{201C}new line\u{201D}, \u{201C}period\u{201D}, \u{201C}scratch that\u{201D} and more")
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
                        Text("Select text in any app, hold the key and say what to change, like \u{201C}make this friendlier\u{201D}")
                    }
                    .disabled(!textModel.hasModel)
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

    private var textModelStatus: String {
        switch textModel.state {
        case .missing: return "Trained MiniCPM5 1B, about 690 MB. Runs on this Mac and unloads when idle."
        case .downloading(let done, let total):
            return total > 0 ? "Downloading, \(Int(Double(done) / Double(total) * 100))%" + textLeft.text(done: done, total: total)
                             : "Starting the download"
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
