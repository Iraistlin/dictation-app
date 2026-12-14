import AppKit
import AVFoundation
import SwiftUI

/// Tools: a timer and focus sessions, to-dos, a note, and a mirror.
struct ToolsTab: View {
    @ObservedObject var model: NotchModel
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            TimerCard(timer: NookTimer.shared).frame(width: 196)
            TodosCard(notes: NookNotes.shared)
            NoteCard(notes: NookNotes.shared) { writeNote() }
            if notch.showMirror { MirrorCard().frame(width: 128) }
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    /// Closes the notch first, so it hands the keyboard back, then opens the note's window.
    private func writeNote() {
        model.close()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) { NoteWindow.show() }
    }
}

/// The card look shared by the Tools tab.
private struct ToolCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) { content }
            .padding(14)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous).fill(NotchStyle.card))
    }
}

// MARK: Timer and focus

private struct TimerCard: View {
    @ObservedObject var timer: NookTimer
    @EnvironmentObject var notch: NotchSettings

    private let presets: [Int] = [1, 5, 10, 30]

    var body: some View {
        ToolCard {
            if timer.isActive { running } else { idle }
        }
        .animation(.easeOut(duration: 0.2), value: timer.isActive)
    }

    private var idle: some View {
        VStack(alignment: .leading, spacing: 10) {
            CardLabel(icon: "timer", text: "Timer")
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6)], spacing: 6) {
                ForEach(presets, id: \.self) { m in
                    Button { timer.start(minutes: Double(m)) } label: {
                        Text("\(m) min")
                            .font(.system(size: 13, weight: .semibold).monospacedDigit())
                            .frame(maxWidth: .infinity, minHeight: 30)
                            .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(NotchStyle.row))
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(PressGrow())
                }
            }
            Spacer(minLength: 0)
            Button {
                timer.start(minutes: Double(notch.focusLength.work), kind: .focus)
            } label: {
                Label("Focus \(notch.focusLength.work) min", systemImage: "brain.head.profile")
                    .font(.system(size: 13, weight: .semibold))
                    .frame(maxWidth: .infinity, minHeight: 32)
                    .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(notch.accent.color.opacity(0.35)))
                    .contentShape(Rectangle())
            }
            .buttonStyle(PressGrow())
            Text("Then a \(notch.focusLength.rest) minute break")
                .font(.system(size: 12))
                .foregroundColor(NotchStyle.secondary)
        }
    }

    private var running: some View {
        VStack(alignment: .leading, spacing: 10) {
            CardLabel(icon: timer.kind.icon, text: timer.isRunning ? timer.kind.title : "\(timer.kind.title) · paused")
            Spacer(minLength: 0)
            TimerText(timer: timer)
                .font(.system(size: 40, weight: .semibold, design: .rounded).monospacedDigit())
                .frame(maxWidth: .infinity, alignment: .leading)
            Group {
                if let end = timer.endsAt {
                    ProgressView(timerInterval: end.addingTimeInterval(-timer.length)...max(end, Date()), countsDown: true) {
                        EmptyView()
                    } currentValueLabel: {
                        EmptyView()
                    }
                } else if let left = timer.pausedLeft {
                    ProgressView(value: max(0, min(1, left / max(1, timer.length))))
                }
            }
            .progressViewStyle(.linear)
            .tint(notch.accent.color)
            Spacer(minLength: 0)
            HStack(spacing: 4) {
                if timer.isRunning {
                    ControlButton(icon: "pause.fill", label: "Pause") { timer.pause() }
                } else {
                    ControlButton(icon: "play.fill", label: "Resume") { timer.resume() }
                }
                ControlButton(icon: "plus", size: 13, label: "Add a minute") { timer.addMinute() }
                Spacer()
                ControlButton(icon: "stop.fill", size: 13, label: "Stop") { timer.stop() }
            }
        }
    }
}

// MARK: To-dos

private struct TodosCard: View {
    @ObservedObject var notes: NookNotes
    @State private var draft = ""

