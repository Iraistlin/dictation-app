import AppKit
import Combine
import SwiftUI

/// The window that holds the notch. It sits at the top of the built-in display,
/// above the menu bar, and never makes Dictation the active app, so the app
/// you're working in keeps its menus and focus.
///
/// The window is larger than the notch so it can grow; everywhere outside the
/// black shape lets clicks through to whatever is underneath.
final class NotchPanel: NSPanel {
    let model: NotchModel
    private var monitors: [Any] = []
    private var bag = Set<AnyCancellable>()
    private var hoverWork: DispatchWorkItem?
    private var leaveWork: DispatchWorkItem?
    /// Follows the pointer while Nook itself is the active app (a note or the
    /// Settings window in front). macOS sends global mouse-moved events only
    /// while another app is active, and the local ones go to the front window,
    /// so without this the notch stops reacting until you switch apps.
    private var activePoll: Timer?
    /// The drag pasteboard's count when the mouse last went down, so a file
    /// dragged onto the closed notch can open the Tray.
    private var dragCountAtDown = NSPasteboard(name: .drag).changeCount
    /// Roomy enough that the widest tab's overshoot (Tools, about 835 wide) never reaches the edge.
    private static let canvas = CGSize(width: 900, height: 600)

    init(dictator: Dictator) {
        let screen = NotchGeometry.preferredScreen()
        Demo.fillIn()
        model = NotchModel(pill: dictator.pill.model,
                           geometry: Demo.on ? .preview : screen.map(NotchGeometry.of) ?? .preview,
                           live: !Demo.on)
        super.init(contentRect: NSRect(origin: .zero, size: Self.canvas),
                   styleMask: [.borderless, .nonactivatingPanel],
                   backing: .buffered, defer: false)
        isFloatingPanel = true
        // Above the menu bar, so the notch covers it as it grows.
        level = NSWindow.Level(rawValue: NSWindow.Level.mainMenu.rawValue + 3)
        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        hidesOnDeactivate = false
        isMovable = false
        becomesKeyOnlyIfNeeded = true
        ignoresMouseEvents = true
        collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary, .ignoresCycle]
        let host = FirstClickHostingView(rootView: NotchRoot(model: model)
            .environmentObject(dictator)
            .environmentObject(AppSettings.shared)
            .environmentObject(ModelStore.shared)
            .environmentObject(History.shared)
            .environmentObject(NotchSettings.shared)
            .environment(\.colorScheme, .dark))
        // The window's frame is set by place() alone; never let the notch's size resize it,
        // or the window grows from its bottom corner and the notch slides off the top edge.
        host.sizingOptions = []
        contentView = host
        place()

