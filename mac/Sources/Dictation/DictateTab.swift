import AVFoundation
import DictationText
import SwiftUI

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
    /// The rewrite used last, which the Rewrite button repeats in one click.
    @AppStorage("lastRewrite") private var lastRewrite = LLM.Task.keypoints.rawValue
    private var usualRewrite: LLM.Task { LLM.Task(rawValue: lastRewrite) ?? .keypoints }

    var recording: Bool { if case .recording = dictator.phase { return true }; return false }

    private var keySymbol: String { PillView.keySymbol(settings.hotkey.shortLabel) }
    private var wordCount: Int { text.split(whereSeparator: { $0.isWhitespace }).count }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // The tips under the title already say how it works, so no subtitle.
            PageHeader("Dictate", "")

            // How it works, at a glance.
            HStack(spacing: 12) {
                Tip(keys: [keySymbol], title: "Hold to talk", detail: "Let go to paste")
                Tip(keys: [keySymbol, keySymbol], title: "Hands-free", detail: "Double-tap to start")
                Tip(keys: ["esc"], title: "Cancel", detail: "Nothing is pasted")
            }
            .padding(.horizontal, DS.page)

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

            // Actions. Labels drop to icons when the window is narrow.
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
                .padding(.bottom, 16)
            }
        }
        .onChange(of: text) { new in
            guard !dictated.isEmpty, new != dictated, new.count < 6000 else { return }
            suggestions = Array(settings.wordSuggestions(original: dictated, edited: new).prefix(4))
        }
    }

    private func actionRow(compact: Bool) -> some View {
        HStack(spacing: 12) {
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
                    .font(.system(size: 14, weight: .semibold))
                    .lineLimit(1)
                    .fixedSize()
                    .frame(minWidth: 132)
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
        .padding(16)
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
        TextClient.shared.queue.async {
            let result = Swift.Result { try TextClient.shared.rewrite(task, text: source, request: request) }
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
        HStack(spacing: 12) {
            HStack(spacing: 3) { ForEach(keys.indices, id: \.self) { KeyCap(label: keys[$0]) } }
            VStack(alignment: .leading, spacing: 1) {
                Text(title).font(.system(size: 12.5, weight: .semibold))
                Text(detail).font(.caption).foregroundColor(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(Color.primary.opacity(0.045)))
    }
}
