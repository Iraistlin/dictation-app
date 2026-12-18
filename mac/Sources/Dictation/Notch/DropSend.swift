import AppKit
import SwiftUI
import UniformTypeIdentifiers

/// Drop to send: while a file is dragged onto the notch, the Tray shows big targets
/// beside the files card. Drop on AirDrop, Messages or Mail and the Mac's own share
/// window takes it from there; drop on the files card to keep it in the Tray.
///
/// Costs nothing at rest: the only timer runs while a drag is over the notch, and
/// stops the moment the mouse button comes up.
final class DropSend: ObservableObject {
    static let shared = DropSend()

    enum Way: String, CaseIterable, Identifiable {
        case airDrop, messages, mail
        var id: String { rawValue }

        var title: String {
            switch self {
            case .airDrop: return "AirDrop"
            case .messages: return "Messages"
            case .mail: return "Mail"
            }
        }

        var icon: String {
            switch self {
            case .airDrop: return "dot.radiowaves.left.and.right"
            case .messages: return "message.fill"
            case .mail: return "envelope.fill"
            }
        }

        var service: NSSharingService.Name {
            switch self {
            case .airDrop: return .sendViaAirDrop
            case .messages: return .composeMessage
            case .mail: return .composeEmail
            }
        }
    }

    /// True while something is being dragged over the open notch.
    @Published private(set) var dragging = false
    /// The way a file was just sent, for a short check mark on its target.
    @Published private(set) var sent: Way?
    /// For pictures of the app only: the target drawn as if a file were over it.
    @Published private(set) var previewTarget: Way?

    private var watch: Timer?
    private var helper: Helper?

    private init() {}

    /// A drag reached the notch. Shows the targets until the mouse button comes up.
    func begin() {
        guard !dragging else { return }
        sent = nil
        dragging = true
        watch?.invalidate()
        // Five looks a second, only during a drag: has the button come up?
        let t = Timer(timeInterval: 0.2, repeats: true) { [weak self] _ in
            guard NSEvent.pressedMouseButtons & 1 == 0 else { return }
            self?.end(after: 0.3)
        }
        t.tolerance = 0.1
        RunLoop.main.add(t, forMode: .common)
        watch = t
    }

    /// The drag is over. Waits a moment so a drop can land and show its check mark.
    func end(after seconds: Double = 0) {
        watch?.invalidate()
        watch = nil
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds) { [weak self] in
            guard let self, self.watch == nil else { return }
            if self.dragging { self.dragging = false }
        }
    }

    /// Whether the Mac can send these files this way (Mail with no account set up can't).
    func canSend(_ way: Way, _ urls: [URL]) -> Bool {
        guard let s = NSSharingService(named: way.service) else { return false }
        return s.canPerform(withItems: urls)
    }

    /// Hands the files to the Mac's share window. The notch closes and steps off the
    /// screen first, so it never covers that window, and comes back when it's done.
    func send(_ urls: [URL], _ way: Way) {
        guard !urls.isEmpty, let service = NSSharingService(named: way.service),
              service.canPerform(withItems: urls) else {
            NotchActions.flash?(.notice(icon: "exclamationmark.circle", text: "Can't send"), 2.5)
            return
        }
        sent = way
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) { [weak self] in
            guard let self else { return }
            self.end()
            Prompt.clearTheWay()
            NSApp.activate(ignoringOtherApps: true)
            let h = Helper { [weak self] in
                self?.helper = nil
                NotchActions.comeBack?()
            }
            self.helper = h
            service.delegate = h
            service.perform(withItems: urls)
            // A share window that never reports back still gets the notch back.
            DispatchQueue.main.asyncAfter(deadline: .now() + 90) { [weak h] in h?.finish() }
        }
    }

    /// Loads the file links from a drop, then sends or keeps them.
    func take(_ providers: [NSItemProvider], then use: @escaping ([URL]) -> Void) -> Bool {
        let group = DispatchGroup()
        let found = Found()
        for p in providers where p.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier) {
            group.enter()
            _ = p.loadObject(ofClass: URL.self) { url, _ in
                if let u = url { found.add(u) }
                group.leave()
            }
        }
        group.notify(queue: .main) { if !found.urls.isEmpty { use(found.urls) } }
        return true
    }

    func preview(_ target: Way?) {
        dragging = true
        previewTarget = target
    }

    func previewEnd() {
        dragging = false
        previewTarget = nil
        sent = nil
    }

    /// File links as they load, from any thread.
    private final class Found {
        private let lock = NSLock()
        private var list: [URL] = []
        var urls: [URL] { lock.lock(); defer { lock.unlock() }; return list }
        func add(_ u: URL) { lock.lock(); list.append(u); lock.unlock() }
    }

    /// Hears when the share window is done, sent or not.
    private final class Helper: NSObject, NSSharingServiceDelegate {
        private var done: (() -> Void)?
        init(_ done: @escaping () -> Void) { self.done = done }

        func finish() {
            guard let d = done else { return }
            done = nil
            d()
        }

        func sharingService(_ s: NSSharingService, didShareItems items: [Any]) { finish() }
        func sharingService(_ s: NSSharingService, didFailToShareItems items: [Any], error: Error) { finish() }
    }
}

