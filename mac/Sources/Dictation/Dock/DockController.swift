import AppKit
import Combine
import SwiftUI

/// Runs Nook's dock: its window, the thin strip at the bottom edge that wakes it, and
/// hiding and restoring the macOS Dock. Nothing here exists while the dock is off.
final class DockController {
    static let shared = DockController()
    /// Kept apps dragged inside the dock carry this before their path.
    static let dragPrefix = "nook-dock-app:"
    /// Space between the dock and the bottom of the screen: none when it's joined to the edge like the notch.
    static var bottomGap: CGFloat { DockSettings.shared.shape == .attached ? 0 : 10 }

    /// What the view needs to know about showing and hiding.
    final class State: ObservableObject {
        @Published var shown = false
        /// Icon size after fitting the dock to the screen; never bigger than the chosen size.
        @Published var side: CGFloat = 48
        var menuOpen = false { didSet { if !menuOpen { DockController.shared.pointerMoved() } } }
        private(set) var inside = false
        func pointerInside(_ on: Bool) {
            inside = on
            DockController.shared.pointerMoved()
        }
    }

    let state = State()
    private(set) var model: DockModel?
    private var panel: NSPanel?
    private var strip: EdgeStrip?
    private var bag = Set<AnyCancellable>()
    private var running = Set<AnyCancellable>()
    private var hideWork: DispatchWorkItem?

    /// Called once at launch.
    func start() {
        // A crash while the Dock was hidden, with the dock since turned off: put it back.
        let s = DockSettings.shared
        if DockHider.isHidden && !(s.enabled && s.hideSystemDock) { DockHider.restore() }

        s.$enabled.removeDuplicates().sink { [weak self] on in
            DispatchQueue.main.async { on ? self?.turnOn() : self?.turnOff() }
        }.store(in: &bag)
        s.$hideSystemDock.dropFirst().removeDuplicates().sink { [weak self] _ in
            DispatchQueue.main.async { self?.applySystemDock() }
        }.store(in: &bag)
        NotificationCenter.default.addObserver(forName: NSApplication.willTerminateNotification, object: nil,
                                               queue: .main) { _ in
            if DockHider.isHidden { DockHider.restore() }
        }
    }

    // MARK: On and off

    private func turnOn() {
        guard panel == nil else { return }
        let model = DockModel()
        self.model = model
        let p = DockPanel(content: DockView(model: model, state: state))
        panel = p
        strip = EdgeStrip { [weak self] in self?.reveal() }
        place()
        p.orderFrontRegardless()
        state.shown = DockSettings.shared.show == .always
        updateMouse()
        applySystemDock()

        let s = DockSettings.shared
        Publishers.CombineLatest4(s.$size, s.$show, model.$pinned, model.$others)
            .sink { [weak self] _ in DispatchQueue.main.async { self?.place() } }
            .store(in: &running)
        s.$shape.dropFirst().sink { [weak self] _ in DispatchQueue.main.async { self?.place() } }
            .store(in: &running)
        s.$discordVoice.dropFirst().sink { [weak self] _ in DispatchQueue.main.async { self?.place() } }
            .store(in: &running)
        WidgetBoard.dock.$kinds.dropFirst().sink { [weak self] _ in DispatchQueue.main.async { self?.place() } }
            .store(in: &running)
        // An open widget closes when the dock slides away.
        state.$shown.removeDuplicates().sink { shown in
            if !shown { DispatchQueue.main.async { DockWidgetPopup.shared.close() } }
        }.store(in: &running)
        WidgetServices.sync()
        s.$show.dropFirst().sink { [weak self] show in
            DispatchQueue.main.async {
                self?.state.shown = show == .always
                self?.updateMouse()
            }
        }.store(in: &running)
        NotificationCenter.default.publisher(for: NSApplication.didChangeScreenParametersNotification)
            .sink { [weak self] _ in self?.place() }
            .store(in: &running)
        // For the build's pictures: a focus round and a sample song, so the widgets show live details.
        if ProcessInfo.processInfo.environment["NOOK_DOCK_DEMO"] != nil {
            NookTimer.shared.preview(.focus)
            NowPlaying.shared.preview()
            NextMeeting.shared.preview()
            NookNotes.shared.preview()
            FileTray.shared.preview()
            FocusLog.shared.preview()
            MessagesReader.shared.preview()
            WeatherReader.shared.preview()
            BatteryMonitor.shared.preview(BatteryState(percent: 72, charging: false, onPower: false, minutesLeft: 250))
        }
        // For the build's pictures: open one dock widget a moment after launch.
        if let k = ProcessInfo.processInfo.environment["NOOK_DOCK_OPEN"].flatMap(WidgetKind.init(rawValue:)) {
            DispatchQueue.main.asyncAfter(deadline: .now() + 4) { [weak self] in
                guard let self, let f = self.screen?.frame else { return }
                DockWidgetPopup.shared.show(k, x: f.midX)
            }
        }
    }

