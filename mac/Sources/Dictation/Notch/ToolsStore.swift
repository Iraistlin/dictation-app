import AppKit
import Combine
import Foundation

/// A countdown or a focus session. It sleeps between start and finish: one
/// work item fires at the end, and the notch draws the time with
/// `Text(timerInterval:)`, which the system ticks without waking the app.
final class NookTimer: ObservableObject {
    static let shared = NookTimer()

    enum Kind: String, Codable {
        case timer, focus, rest

        var title: String {
            switch self {
            case .timer: return "Timer"
            case .focus: return "Focus"
            case .rest: return "Break"
            }
        }
        var icon: String {
            switch self {
            case .timer: return "timer"
            case .focus: return "brain.head.profile"
            case .rest: return "cup.and.saucer.fill"
            }
        }
    }

    /// When it finishes, while it's running.
    @Published private(set) var endsAt: Date?
    /// Time left while paused.
    @Published private(set) var pausedLeft: TimeInterval?
    @Published private(set) var kind: Kind = .timer
    /// How long the current run was, for the progress ring.
    @Published private(set) var length: TimeInterval = 0
    /// Bumped when a run finishes, so the notch can show a note.
    @Published private(set) var finished: (kind: Kind, at: Date)?

    private var endWork: DispatchWorkItem?

    var isActive: Bool { endsAt != nil || pausedLeft != nil }
    var isRunning: Bool { endsAt != nil }

    func start(minutes: Double, kind: Kind = .timer) {
        let secs = max(1, minutes * 60)
        self.kind = kind
        length = secs
        pausedLeft = nil
        run(for: secs)
    }

    func pause() {
        guard let end = endsAt else { return }
        endWork?.cancel()
        pausedLeft = max(0, end.timeIntervalSinceNow)
        endsAt = nil
    }

    func resume() {
        guard let left = pausedLeft else { return }
        pausedLeft = nil
        run(for: left)
    }

    func stop() {
        endWork?.cancel()
        endsAt = nil
        pausedLeft = nil
    }

    /// Adds a minute to whatever is going.
    func addMinute() {
        if let end = endsAt {
            length += 60
            run(for: end.timeIntervalSinceNow + 60)
        } else if let left = pausedLeft {
            length += 60
            pausedLeft = left + 60
        }
    }

    private func run(for seconds: TimeInterval) {
        endWork?.cancel()
        endsAt = Date().addingTimeInterval(seconds)
        let w = DispatchWorkItem { [weak self] in self?.ended() }
        endWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds, execute: w)
    }

    private func ended() {
        let k = kind
        endsAt = nil
        pausedLeft = nil
        if NotchSettings.shared.timerSound { NSSound(named: k == .focus ? "Glass" : "Hero")?.play() }
        finished = (k, Date())
        // A focus session rolls into its break on its own.
        if k == .focus {
            start(minutes: Double(NotchSettings.shared.focusLength.rest), kind: .rest)
        }
    }

    /// For pictures of the app.
    func preview(_ k: Kind = .focus, left: TimeInterval = 18 * 60 + 24) {
        kind = k
        length = 25 * 60
        endsAt = Date().addingTimeInterval(left)
    }
}

/// Notes and to-dos, saved on this Mac only.
final class NookNotes: ObservableObject {
    static let shared = NookNotes()

    struct Todo: Codable, Identifiable, Equatable {
        var id = UUID()
        var text: String
        var done = false
    }

    private struct Saved: Codable {
        var note: String
        var todos: [Todo]
    }

    @Published var note: String = "" { didSet { if note != oldValue { scheduleSave() } } }
    @Published private(set) var todos: [Todo] = []
    private let file = "notes.json"
    private var saveWork: DispatchWorkItem?
    private var previewing = false

    private init() {
        if let s = NookData.load(Saved.self, from: file) {
            note = s.note
            todos = s.todos
        }
    }

    var openCount: Int { todos.filter { !$0.done }.count }

    func add(_ text: String) {
        let t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !t.isEmpty else { return }
        todos.append(Todo(text: t))
        scheduleSave()
    }

    func toggle(_ todo: Todo) {
        guard let i = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[i].done.toggle()
        scheduleSave()
    }

    func remove(_ todo: Todo) {
        todos.removeAll { $0.id == todo.id }
        scheduleSave()
    }

    func clearDone() {
        todos.removeAll { $0.done }
        scheduleSave()
    }

    /// Writes a second after the last change, off the main thread.
    private func scheduleSave() {
        guard !previewing else { return }
        saveWork?.cancel()
        let w = DispatchWorkItem { [weak self] in
            guard let self = self else { return }
            NookData.save(Saved(note: self.note, todos: self.todos), to: self.file)
        }
        saveWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: w)
    }

    func preview() {
        previewing = true
        note = "Ideas for the launch post:\n• lead with the 2-tap setup\n• show the notch glowing\n• everything stays on this Mac"
        todos = [
            Todo(text: "Send Maya the build", done: true),
            Todo(text: "Record the demo video"),
            Todo(text: "Book the design review"),
        ]
    }
}