// MARK: Targets

/// Shown beside the files card while a file is dragged over the notch, in place of
/// the clipboard. Each target grows and lights up as the file comes over it.
struct DropTargets: View {
    @ObservedObject var drop: DropSend

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            CardLabel(icon: "paperplane.fill", text: "Drop to send")
            ForEach(DropSend.Way.allCases) { way in
                DropTarget(way: way, drop: drop)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(CardFill())
    }
}

private struct DropTarget: View {
    let way: DropSend.Way
    @ObservedObject var drop: DropSend
    @EnvironmentObject var notch: NotchSettings
    @State private var over = false

    private var lit: Bool { over || drop.previewTarget == way }
    private var done: Bool { drop.sent == way }

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle().fill(lit || done ? notch.accentColor : NotchStyle.row)
                Image(systemName: done ? "checkmark" : way.icon)
                    .font(.nook(size: 15, weight: .semibold))
                    .foregroundColor(lit || done ? .white : NotchStyle.text)
            }
            .frame(width: 36, height: 36)
            VStack(alignment: .leading, spacing: 2) {
                Text(way.title).font(.nook(size: 14, weight: .semibold))
                Text(done ? "Opening \(way.title)" : lit ? "Let go to send" : hint)
                    .font(.nook(size: 12))
                    .foregroundColor(NotchStyle.secondary)
                    .lineLimit(1)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 12)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(lit ? notch.accentColor.opacity(0.18) : NotchStyle.row)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .strokeBorder(notch.accentColor.opacity(lit ? 0.9 : 0), lineWidth: 1.5)
        )
        .scaleEffect(lit ? 1.03 : 1)
        .animation(.spring(response: 0.25, dampingFraction: 0.7), value: lit)
        .animation(.easeOut(duration: 0.15), value: done)
        .onDrop(of: [UTType.fileURL], isTargeted: $over) { providers in
            drop.take(providers) { drop.send($0, way) }
        }
        .accessibilityLabel("Send with \(way.title)")
    }

    private var hint: String {
        switch way {
        case .airDrop: return "To a nearby Mac or iPhone"
        case .messages: return "Opens a new message"
        case .mail: return "Opens a new email"
        }
    }
}

/// The clipboard, or the send targets while a file is being dragged in.
struct ClipboardOrSend: View {
    @ObservedObject var drop = DropSend.shared

    var body: some View {
        ZStack {
            if drop.dragging {
                DropTargets(drop: drop)
                    .transition(.opacity.combined(with: .scale(scale: 0.96)))
            } else {
                ClipboardCard(history: ClipboardHistory.shared)
                    .transition(.opacity)
            }
        }
        .animation(.easeOut(duration: 0.18), value: drop.dragging)
    }
}

/// For the build's checks only: with NOOK_DROP_TEST set, says which ways this Mac
/// can send a file, and checks that the targets come and go with a drag.
enum DropTest {
    static func startIfAsked() {
        guard ProcessInfo.processInfo.environment["NOOK_DROP_TEST"] != nil else { return }
        setlinebuf(stdout)  // the check reads this log after the app is stopped
        let file = [URL(fileURLWithPath: "/etc/hosts")]
        let d = DropSend.shared
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            for w in DropSend.Way.allCases {
                print("Drop test: \(w.title) can take a file: \(d.canSend(w, file) ? "yes" : "no")")
            }
            d.begin()
            print("Drop test: targets show during a drag: \(d.dragging ? "yes" : "no")")
        }
        // No button is held on the test Mac, so the targets should be gone within a second.
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.5) {
            print("Drop test: targets gone after letting go: \(d.dragging ? "no" : "yes")")
        }
    }
}