    private func turnOff() {
        DockWidgetPopup.shared.close()
        running.removeAll()
        hideWork?.cancel()
        panel?.orderOut(nil)
        panel = nil
        strip?.orderOut(nil)
        strip = nil
        model = nil
        state.shown = false
        DockIcons.clear()
        if DockHider.isHidden { DockHider.restore() }
        DockHider.stopWatcher()
        WidgetServices.sync()
    }

    /// Hides or restores the macOS Dock to match the setting, while the dock is on.
    private func applySystemDock() {
        guard panel != nil else { return }
        if DockSettings.shared.hideSystemDock {
            DockHider.hide()
            DockHider.startWatcher()
        } else {
            if DockHider.isHidden { DockHider.restore() }
            DockHider.stopWatcher()
        }
    }

    // MARK: Placement

    /// The screen with the menu bar, where the macOS Dock lives by default.
    private var screen: NSScreen? { NSScreen.screens.first }

    /// Sized once for the dock fully magnified, so hovering never resizes the window.
    private func place() {
        guard let panel, let screen, let model else { return }
        let widgets = WidgetBoard.dock.kinds.count
        // A widget takes as many icons' room as its details need.
        var icons = model.pinned.count + model.others.count + 1 + WidgetBoard.dock.kinds.reduce(0) { $0 + $1.dockUnits }
        let dividers = (model.others.isEmpty ? 1 : 2) + (widgets == 0 ? 0 : 1)
        // Discord's mute and deafen buttons take two icons' room beside it while it's open.
        icons += model.openDiscord == nil ? 0 : 2
        // Shrink the icons when they would not fit across the screen, as the macOS Dock does.
        let side = Self.fittedSide(icons: icons, dividers: dividers, width: screen.frame.width - Self.edgeMargin * 2)
        if state.side != side { state.side = side }
        let base = DockView.baseWidth(icons: icons, dividers: dividers, side: side)
        // Room for the magnified icons beside each other, and their names above them.
        let width = min(screen.frame.width, base + side * DockView.magnifyBy * 4 + 120)
        let height = side * (1 + DockView.magnifyBy) + DockView.pad * 2 + 48 + Self.bottomGap
        let f = screen.frame
        panel.setFrame(NSRect(x: f.midX - width / 2, y: f.minY, width: width, height: height), display: true)
        strip?.setFrame(NSRect(x: f.midX - base / 2, y: f.minY, width: base, height: 2), display: false)
        strip?.orderFrontRegardless()
    }

    static let edgeMargin: CGFloat = 12

    static func fittedSide(icons: Int, dividers: Int, width: CGFloat) -> CGFloat {
        let chosen = DockSettings.shared.size.icon
        let fixed = DockView.baseWidth(icons: 0, dividers: dividers, side: 0)
            + DockView.gap * CGFloat(icons)
        let fit = floor((width - fixed) / CGFloat(max(icons, 1)))
        return max(20, min(chosen, fit))
    }

    // MARK: Showing at the bottom edge

    private func reveal() {
        guard panel != nil else { return }
        hideWork?.cancel()
        model?.reload() // fresh badges as it comes up
        if !state.shown { state.shown = true }
        updateMouse()
        // If the pointer brushed the edge and never came up into the dock, slide away again.
        pointerMoved()
    }