    var body: some View {
        ToolCard {
            HStack {
                CardLabel(icon: "checklist", text: notes.todos.isEmpty ? "To-dos" : "To-dos · \(notes.openCount) left")
                Spacer()
                if notes.todos.contains(where: { $0.done }) {
                    Button("Clear done") { notes.clearDone() }
                        .buttonStyle(.plain)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(NotchStyle.secondary)
                }
            }
            if notes.todos.isEmpty {
                Text("Nothing yet. Add one below.")
                    .font(.system(size: 12))
                    .foregroundColor(NotchStyle.secondary)
                Spacer(minLength: 0)
            } else {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 2) {
                        ForEach(notes.todos) { t in TodoRow(todo: t, notes: notes) }
                    }
                }
            }
            HStack(spacing: 6) {
                Image(systemName: "plus").font(.system(size: 11, weight: .semibold)).foregroundColor(NotchStyle.secondary)
                TextField("Add a to-do", text: $draft)
                    .textFieldStyle(.plain)
                    .font(.system(size: 13))
                    .onSubmit {
                        notes.add(draft)
                        draft = ""
                    }
            }
            .padding(.horizontal, 8)
            .frame(height: 28)
            .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(NotchStyle.row))
        }
    }
}

private struct TodoRow: View {
    let todo: NookNotes.Todo
    @ObservedObject var notes: NookNotes
    @EnvironmentObject var notch: NotchSettings
    @State private var hover = false

    var body: some View {
        HStack(spacing: 8) {
            Button { notes.toggle(todo) } label: {
                Image(systemName: todo.done ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(todo.done ? notch.accent.color : NotchStyle.secondary)
                    .contentShape(Circle())
            }
            .buttonStyle(PressGrow())
            .help(todo.done ? "Mark as not done" : "Mark as done")
            Text(todo.text)
                .font(.system(size: 13, weight: .medium))
                .strikethrough(todo.done)
                .foregroundColor(todo.done ? NotchStyle.secondary : .white)
                .lineLimit(2)
            Spacer(minLength: 0)
            if hover {
                Button { notes.remove(todo) } label: {
                    Image(systemName: "xmark").font(.system(size: 10, weight: .bold)).foregroundColor(NotchStyle.secondary)
                }
                .buttonStyle(.plain)
                .help("Delete")
            }
        }
        .padding(.horizontal, 4)
        .frame(minHeight: 26)
        .background(RoundedRectangle(cornerRadius: 6, style: .continuous).fill(hover ? NotchStyle.rowHover : .clear))
        .onHover { hover = $0 }
        .animation(.easeOut(duration: 0.15), value: todo.done)
    }
}

// MARK: Note

/// The note shows here; writing happens in its own window, where typing is
/// reliable and the notch doesn't close on you.
private struct NoteCard: View {
    @ObservedObject var notes: NookNotes
    let write: () -> Void
    @State private var hover = false

    var body: some View {
        ToolCard {
            HStack {
                CardLabel(icon: "note.text", text: "Note")
                Spacer()
                ControlButton(icon: "square.and.pencil", size: 12, label: "Write in a window", action: write)
            }
            if notes.note.isEmpty {
                Spacer(minLength: 0)
                Text("Click to write a note")
                    .font(.system(size: 13, weight: .semibold))
                Text("It opens in its own window and saves as you type.")
                    .font(.system(size: 12))
                    .foregroundColor(NotchStyle.secondary)
                Spacer(minLength: 0)
            } else {
                ScrollView(.vertical, showsIndicators: false) {
                    Text(notes.note)
                        .font(.system(size: 13))
                        .lineSpacing(2)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                }
            }
        }
        .overlay(
            RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous)
                .strokeBorder(Color.white.opacity(hover ? 0.12 : 0), lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onHover { hover = $0 }
        .onTapGesture(perform: write)
    }
}

/// A small window for writing the note. Made on first use and kept, so it opens instantly after.
enum NoteWindow {
    private static var window: NSWindow?

