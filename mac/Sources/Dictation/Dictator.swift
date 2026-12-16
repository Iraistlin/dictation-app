import AppKit
import DictationText

/// The dictation flow: key down, record, key up, transcribe, clean up, paste.
///
/// - Hold the key to talk, let go to finish.
/// - Double-tap it to talk hands-free, then tap it again to finish.
/// - Esc cancels. Pressing another key while holding it (Option+E) cancels too,
///   so normal Option shortcuts keep working.
final class Dictator: ObservableObject {
    enum Phase: Equatable {
        case idle
        case recording(handsFree: Bool)
        case working

        var isRecording: Bool {
            if case .recording = self { return true }
            return false
        }
    }

    @Published private(set) var phase: Phase = .idle {
        didSet {
            // Models are held while you dictate and let go 30 s after, so a long
            // dictation never loses its model halfway and an idle app stays small.
            if case .idle = phase {
                SpeechClient.shared.releaseSoon()
                TextClient.shared.releaseSoon()
            }
        }
    }
    /// The latest finished text, for the main window.
    @Published private(set) var lastText = ""
    @Published private(set) var lastDetails = ""
    /// The last few words heard so far, while recording (empty otherwise). For the pill.
    @Published private(set) var liveText = ""
    private var liveTimer: Timer?
    private var liveBusy = false
    private var liveRun = 0

    let pill = PillPanel()
    private let recorder = Recorder()
    private let hotkey = Hotkey()
    private let settings = AppSettings.shared

    private var pressedAt = Date.distantPast
    private var lastShortTapAt = Date.distantPast
    /// Where the text goes: the app that was in front when dictation started.
    private var targetApp: NSRunningApplication?
    /// When true the text goes into the main window instead of another app.
    private var intoWindow: ((String) -> Void)?
    /// Text that was selected in the front app when dictation started: what a
    /// voice edit ("make this friendlier") works on.
    private var selection: String?

    private let tapMax: TimeInterval = 0.3
    private let doubleTapGap: TimeInterval = 0.45
    private let minSeconds = 0.3

    static var lastRecordingURL: URL { ModelStore.supportDir.appendingPathComponent("last-recording.wav") }

    init() {
        recorder.onLevel = { [weak self] l in self?.pill.model.push(l) }
        // The mic went away mid-dictation (headset turned off): keep what was said.
        recorder.onLost = { [weak self] in self?.finish() }
        hotkey.onPress = { [weak self] in self?.keyDown() }
        hotkey.onRelease = { [weak self] in self?.keyUp() }
        hotkey.onChord = { [weak self] in self?.chord() }
        hotkey.onEscape = { [weak self] in self?.cancel(reason: nil) }
    }

    func startHotkey() {
        hotkey.start(settings.hotkey)
        pill.model.hotkeyName = settings.hotkey.shortLabel
    }

    func stopHotkey() { hotkey.stop() }

    // MARK: Key handling

    private func keyDown() {
        let now = Date()
        switch phase {
        case .idle:
            let handsFree = now.timeIntervalSince(lastShortTapAt) < doubleTapGap
            pressedAt = now
            begin(handsFree: handsFree)
        case .recording(handsFree: true):
            finish()
        case .recording(handsFree: false), .working:
            break
        }
    }

    private func keyUp() {
        guard case .recording(handsFree: false) = phase else { return }
        let held = Date().timeIntervalSince(pressedAt)
        if held < tapMax {
            // A quick tap: maybe the first half of a double-tap. Drop the scrap of audio.
            lastShortTapAt = Date()
            cancel(reason: nil)
        } else {
            finish()
        }
    }

    private func chord() {
        if case .recording(handsFree: false) = phase { cancel(reason: nil) }
    }

    // MARK: Public controls (menu bar and main window)

    /// Starts or finishes a dictation without the key, typing into the app in front.
    func toggleFromMenu() {
        switch phase {
        case .idle: begin(handsFree: true)
        case .recording: finish()
        case .working: break
        }
    }

    /// Dictates into the main window: `deliver` gets the finished text.
    func toggleIntoWindow(_ deliver: @escaping (String) -> Void) {
        switch phase {
        case .idle:
            begin(handsFree: true)
            intoWindow = deliver
        case .recording: finish()
        case .working: break
        }
    }

    func cancel(reason: String?) {
        guard case .recording = phase else { return }
        _ = recorder.stop()
        phase = .idle
        intoWindow = nil
        selection = nil
        stopLive()
        pill.model.resetLevels()
        if let r = reason { pill.show(.message(r, isError: true), autoHideAfter: 3) } else { pill.show(.hidden) }
    }

    // MARK: Flow