        NotificationCenter.default.addObserver(
            self, selector: #selector(screensChanged),
            name: NSApplication.didChangeScreenParametersNotification, object: nil)
        model.$isOpen.removeDuplicates().sink { [weak self] open in
            DispatchQueue.main.async { self?.openChanged(open) }
        }.store(in: &bag)
        startMonitors()
        NotchActions.close = { [weak self] in
            guard let self else { return }
            self.model.close()
            if self.isVisible { self.steppedAside = true }
            self.orderOut(nil)
        }
        NotchActions.comeBack = { [weak self] in
            guard let self, self.steppedAside else { return }
            self.steppedAside = false
            self.orderFrontRegardless()
        }
        NotchActions.isOpen = { [weak self] in self?.model.isOpen ?? false }
    }

    override var canBecomeKey: Bool { model.isOpen }
    override var canBecomeMain: Bool { false }

    func show() { orderFrontRegardless() }

    /// True while a prompt has taken the notch off the screen.
    private var steppedAside = false

    // MARK: Placement

    @objc private func screensChanged() { place() }

    private func place() {
        guard let screen = NotchGeometry.preferredScreen() else { return }
        let g = Demo.on ? NotchGeometry.preview : NotchGeometry.of(screen)
        if g != model.geometry { model.geometry = g }
        let f = screen.frame
        setFrame(NSRect(x: f.midX - Self.canvas.width / 2, y: f.maxY - Self.canvas.height,
                        width: Self.canvas.width, height: Self.canvas.height), display: true)
    }

    private var screenFrame: NSRect { NotchGeometry.preferredScreen()?.frame ?? frame }

    // MARK: Pointer

    private func startMonitors() {
        let nc = NotificationCenter.default
        nc.addObserver(self, selector: #selector(appActivity), name: NSApplication.didBecomeActiveNotification, object: nil)
        nc.addObserver(self, selector: #selector(appActivity), name: NSApplication.didResignActiveNotification, object: nil)
        let moves: NSEvent.EventTypeMask = [.mouseMoved, .leftMouseDragged]
        if let m = NSEvent.addGlobalMonitorForEvents(matching: moves, handler: { [weak self] _ in self?.pointerMoved() }) {
            monitors.append(m)
        }
        if let m = NSEvent.addLocalMonitorForEvents(matching: moves, handler: { [weak self] e in self?.pointerMoved(); return e }) {
            monitors.append(m)
        }
        // A click anywhere else closes it.
        if let m = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown], handler: { [weak self] _ in
            guard let self = self else { return }
            self.dragCountAtDown = NSPasteboard(name: .drag).changeCount
            guard self.model.isOpen else { return }
            if !self.model.hitRect(in: self.screenFrame).contains(NSEvent.mouseLocation) { self.model.close() }
        }) { monitors.append(m) }
        // The same for a click in one of Nook's own windows, like a note.
        if let m = NSEvent.addLocalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown], handler: { [weak self] e in
            guard let self = self, e.window !== self, self.model.isOpen else { return e }
            if !self.model.hitRect(in: self.screenFrame).contains(NSEvent.mouseLocation) { self.model.close() }
            return e
        }) { monitors.append(m) }
        // Esc closes it while it has the keyboard.
        if let m = NSEvent.addLocalMonitorForEvents(matching: .keyDown, handler: { [weak self] e in
            guard let self = self, e.keyCode == 53, self.isKeyWindow, self.model.isOpen else { return e }
            if !self.model.menus.query.isEmpty { self.model.menus.query = ""; return nil }
            self.model.close()
            return nil
        }) { monitors.append(m) }
    }

    @objc private func appActivity() {
        activePoll?.invalidate()
        activePoll = nil
        pointerMoved()
        guard NSApp.isActive else { return }
        // About 20 checks a second, only while a Nook window is in front.
        let t = Timer(timeInterval: 0.05, repeats: true) { [weak self] _ in self?.pointerMoved() }
        t.tolerance = 0.02
        RunLoop.main.add(t, forMode: .common)
        activePoll = t
    }

    private func pointerMoved() {
        let inside = model.hitRect(in: screenFrame).contains(NSEvent.mouseLocation)
        if ignoresMouseEvents == inside { ignoresMouseEvents = !inside }
        guard inside != model.hovering else { return }
        model.hovering = inside
        let s = model.settings
        if inside {
            leaveWork?.cancel()
            // Dragging something onto the notch opens the Tray to keep it or send it.
            let trayOnHome = s.onHome(.tray)
            let dragging = NSEvent.pressedMouseButtons & 1 != 0
                && NSPasteboard(name: .drag).changeCount != dragCountAtDown
            if dragging, s.isShown(.tray) || trayOnHome {
                DropSend.shared.begin()
                guard !model.isOpen else { return }
                s.tap()
                model.open(trayOnHome ? .home : .tray)
                return
            }
            guard !model.isOpen else { return }
            // The notch grows a little (see NotchModel.resize) with a tap you feel on the trackpad.
            s.tap()
            guard s.openStyle == .hover else { return }
            // While dictating, hovering shows the live words instead of opening.
            if case .listening = model.activity { return }
            if model.activity == .working { return }
            let w = DispatchWorkItem { [weak self] in
                guard let self = self, self.model.hovering else { return }
                self.model.open()
            }
            hoverWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + s.openDelay.seconds, execute: w)
        } else {
            hoverWork?.cancel()
            guard model.isOpen, !model.pinned else { return }
            let w = DispatchWorkItem { [weak self] in
                guard let self = self, !self.model.hovering, !self.model.pinned else { return }
                self.model.close()
            }
            leaveWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + s.stayOpen.seconds, execute: w)
        }
    }

    // MARK: Right-click menu

    private func showMenu(for event: NSEvent) {
        let menu = NSMenu()
        menu.autoenablesItems = false
        func add(_ title: String, _ action: Selector) {
            let item = NSMenuItem(title: title, action: action, keyEquivalent: "")
            item.target = self
            menu.addItem(item)
        }
        // Right-clicking Home: the widget list first. (This menu takes every right-click,
        // so the board's own menu never showed, and Edit Widgets was out of reach.)
        if model.isOpen, model.tab == .home, !model.controls {
            let board = WidgetBoard.home
            add(board.editing ? "Done Editing Widgets" : "Edit Widgets…", #selector(editWidgets))
            menu.addItem(.separator())
        }
        // Pick what each side of the closed notch shows, right here.
        let s = model.settings
        for (title, side, current) in [("Left Side", "left", s.leftEar), ("Right Side", "right", s.rightEar)] {
            let sub = NSMenu()
            for e in NotchSettings.Ear.allCases {
                let item = NSMenuItem(title: e.title, action: #selector(setEar(_:)), keyEquivalent: "")
                item.target = self
                item.representedObject = "\(side):\(e.rawValue)"
                item.state = e == current ? .on : .off
                item.image = NSImage(systemSymbolName: e.icon, accessibilityDescription: nil)
                sub.addItem(item)
            }
            let parent = NSMenuItem(title: title, action: nil, keyEquivalent: "")
            parent.submenu = sub
            menu.addItem(parent)
        }
        add("Customize Closed Notch…", #selector(editClosed))
        menu.addItem(.separator())
        add("Edit Tabs…", #selector(editTabs))
        add("Nook Settings…", #selector(openSettings))
        menu.addItem(.separator())
        add("Quit Nook", #selector(quitApp))
        if let view = contentView { NSMenu.popUpContextMenu(menu, with: event, for: view) }
    }

    @objc private func editWidgets() {
        let board = WidgetBoard.home
        board.editing.toggle()
        model.pinned = board.editing
    }
    @objc private func editTabs() { model.openSettings(.tabs) }
    @objc private func editClosed() { model.openSettings(.closed) }
    @objc private func setEar(_ sender: NSMenuItem) {
        guard let tag = sender.representedObject as? String else { return }
        let parts = tag.split(separator: ":").map(String.init)
        guard parts.count == 2, let e = NotchSettings.Ear(rawValue: parts[1]) else { return }
        if parts[0] == "left" { model.settings.leftEar = e } else { model.settings.rightEar = e }
    }
    @objc private func openSettings() { model.openSettings(.general) }
    @objc private func quitApp() { (NSApp.delegate as? AppDelegate)?.quit() }

    /// Takes the keyboard when clicked into (to type a search), and gives it back on close.
    override func sendEvent(_ event: NSEvent) {
        if event.type == .rightMouseDown {
            showMenu(for: event)
            return
        }
        if event.type == .leftMouseDown, model.isOpen {
            model.pinned = true
            if !isKeyWindow { makeKey() }
        }
        super.sendEvent(event)
    }

    private func openChanged(_ open: Bool) {
        if !open && isKeyWindow {
            // Hand the keyboard back to the app underneath without a flicker of the notch.
            orderOut(nil)
            orderFrontRegardless()
        }
        if !open { ignoresMouseEvents = !model.hitRect(in: screenFrame).contains(NSEvent.mouseLocation) }
    }

    deinit {
        monitors.forEach { NSEvent.removeMonitor($0) }
    }
}

/// Takes the first click even though Dictation isn't the active app, so one
/// click on a tab or a menu item does it.
final class FirstClickHostingView<Content: View>: NSHostingView<Content> {
    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }
}