    static func show() {
        let w = window ?? make()
        window = w
        NSApp.activate(ignoringOtherApps: true)
        w.makeKeyAndOrderFront(nil)
    }

    private static func make() -> NSWindow {
        let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 420, height: 360),
                         styleMask: [.titled, .closable, .resizable, .fullSizeContentView], backing: .buffered, defer: false)
        w.title = "Note"
        w.titlebarAppearsTransparent = true
        w.isReleasedWhenClosed = false
        w.contentView = NSHostingView(rootView: NoteEditor(notes: NookNotes.shared))
        w.center()
        return w
    }
}

private struct NoteEditor: View {
    @ObservedObject var notes: NookNotes

    var body: some View {
        TextEditor(text: $notes.note)
            .font(.system(size: 14))
            .scrollContentBackground(.hidden)
            .padding(.horizontal, 16)
            .padding(.top, 28)
            .padding(.bottom, 12)
            .frame(minWidth: 300, minHeight: 200)
    }
}

// MARK: Mirror

/// A quick look at yourself. The camera runs only after a click, and stops as
/// soon as the card goes away (another tab, or the notch closes).
private struct MirrorCard: View {
    @EnvironmentObject var notch: NotchSettings
    @State private var on = false
    @State private var denied = AVCaptureDevice.authorizationStatus(for: .video) == .denied
        || AVCaptureDevice.authorizationStatus(for: .video) == .restricted

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous).fill(NotchStyle.card)
            if on {
                CameraPreview()
                    .clipShape(RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous))
                    .transition(.opacity)
                    .onTapGesture { on = false }
                    .help("Click to turn the camera off")
            } else {
                VStack(spacing: 8) {
                    Image(systemName: denied ? "video.slash.fill" : "person.crop.square")
                        .font(.system(size: 26, weight: .medium))
                        .foregroundColor(denied ? NotchStyle.amber : notch.accent.color)
                    Text("Mirror").font(.system(size: 13, weight: .semibold))
                    Text(denied ? "Allow the camera in System Settings" : "Click to look. The camera stays off until then.")
                        .font(.system(size: 11))
                        .foregroundColor(NotchStyle.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(10)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { if !on { start() } }
        .onDisappear { on = false }
        .animation(.easeOut(duration: 0.2), value: on)
    }

    private func start() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            on = true
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { ok in
                DispatchQueue.main.async {
                    denied = !ok
                    on = ok
                }
            }
        default:
            denied = true
            if let u = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Camera") {
                NSWorkspace.shared.open(u)
            }
        }
    }
}

/// The front camera, mirrored like a mirror. The session lives only as long as this view.
private struct CameraPreview: NSViewRepresentable {
    func makeNSView(context: Context) -> CameraView { CameraView(frame: .zero) }
    func updateNSView(_ nsView: CameraView, context: Context) {}
    static func dismantleNSView(_ nsView: CameraView, coordinator: ()) { nsView.stop() }
}

final class CameraView: NSView {
    private let session = AVCaptureSession()
    private let queue = DispatchQueue(label: "nook.mirror")

    override init(frame: NSRect) {
        super.init(frame: frame)
        wantsLayer = true
        layer?.backgroundColor = NSColor.black.cgColor
        session.sessionPreset = .medium
        if let cam = AVCaptureDevice.default(for: .video), let input = try? AVCaptureDeviceInput(device: cam), session.canAddInput(input) {
            session.addInput(input)
        }
        let preview = AVCaptureVideoPreviewLayer(session: session)
        preview.videoGravity = .resizeAspectFill
        preview.frame = bounds
        preview.autoresizingMask = [.layerWidthSizable, .layerHeightSizable]
        if let c = preview.connection, c.isVideoMirroringSupported {
            c.automaticallyAdjustsVideoMirroring = false
            c.isVideoMirrored = true
        }
        layer?.addSublayer(preview)
        queue.async { [session] in session.startRunning() }
    }

    required init?(coder: NSCoder) { nil }

    func stop() {
        queue.async { [session] in session.stopRunning() }
    }
}