    private func begin(handsFree: Bool) {
        guard ModelStore.shared.hasModel else {
            let place = NotchSettings.shared.useNotch ? "on the Dictation tab" : "in the Dictation window"
            pill.show(.message("Download the speech model first, \(place)", isError: true), autoHideAfter: 4)
            (NSApp.delegate as? AppDelegate)?.showMainWindow()
            return
        }
        targetApp = NSWorkspace.shared.frontmostApplication
        intoWindow = nil
        selection = nil
        if let field = NookField.active {
            // A Nook text field has the keyboard: the words go there, not to the app in front.
            intoWindow = field
        } else if settings.voiceEdits, TextClient.shared.hasModel, let sel = Inserter.selectedText(), sel.count <= 6000 {
            selection = sel
        }
        do {
            try recorder.start(micUID: settings.micUID)
        } catch {
            pill.show(.message(error.localizedDescription, isError: true), autoHideAfter: 4)
            return
        }
        phase = .recording(handsFree: handsFree)
        pill.model.resetLevels()
        pill.model.micName = recorder.micName
        pill.model.hotkeyName = settings.hotkey.shortLabel
        pill.show(.listening(handsFree: handsFree))
        if settings.playSounds { NSSound(named: "Pop")?.play() }
        // Load the models while the user talks, and hold them until the dictation ends.
        SpeechClient.shared.preload(hold: true)
        // With one model at a time, the text model loads after you stop
        // talking, once the speech model has finished with the audio.
        if (settings.smartCleanup || selection != nil) && !settings.oneModelAtATime {
            TextClient.shared.warmUp(hold: true)
        }
        startLive()
    }

    // MARK: Live text

    private func startLive() {
        stopLive()
        guard settings.liveText else { return }
        liveTimer = Timer.scheduledTimer(withTimeInterval: 1.2, repeats: true) { [weak self] _ in self?.liveTick() }
    }

    private func stopLive() {
        liveTimer?.invalidate()
        liveTimer = nil
        liveRun += 1
        liveText = ""
        pill.model.liveText = ""
    }

