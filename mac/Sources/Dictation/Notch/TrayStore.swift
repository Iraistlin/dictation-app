import AppKit
import Combine

/// Nook's own small files (tray, clipboard, notes, to-dos) in
/// ~/Library/Application Support/Nook. Nothing here leaves the Mac.
enum NookData {
    static var folder: URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let dir = base.appendingPathComponent("Nook", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    static func load<T: Decodable>(_ type: T.Type, from name: String) -> T? {
        guard let data = try? Data(contentsOf: folder.appendingPathComponent(name)) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    /// Writes off the main thread, replacing the file in one step.
    static func save<T: Encodable>(_ value: T, to name: String) {
        let data: Data
        do { data = try JSONEncoder().encode(value) } catch {
            Log.storage.error("Couldn't encode \(name, privacy: .public): \(error.localizedDescription, privacy: .public)")
            return
        }
        let url = folder.appendingPathComponent(name)
        DispatchQueue.global(qos: .utility).async {
            do { try data.write(to: url, options: .atomic) } catch {
                Log.storage.error("Couldn't save \(name, privacy: .public): \(error.localizedDescription, privacy: .public)")
            }
        }
    }
}

// MARK: Files

/// Files you keep in the tray. Nook keeps a reference, not a copy, so the tray
/// costs no disk space; a file that's moved is still found, and one that's
/// deleted drops out.
final class FileTray: ObservableObject {
    static let shared = FileTray()

    struct Item: Codable, Identifiable, Equatable {
        var id = UUID()
        var bookmark: Data
        var path: String
        var added = Date()
    }

    @Published private(set) var items: [Item] = []
    private let file = "tray.json"

    private init() {
        items = NookData.load([Item].self, from: file) ?? []
        prune()
    }

    func url(_ item: Item) -> URL? {
        var stale = false
        if let u = try? URL(resolvingBookmarkData: item.bookmark, options: [.withoutUI], relativeTo: nil, bookmarkDataIsStale: &stale) {
            return u
        }
        let u = URL(fileURLWithPath: item.path)
        return FileManager.default.fileExists(atPath: u.path) ? u : nil
    }

    func add(_ urls: [URL]) {
        var list = items
        for u in urls where u.isFileURL {
            guard !list.contains(where: { $0.path == u.path }),
                  let mark = try? u.bookmarkData(options: [], includingResourceValuesForKeys: nil, relativeTo: nil) else { continue }
            list.append(Item(bookmark: mark, path: u.path))
        }
        set(list)
    }

    func remove(_ item: Item) { set(items.filter { $0.id != item.id }) }

    func clear() { set([]) }

    /// Drops files that are gone, and those older than the time set in Settings.
    func prune() {
        let days = NotchSettings.shared.trayDays
        let cutoff = days > 0 ? Date().addingTimeInterval(-Double(days) * 86_400) : .distantPast
        let kept = items.filter { $0.added > cutoff && url($0) != nil }
        if kept != items { set(kept) }
    }

    private func set(_ list: [Item]) {
        items = list
        NookData.save(list, to: file)
    }

    /// Sends the files with AirDrop, which shows its own window to pick a device.
    func airDrop(_ urls: [URL]) {
        guard !urls.isEmpty, let service = NSSharingService(named: .sendViaAirDrop) else { return }
        if service.canPerform(withItems: urls) { service.perform(withItems: urls) }
    }

    /// For pictures of the app: a few sample files that exist on any Mac.
    func preview() {
        let samples = ["/System/Applications/Calculator.app", "/System/Library/Desktop Pictures", "/etc/hosts"]
        items = samples.compactMap { p in
            let u = URL(fileURLWithPath: p)
            guard let mark = try? u.bookmarkData() else { return nil }
            return Item(bookmark: mark, path: p)
        }
    }
}

// MARK: Clipboard

/// Recent things you copied, text only, kept on this Mac.
///
/// macOS doesn't announce clipboard changes, and most clipboard apps check it
/// several times a second. Nook checks only when something could have been
/// copied: after ⌘C or ⌘X, a moment after a click (a Copy button or menu item),
/// and when the notch opens. So it sleeps the rest of the time.
final class ClipboardHistory: ObservableObject {
    static let shared = ClipboardHistory()

    struct Clip: Codable, Identifiable, Equatable {
        var id = UUID()
        var text: String
        var app: String?
        var date = Date()
    }

    @Published private(set) var clips: [Clip] = []
    private let file = "clipboard.json"
    private var lastCount = NSPasteboard.general.changeCount
    private var monitors: [Any] = []
    private var saveWork: DispatchWorkItem?

    /// Apps whose copies are never kept: password managers.
    private static let skipApps: Set<String> = [
        "com.1password.1password", "com.agilebits.onepassword7", "com.agilebits.onepassword-osx",
        "com.bitwarden.desktop", "com.apple.keychainaccess", "com.apple.Passwords",
        "com.dashlane.dashlanephonefinal", "in.sinew.Enpass-Desktop", "com.lastpass.LastPass",
        "org.keepassxc.keepassxc", "com.keepersecurity.passwordmanager",
    ]

    /// Markers apps put on copies that shouldn't be kept (nspasteboard.org).
    private static let skipTypes: Set<String> = [
        "org.nspasteboard.ConcealedType", "org.nspasteboard.TransientType", "org.nspasteboard.AutoGeneratedType",
        "com.agilebits.onepassword",
    ]

    private init() {
        clips = NookData.load([Clip].self, from: file) ?? []
    }

    func start() {
        guard monitors.isEmpty else { return }
        lastCount = NSPasteboard.general.changeCount
        if let m = NSEvent.addGlobalMonitorForEvents(matching: .keyDown, handler: { [weak self] e in
            let mods = e.modifierFlags.intersection(.deviceIndependentFlagsMask)
            guard mods.contains(.command), let k = e.charactersIgnoringModifiers?.lowercased(), k == "c" || k == "x" else { return }
            self?.check(after: 0.15)
        }) { monitors.append(m) }
        if let m = NSEvent.addGlobalMonitorForEvents(matching: .leftMouseUp, handler: { [weak self] _ in
            self?.check(after: 0.35)
        }) { monitors.append(m) }
    }

    func stop() {
        monitors.forEach { NSEvent.removeMonitor($0) }
        monitors.removeAll()
    }

    private func check(after seconds: Double) {
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds) { [weak self] in self?.check() }
    }

    /// Looks at the clipboard once, and keeps what's new on it.
    func check() {
        let pb = NSPasteboard.general
        guard pb.changeCount != lastCount else { return }
        lastCount = pb.changeCount
        let types = Set((pb.types ?? []).map(\.rawValue))
        guard types.isDisjoint(with: Self.skipTypes) else { return }
        let app = NSWorkspace.shared.frontmostApplication?.bundleIdentifier
        if let a = app, Self.skipApps.contains(a) { return }
        guard let raw = pb.string(forType: .string) else { return }
        let text = raw.count > 20_000 ? String(raw.prefix(20_000)) : raw
        guard !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        var list = clips.filter { $0.text != text }
        list.insert(Clip(text: text, app: app), at: 0)
        let keep = max(10, NotchSettings.shared.clipboardKeep)
        if list.count > keep { list.removeLast(list.count - keep) }
        set(list)
    }

    /// Puts a clip back on the clipboard, ready to paste.
    func copy(_ clip: Clip) {
        let pb = NSPasteboard.general
        pb.clearContents()
        pb.setString(clip.text, forType: .string)
        lastCount = pb.changeCount
        var list = clips.filter { $0.id != clip.id }
        list.insert(Clip(text: clip.text, app: clip.app), at: 0)
        set(list)
    }

    func remove(_ clip: Clip) { set(clips.filter { $0.id != clip.id }) }

    func clear() { set([]) }

    private func set(_ list: [Clip]) {
        clips = list
        // Saved a couple of seconds after the last change, so a burst of copies is one write.
        saveWork?.cancel()
        let w = DispatchWorkItem { [file] in NookData.save(list, to: file) }
        saveWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: w)
    }

    /// For pictures of the app.
    func preview() {
        clips = [
            Clip(text: "Design review moved to Thursday at 3", app: "com.apple.mail", date: Date().addingTimeInterval(-60)),
            Clip(text: "https://github.com/Iraistlin/dictation-app/releases", app: "com.apple.Safari", date: Date().addingTimeInterval(-600)),
            Clip(text: "Pick up oat milk and coffee filters", app: "com.apple.Notes", date: Date().addingTimeInterval(-3600)),
            Clip(text: "Thanks for the notes, I'll fold them into the next build.", app: "com.tinyspeck.slackmacgap"),
        ]
    }
}
