import AppKit
import SwiftUI

/// Type a line, press Return, and it lands in Obsidian or Apple Notes.
struct CaptureWidget: View {
    @ObservedObject var settings = WidgetSettings.shared
    @EnvironmentObject var dictator: Dictator
    @FocusState private var typing: Bool
    @State private var draft = ""
    @State private var saved = false
    @State private var error: String?

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                WidgetHeader(icon: "square.and.pencil", text: "Capture") {
                    Picker("", selection: $settings.capture) {
                        ForEach(WidgetSettings.CaptureTarget.allCases) { Text($0.title).tag($0) }
                    }
                    .labelsHidden()
                    .pickerStyle(.menu)
                    .controlSize(.mini)
                    .fixedSize()
                }
                Spacer(minLength: 0)
                if settings.capture == .obsidian && settings.obsidianFolder == nil {
                    Text("Pick your Obsidian vault once").font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
                    Button("Choose vault…") { Capture.chooseVault() }
                        .buttonStyle(.borderedProminent).controlSize(.small)
                } else {
                    TextField("A thought, a link, a to-do…", text: $draft, axis: .vertical)
                        .textFieldStyle(.plain)
                        .font(.system(size: 13))
                        .lineLimit(2...3)
                        .padding(8)
                        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(NotchStyle.row))
                        .focused($typing)
                        .onSubmit(send)
                        .onChange(of: typing) { on in
                            if on {
                                NookField.focus("capture") { said in draft = NookField.join(draft, said) }
                            } else {
                                NookField.blur("capture")
                            }
                        }
                        .onDisappear { NookField.blur("capture") }
                    HStack {
                        Text(status).font(.system(size: 11, weight: .medium))
                            .foregroundColor(error == nil ? (saved ? NotchStyle.green : NotchStyle.secondary) : NotchStyle.amber)
                            .lineLimit(1)
                        Spacer(minLength: 4)
                        Button {
                            dictator.toggleIntoWindow { said in draft = NookField.join(draft, said) }
                        } label: {
                            Image(systemName: dictator.phase.isRecording ? "stop.fill" : "mic.fill")
                                .font(.system(size: 11, weight: .semibold))
                                .frame(width: 24, height: 24)
                                .background(Circle().fill(dictator.phase.isRecording ? Color.red.opacity(0.8) : NotchStyle.row))
                                .contentShape(Circle())
                        }
                        .buttonStyle(.plain)
                        .help("Say it instead. The dictation key works here too while you're typing.")
                        Button("Save", action: send)
                            .buttonStyle(.borderedProminent).controlSize(.small)
                            .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                }
            }
        }
    }

    private var status: String {
        if let e = error { return e }
        if saved { return "Saved to \(settings.capture.title)" }
        return settings.capture == .obsidian ? "Goes to Nook Inbox.md" : "Makes a new note"
    }

    private func send() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        Capture.save(text, to: settings.capture) { problem in
            error = problem
            if problem == nil {
                draft = ""
                saved = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { saved = false }
            }
        }
    }
}

enum Capture {
    /// Asks for the vault folder. Nook isn't sandboxed, so the path is enough.
    static func chooseVault() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        panel.prompt = "Use this vault"
        panel.message = "Choose your Obsidian vault, or a folder inside it. Captures go to Nook Inbox.md there."
        NSApp.activate(ignoringOtherApps: true)
        if panel.runModal() == .OK, let url = panel.url {
            WidgetSettings.shared.obsidianFolder = url.path
        }
    }

    /// Saves one capture. `done` gets nil, or a short reason it didn't save.
    static func save(_ text: String, to target: WidgetSettings.CaptureTarget, done: @escaping (String?) -> Void) {
        switch target {
        case .obsidian: done(appendToInbox(text))
        case .appleNotes: newNote(text, done: done)
        }
    }

    private static func appendToInbox(_ text: String) -> String? {
        guard let folder = WidgetSettings.shared.obsidianFolder else { return "Pick a vault first" }
        let url = URL(fileURLWithPath: folder).appendingPathComponent("Nook Inbox.md")
        let stamp = DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)
        let line = "- \(stamp) \(text.replacingOccurrences(of: "\n", with: " "))\n"
        do {
            if let h = try? FileHandle(forWritingTo: url) {
                defer { try? h.close() }
                try h.seekToEnd()
                try h.write(contentsOf: Data(line.utf8))
            } else {
                try Data(("# Nook Inbox\n\n" + line).utf8).write(to: url, options: .atomic)
            }
            return nil
        } catch {
            return "Couldn't write to the vault"
        }
    }

    /// The text goes in as an argument, never inside the script, so nothing in it can run.
    private static func newNote(_ text: String, done: @escaping (String?) -> Void) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
        p.arguments = ["-e", "on run argv",
                       "-e", "tell application \"Notes\" to make new note with properties {body:(item 1 of argv)}",
                       "-e", "end run", text]
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        p.terminationHandler = { proc in
            DispatchQueue.main.async { done(proc.terminationStatus == 0 ? nil : "Notes said no. Check Automation in Privacy.") }
        }
        do { try p.run() } catch { done("Couldn't reach Notes") }
    }
}