    /// Transcribes the last few seconds on the engine's queue, one pass at a time,
    /// and only once the model is loaded, so it never delays loading or piles up.
    private func liveTick() {
        guard case .recording = phase, !liveBusy, SpeechClient.shared.isLoaded else { return }
        let pcm = recorder.snapshot(lastSeconds: 12)
        guard pcm.count >= 16_000 else { return }
        liveBusy = true
        let run = liveRun
        let words = settings.wordList
        let formatter = DictationFormatter(config: .init(voiceCommands: false, replacements: words.replacements,
                                                         names: words.hotwords))
        let engine = SpeechClient.shared
        let commandsOn = Features.settings.voiceCommands && deliver == nil
        engine.queue.async { [weak self] in
            let raw = (try? engine.transcribe(pcm, clean: true, hotwords: words.hotwords))?.text ?? ""
            let shown = LiveText.tail(formatter.format(raw), words: 10)
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.liveBusy = false
                guard run == self.liveRun, case .recording = self.phase else { return }
                self.liveText = shown
                self.pill.model.liveText = shown
            }
        }
    }

    private func finish() {
        guard case .recording = phase else { return }
        stopLive()
        let samples = recorder.stop()
        let peak = recorder.peakLevel
        let deliver = intoWindow
        intoWindow = nil
        pill.model.resetLevels()
        try? Wav.write(samples, to: Self.lastRecordingURL)

        let seconds = Double(samples.count) / 16_000
        if seconds < minSeconds {
            phase = .idle
            pill.show(.hidden)
            return
        }
        if peak < 0.003 {
            phase = .idle
            pill.show(.message("Heard nothing from \(recorder.micName). " + (NotchSettings.shared.useNotch
                ? "Pick another mic in Settings, under Dictation." : "Pick another mic under the menu bar icon > Microphone."),
                isError: true), autoHideAfter: 5)
            return
        }

        phase = .working
        pill.show(.working)
        if settings.playSounds { NSSound(named: "Tink")?.play() }

        let words = settings.wordList
        let clean = settings.cleanMode
        let formatter = DictationFormatter(config: .init(
            voiceCommands: settings.voiceCommands,
            replacements: words.replacements,
            names: words.hotwords))
        let smart = settings.smartCleanup
        let snippets = Snippets.parse(settings.snippets)
        // A voice edit only applies when typing into another app, not the Dictation window.
        let selected = deliver == nil ? selection : nil
        selection = nil
        let engine = SpeechClient.shared
        let commandsOn = Features.settings.voiceCommands && deliver == nil
        engine.queue.async { [weak self] in
            let outcome: Swift.Result<Engine.Result, Error> = Swift.Result {
                try engine.transcribe(samples, clean: clean, hotwords: words.hotwords)
            }
            // Rules first (voice commands, your word fixes), then the text model.
            // Cleanup only, in every app: rewrites stay in the Dictation window,
            // except a spoken edit of selected text ("make this friendlier").
            var cleaned: (text: String, note: String)?
            var editError: String?
            // "Next song", "open Obsidian": run it instead of typing it.
            if commandsOn, case .success(let r) = outcome, let command = NookCommand.match(r.text) {
                DispatchQueue.main.async { self?.run(command) }
                return
            }
            if case .success(let r) = outcome {
                let typed = formatter.format(r.text)
                if let expanded = snippets.expand(typed) {
                    cleaned = (expanded, "snippet")
                } else if let sel = selected, VoiceEdit.isRequest(typed) {
                    let started = Date()
                    do {
                        let edited = try TextClient.shared.queue.sync {
                            try TextClient.shared.run(.instruct, text: sel, request: typed,
                                               maxTokens: VoiceEdit.tokenBudget(for: sel))
                        }
                        let ms = Int(Date().timeIntervalSince(started) * 1000)
                        if edited.isEmpty { editError = "The edit came back empty, so your text is unchanged" }
                        else { cleaned = (edited, "voice edit \"\(typed)\" \(ms) ms") }
                    } catch {
                        editError = "Couldn't edit the selection: \(error.localizedDescription)"
                    }
                } else if smart {
                    cleaned = TextClient.shared.cleanup(typed)
                }
            }
            DispatchQueue.main.async {
                if let e = editError {
                    self?.phase = .idle
                    self?.pill.show(.message(e, isError: true), autoHideAfter: 4)
                    return
                }
                self?.deliver(outcome, formatter: formatter, cleaned: cleaned, into: deliver)
            }
        }
    }

    private func run(_ command: NookCommand) {
        phase = .idle
        pill.show(.hidden)
        command.run()
    }

    private func deliver(_ outcome: Swift.Result<Engine.Result, Error>,
                         formatter: DictationFormatter,
                         cleaned: (text: String, note: String)? = nil,
                         into window: ((String) -> Void)?) {
        phase = .idle
        switch outcome {
        case .failure(let error):
            pill.show(.message(error.localizedDescription, isError: true), autoHideAfter: 5)
        case .success(let r):
            let text = cleaned?.text ?? formatter.format(r.text)
            lastDetails = String(format: "%.1f s of audio in %.2f s%@", r.audioSeconds, Double(r.elapsedMs) / 1000,
                                 r.loadMs > 0 ? String(format: " (plus %.1f s to load the model)", Double(r.loadMs) / 1000) : "")
            if let note = cleaned?.note, !note.isEmpty { lastDetails += ", " + note }
            guard !text.isEmpty else {
                pill.show(.message("Didn't catch any words", isError: true), autoHideAfter: 3)
                return
            }
            lastText = text
            History.shared.add(HistoryEntry(date: Date(), text: text, raw: r.text,
                                            appName: window == nil ? targetApp?.localizedName : "Nook",
                                            audioSeconds: r.audioSeconds, elapsedMs: r.elapsedMs))
            if let window = window {
                window(text)
                pill.show(.hidden)
                return
            }
            paste(text)
        }
    }

    /// Waits for the dictation key to be let go, then pastes into the app that was in front.
    private func paste(_ text: String, attempt: Int = 0) {
        if hotkey.isDown && attempt < 50 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.03) { [weak self] in self?.paste(text, attempt: attempt + 1) }
            return
        }
        // If focus moved (for example to the Dictation window), bring the original app back first.
        if attempt < 100, let app = targetApp, !app.isTerminated,
           app.processIdentifier != NSWorkspace.shared.frontmostApplication?.processIdentifier {
            if attempt < 51 { app.activate(options: []) }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { [weak self] in self?.paste(text, attempt: max(attempt, 51) + 1) }
            return
        }
        let outcome = Inserter.insert(text, restoreClipboard: settings.restoreClipboard, smartSpacing: settings.smartSpacing)
        switch outcome {
        case .pasted:
            pill.show(.hidden)
        case .pastedAndCopied:
            pill.show(.message("Pasted, and it's on your clipboard too", isError: false), autoHideAfter: 2)
        case .copied:
            pill.show(.message("Copied. Turn on Accessibility for Nook to paste it for you.", isError: true), autoHideAfter: 4)
        }
    }
}

/// The Nook text field that has the keyboard, if any. While one does, the
/// dictation key types into it instead of pasting into the app in front
/// (the notch never becomes the front app, so a paste would land elsewhere).
enum NookField {
    private(set) static var active: ((String) -> Void)?
    private static var owner: String?

    static func focus(_ id: String, _ deliver: @escaping (String) -> Void) {
        owner = id
        active = deliver
    }

    static func blur(_ id: String) {
        guard owner == id else { return }
        owner = nil
        active = nil
    }

    /// Adds dictated words to what's already typed, with one space between.
    static func join(_ old: String, _ said: String) -> String {
        let trimmed = old.trimmingCharacters(in: .whitespaces)
        return trimmed.isEmpty ? said : trimmed + " " + said
    }
}
