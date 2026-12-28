import AppKit
import AVFoundation
import Combine
import ServiceManagement
import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
    let dictator = Dictator()
    private var statusItem: NSStatusItem!
    /// The notch: the app's home. Nil in the old menu bar mode.
    private(set) var notch: NotchPanel?
    private var window: NSWindow?
    private var bag = Set<AnyCancellable>()
    private var trustTimer: Timer?
    private var wasTrusted = Inserter.hasAccessibility

    func applicationDidFinishLaunching(_ notification: Notification) {
        if Mover.offerIfNeeded() { return } // reopening from Applications
        ModelStore.shared.removeLeftovers()
        ModelStore.text.removeLeftovers()
        // Quit any other running copy first, so an old one in Downloads can go in the Trash.
        OtherCopies.offerToQuit { Leftovers.offerOncePerBuild() }
        LoginItem.pointAtThisCopy()
        MicWatcher.start()
        Updater.shared.isBusy = { [weak self] in self?.dictator.phase != .idle }
        Demo.showPill(dictator.pill)
        Updater.shared.start()
        DiscordTest.startIfAsked()
        WallpaperTest.startIfAsked()
        DropTest.startIfAsked()
        VolumeTest.startIfAsked()
        SongTest.startIfAsked()
        if NotchSettings.shared.useNotch {
            // The notch replaces the menu bar icon and the Dictation window.
            notch = NotchPanel(dictator: dictator)
            notch?.show()
            DockWidgetPopup.shared.dictator = dictator
            DockController.shared.start()
            AmbientWallpaper.shared.start()
        } else {
            statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
            setIcon(recording: false)
            let menu = NSMenu()
            menu.delegate = self
            statusItem.menu = menu
        }

        dictator.startHotkey()
        AppSettings.shared.$hotkey.dropFirst().sink { [weak self] _ in
            DispatchQueue.main.async { self?.dictator.startHotkey() }
        }.store(in: &bag)
        dictator.$phase.sink { [weak self] p in
            self?.setIcon(recording: p.isRecording)
        }.store(in: &bag)

        // Key monitors only start working once Accessibility is on; restart them when it flips.
        // macOS announces Accessibility changes, so the app only looks when told; a slow check
        // runs just until it's first turned on, in case that notice is missed.
        DistributedNotificationCenter.default().addObserver(
            forName: Notification.Name("com.apple.accessibility.api"), object: nil, queue: .main
        ) { [weak self] _ in
            // The new value lands a moment after the notice.
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { self?.checkTrust() }
        }
        if !wasTrusted {
            trustTimer = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] _ in self?.checkTrust() }
        }

        // No speech model at launch: it loads when you start dictating, so the app idles small.
        // (Not on the build machine, which measures the app at rest with the window closed.)
        let ci = ProcessInfo.processInfo.environment["CI"] != nil
        if !ci && (!AppSettings.shared.setupDone || !ModelStore.shared.hasModel || !Inserter.hasAccessibility) {
            showMainWindow()
        }
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        showMainWindow()
        return true
    }

    private func setIcon(recording: Bool) {
        let name = recording ? "mic.fill" : "mic"
        let img = NSImage(systemSymbolName: name, accessibilityDescription: "Nook")
        img?.isTemplate = true
        statusItem?.button?.image = img
        statusItem?.button?.contentTintColor = recording ? .systemRed : nil
    }

    // MARK: Menu

    @objc private func findOldFiles() {
        Leftovers.checkNow()
    }

    /// Quit always works: if anything holds up a normal quit for more than a
    /// moment (a stuck mic, a model still loading), exit anyway.
    private func checkTrust() {
        let now = Inserter.hasAccessibility
        if now && !wasTrusted { dictator.startHotkey() }
        wasTrusted = now
        if now {
            trustTimer?.invalidate()
            trustTimer = nil
        }
    }

    @objc func quit() {
        DispatchQueue.global().asyncAfter(deadline: .now() + 1.5) { exit(0) }
        NSApp.terminate(nil)
    }

    func menuNeedsUpdate(_ menu: NSMenu) {
        menu.removeAllItems()
        let s = AppSettings.shared
        let recording = dictator.phase.isRecording
        let hint = NSMenuItem(title: "Hold \(s.hotkey.shortLabel) to dictate", action: nil, keyEquivalent: "")
        hint.isEnabled = false
        menu.addItem(hint)
        menu.addItem(withTitle: recording ? "Finish dictation" : "Start dictation", action: #selector(toggleDictation), keyEquivalent: "")
            .target = self
        menu.addItem(.separator())

        let micMenu = NSMenu()
        // An empty UID stands for the system default.
        micMenu.addItem(makeMicItem("System default" + (Mics.defaultInput().map { " (\($0.name))" } ?? ""), uid: ""))
        for m in Mics.all() {
            micMenu.addItem(makeMicItem(m.name, uid: m.uid))
        }
        let micItem = NSMenuItem(title: "Microphone", action: nil, keyEquivalent: "")
        micItem.submenu = micMenu
        menu.addItem(micItem)

        if let last = History.shared.entries.first {
            let preview = last.text.count > 40 ? String(last.text.prefix(40)) + "…" : last.text
            let item = NSMenuItem(title: "Copy last: \(preview)", action: #selector(copyLast), keyEquivalent: "")
            item.target = self
            menu.addItem(item)
        }
        menu.addItem(.separator())
        menu.addItem(withTitle: "Open Nook…", action: #selector(openWindow), keyEquivalent: ",").target = self
        menu.addItem(withTitle: "Find Old Nook Files…", action: #selector(findOldFiles), keyEquivalent: "").target = self
        menu.addItem(withTitle: "Quit Nook", action: #selector(quit), keyEquivalent: "q").target = self
    }

    private func makeMicItem(_ title: String, uid: String) -> NSMenuItem {
        let item = NSMenuItem(title: title, action: #selector(pickMic(_:)), keyEquivalent: "")
        item.target = self
        item.representedObject = uid
        item.state = AppSettings.shared.micUID == uid ? .on : .off
        return item
    }

    @objc private func toggleDictation() { dictator.toggleFromMenu() }
    @objc private func openWindow() { showMainWindow() }

    @objc private func pickMic(_ sender: NSMenuItem) {
        AppSettings.shared.micUID = (sender.representedObject as? String) ?? ""
    }

    @objc private func copyLast() {
        if let t = History.shared.entries.first?.text { Inserter.setClipboard(t, transient: false) }
    }

    // MARK: Window

    func showMainWindow() {
        if let notch = notch {
            // Opens on the Dictation tab and stays open until you click elsewhere or press Esc.
            notch.model.open(.dictation, pin: true)
            return
        }
        if window == nil {
            let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 860, height: 600),
                             styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
                             backing: .buffered, defer: false)
            w.title = "Nook"
            w.titleVisibility = .hidden
            w.titlebarSeparatorStyle = .none
            w.isReleasedWhenClosed = false
            w.center()
            w.contentView = NSHostingView(rootView: MainView()
                .environmentObject(dictator)
                .environmentObject(AppSettings.shared)
                .environmentObject(ModelStore.shared)
                .environmentObject(History.shared))
            w.contentMinSize = NSSize(width: 760, height: 520)
            w.setFrameAutosaveName("DictationWindow")
            window = w
        }
        NSApp.activate(ignoringOtherApps: true)
        window?.makeKeyAndOrderFront(nil)
    }
}

/// Permission checks and the System Settings pages that turn them on.
enum Permissions {
    static var micStatus: AVAuthorizationStatus { AVCaptureDevice.authorizationStatus(for: .audio) }

    static func requestMic(_ done: @escaping (Bool) -> Void) {
        AVCaptureDevice.requestAccess(for: .audio) { ok in DispatchQueue.main.async { done(ok) } }
    }

    static func openMicSettings() {
        open("x-apple.systempreferences:com.apple.preference.security?Privacy_Microphone")
    }

    static func openAccessibilitySettings() {
        Inserter.promptForAccessibility()
        open("x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")
    }

    private static func open(_ s: String) {
        if let u = URL(string: s) { NSWorkspace.shared.open(u) }
    }
}

/// Opening at login, through macOS's own login items list.
enum LoginItem {
    static var isOn: Bool { SMAppService.mainApp.status == .enabled }

    static func set(_ on: Bool) throws {
        if on { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
    }

    /// If opening at login is on, register again from this copy the first time
    /// it runs from a new place in Applications, so macOS doesn't keep opening
    /// an older copy elsewhere. Only on a change, since macOS shows a notice.
    static func pointAtThisCopy() {
        let here = Mover.realBundleURL.path
        let key = "loginItemRegisteredPath"
        guard isOn, here.contains("/Applications/"),
              UserDefaults.standard.string(forKey: key) != here else { return }
        try? SMAppService.mainApp.unregister()
        try? SMAppService.mainApp.register()
        UserDefaults.standard.set(here, forKey: key)
    }
}
