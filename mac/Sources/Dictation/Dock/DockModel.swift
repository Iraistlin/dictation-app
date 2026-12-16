import AppKit
import Combine
import SwiftUI

/// What the dock shows: the apps you keep in it, then other open apps, then the Trash.
///
/// Everything here follows macOS's own notices (an app opened, quit, came to the front
/// or was hidden), so nothing runs while nothing changes.
final class DockModel: ObservableObject {
    struct Item: Identifiable, Equatable {
        /// The app's path, which stays the same across launches.
        let id: String
        let name: String
        let bundleID: String?
        var running: Bool
        var front: Bool
        var pinned: Bool
        var badge: String?
    }

    @Published private(set) var pinned: [Item] = []
    /// Open apps that aren't kept in the dock.
    @Published private(set) var others: [Item] = []
    /// The app under the pointer, for its name above the dock.
    @Published var hovered: String?

    /// Discord's item while it's open, for the mute and deafen buttons beside it.
    var openDiscord: Item? {
        guard DockSettings.shared.discordVoice else { return nil }
        return (pinned + others).first { $0.running && DiscordControl.isDiscord($0.bundleID) }
    }
    private var bag = Set<AnyCancellable>()
    private var observers: [NSObjectProtocol] = []

    init() {
        let center = NSWorkspace.shared.notificationCenter
        for name in [NSWorkspace.didLaunchApplicationNotification, NSWorkspace.didTerminateApplicationNotification,
                     NSWorkspace.didActivateApplicationNotification, NSWorkspace.didHideApplicationNotification,
                     NSWorkspace.didUnhideApplicationNotification] {
            observers.append(center.addObserver(forName: name, object: nil, queue: .main) { [weak self] _ in
                self?.reload()
            })
        }
        DockSettings.shared.$pins.dropFirst().sink { [weak self] _ in
            DispatchQueue.main.async { self?.reload() }
        }.store(in: &bag)
        reload()
    }

    deinit { observers.forEach { NSWorkspace.shared.notificationCenter.removeObserver($0) } }

    func reload() {
        let apps = NSWorkspace.shared.runningApplications.filter { $0.activationPolicy == .regular }
        let front = NSWorkspace.shared.frontmostApplication?.processIdentifier
        var runningByPath: [String: NSRunningApplication] = [:]
        for a in apps { if let p = a.bundleURL?.path { runningByPath[p] = a } }
        let badges = DockBadges.read()

        let pins = DockSettings.shared.pins
        let newPinned: [Item] = pins.map { path in
            let app = runningByPath[path]
            return Item(id: path, name: Self.name(path, app), bundleID: app?.bundleIdentifier ?? Bundle(path: path)?.bundleIdentifier,
                        running: app != nil, front: app?.processIdentifier == front, pinned: true,
                        badge: badges[Self.name(path, app)])
        }
        let pinSet = Set(pins)
        let newOthers: [Item] = apps.compactMap { app in
            guard let path = app.bundleURL?.path, !pinSet.contains(path),
                  app.bundleIdentifier != Bundle.main.bundleIdentifier else { return nil }
            let name = Self.name(path, app)
            return Item(id: path, name: name, bundleID: app.bundleIdentifier, running: true,
                        front: app.processIdentifier == front, pinned: false, badge: badges[name])
        }
        if newPinned != pinned { pinned = newPinned }
        if newOthers != others { others = newOthers }
    }

    private static func name(_ path: String, _ app: NSRunningApplication?) -> String {
        app?.localizedName ?? FileManager.default.displayName(atPath: path).replacingOccurrences(of: ".app", with: "")
    }

    func runningApp(_ item: Item) -> NSRunningApplication? {
        NSWorkspace.shared.runningApplications.first { $0.bundleURL?.path == item.id }
    }

    // MARK: Actions

    /// Like a click in the macOS Dock: opens the app, or brings it forward. A running app
    /// with no windows gets a new one, since macOS sends it the same "reopen" the Dock does.
    func open(_ item: Item) {
        let url = URL(fileURLWithPath: item.id)
        let config = NSWorkspace.OpenConfiguration()
        config.activates = true
        if let app = runningApp(item), app.isHidden { app.unhide() }
        NSWorkspace.shared.openApplication(at: url, configuration: config) { _, error in
            if let error { Log.dock.error("Couldn't open \(item.name, privacy: .public): \(error.localizedDescription, privacy: .public)") }
        }
    }

    /// Files dropped on an app open in it.
    func open(files: [URL], with item: Item) {
        let config = NSWorkspace.OpenConfiguration()
        config.activates = true
        NSWorkspace.shared.open(files, withApplicationAt: URL(fileURLWithPath: item.id), configuration: config)
    }

    func keep(_ item: Item) {
        guard !DockSettings.shared.pins.contains(item.id) else { return }
        DockSettings.shared.pins.append(item.id)
    }

    func remove(_ item: Item) {
        DockSettings.shared.pins.removeAll { $0 == item.id }
    }

    /// Moves a kept app to where another one is, for dragging to reorder.
    func move(_ id: String, to target: String) {
        var pins = DockSettings.shared.pins
        guard id != target, let from = pins.firstIndex(of: id), let to = pins.firstIndex(of: target) else { return }
        pins.remove(at: from)
        pins.insert(id, at: to)
        DockSettings.shared.pins = pins
    }

    func showInFinder(_ item: Item) {
        NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: item.id)])
    }

    func hide(_ item: Item) { runningApp(item)?.hide() }
    func quit(_ item: Item) { runningApp(item)?.terminate() }

    // MARK: Trash

    static var trashURL: URL { FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".Trash") }

    func openTrash() { NSWorkspace.shared.open(Self.trashURL) }

    /// Files dropped on the Trash go in it, the same as Move to Trash in Finder.
    func trash(_ files: [URL]) {
        for f in files { try? FileManager.default.trashItem(at: f, resultingItemURL: nil) }
    }
}

/// App icons drawn once at the size the dock shows them, so each costs tens of KB
/// instead of the full multi-size icon file.
enum DockIcons {
    private static var cache: [String: NSImage] = [:]
    private static var cachedSide: CGFloat = 0

    static func icon(_ path: String, side: CGFloat) -> NSImage {
        // Twice the largest size it's drawn at (magnified), for a sharp Retina picture.
        let px = side * 2
        if px != cachedSide { cache.removeAll(); cachedSide = px }
        if let img = cache[path] { return img }
        let img = draw(NSWorkspace.shared.icon(forFile: path), px: px)
        cache[path] = img
        return img
    }

    static func trash(side: CGFloat) -> NSImage {
        let key = "trash"
        if let img = cache[key], cachedSide == side * 2 { return img }
        let src = NSImage(named: NSImage.trashEmptyName) ?? NSImage()
        let img = draw(src, px: side * 2)
        cache[key] = img
        return img
    }

    static func clear() { cache.removeAll() }

    private static func draw(_ src: NSImage, px: CGFloat) -> NSImage {
        guard let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(px), pixelsHigh: Int(px),
                                         bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                                         colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0) else { return src }
        rep.size = NSSize(width: px / 2, height: px / 2)
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
        NSGraphicsContext.current?.imageInterpolation = .high
        src.draw(in: NSRect(x: 0, y: 0, width: px / 2, height: px / 2))
        NSGraphicsContext.restoreGraphicsState()
        let out = NSImage(size: rep.size)
        out.addRepresentation(rep)
        return out
    }
}