    fileprivate func pointerMoved() {
        hideWork?.cancel()
        guard DockSettings.shared.show == .atBottom, state.shown, !state.inside, !state.menuOpen else { return }
        let work = DispatchWorkItem { [weak self] in
            guard let self, !self.state.inside, !self.state.menuOpen else { return }
            self.state.shown = false
            self.model?.hovered = nil
            self.updateMouse()
        }
        hideWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6, execute: work)
    }

    /// While slid away the window lets every click through; the strip below wakes it.
    private func updateMouse() {
        panel?.ignoresMouseEvents = !state.shown
        strip?.ignoresMouseEvents = state.shown
    }

    // MARK: Right-click menu

    func menu(for item: DockModel.Item) -> NSMenu {
        let menu = NSMenu()
        let app = model?.runningApp(item)
        if let app {
            let windows = AppWindows.list(app)
            for w in windows {
                let mi = DockMenuItem(w.minimized ? "\(w.title) (minimized)" : w.title) { AppWindows.raise(w, of: app) }
                menu.addItem(mi)
            }
            if windows.isEmpty && !AXIsProcessTrusted() {
                menu.addItem(DockMenuItem("Give access to list windows…") { Permissions.openAccessibilitySettings() })
            }
            if menu.items.count > 0 { menu.addItem(.separator()) }
        }
        if let app, DiscordControl.isDiscord(item.bundleID) {
            menu.addItem(DockMenuItem("Mute or unmute") { DiscordControl.toggleMute(app) })
            menu.addItem(DockMenuItem("Deafen or undeafen") { DiscordControl.toggleDeafen(app) })
            menu.addItem(.separator())
        }
        if item.pinned {
            menu.addItem(DockMenuItem("Remove from Dock") { [weak self] in self?.model?.remove(item) })
        } else {
            menu.addItem(DockMenuItem("Keep in Dock") { [weak self] in self?.model?.keep(item) })
        }
        menu.addItem(DockMenuItem("Show in Finder") { [weak self] in self?.model?.showInFinder(item) })
        if app != nil {
            menu.addItem(.separator())
            menu.addItem(DockMenuItem("Hide") { [weak self] in self?.model?.hide(item) })
            menu.addItem(DockMenuItem("Quit") { [weak self] in self?.model?.quit(item) })
        } else {
            menu.addItem(DockMenuItem("Open") { [weak self] in self?.model?.open(item) })
        }
        // One step back to the macOS Dock, just as it was. Settings > Dock turns this dock on again.
        menu.addItem(.separator())
        menu.addItem(DockMenuItem("Switch to the macOS Dock") { DockSettings.shared.enabled = false })
        return menu
    }
}

/// A menu item that runs a closure.
final class DockMenuItem: NSMenuItem {
    private let run: () -> Void
    init(_ title: String, _ run: @escaping () -> Void) {
        self.run = run
        super.init(title: title, action: #selector(fire), keyEquivalent: "")
        target = self
    }
    required init(coder: NSCoder) { fatalError() }
    @objc private func fire() { run() }
}

/// The dock's window: above app windows like the macOS Dock, on every Space, and never
/// the active app, so the app you're in keeps its menus and focus.
private final class DockPanel: NSPanel {
    init<V: View>(content: V) {
        super.init(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        isFloatingPanel = true
        level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.dockWindow)))
        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        hidesOnDeactivate = false
        isMovable = false
        becomesKeyOnlyIfNeeded = true
        collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary, .ignoresCycle]
        let host = FirstClickHostingView(rootView: content)
        host.sizingOptions = []
        contentView = host
    }
    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }
}

/// A strip two points tall along the bottom edge, under where the dock sits. The pointer
/// reaching it (or a file dragged onto it) brings the dock up. It does nothing otherwise.
private final class EdgeStrip: NSPanel {
    init(_ reached: @escaping () -> Void) {
        super.init(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.dockWindow)) + 1)
        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        hidesOnDeactivate = false
        collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary, .ignoresCycle]
        let v = StripView()
        v.reached = reached
        contentView = v
    }
    override var canBecomeKey: Bool { false }

    private final class StripView: NSView {
        var reached: () -> Void = {}
        private var area: NSTrackingArea?
        override init(frame: NSRect) {
            super.init(frame: frame)
            registerForDraggedTypes([.fileURL])
        }
        required init?(coder: NSCoder) { nil }
        override func updateTrackingAreas() {
            super.updateTrackingAreas()
            if let area { removeTrackingArea(area) }
            let a = NSTrackingArea(rect: bounds, options: [.mouseEnteredAndExited, .activeAlways, .inVisibleRect],
                                   owner: self, userInfo: nil)
            addTrackingArea(a)
            area = a
        }
        override func mouseEntered(with event: NSEvent) { reached() }
        override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
            reached()
            return []
        }
        // An empty view draws nothing; a clear fill keeps it hit-testable.
        override func draw(_ dirtyRect: NSRect) {
            NSColor.black.withAlphaComponent(0.002).setFill()
            dirtyRect.fill()
        }
    }
}
