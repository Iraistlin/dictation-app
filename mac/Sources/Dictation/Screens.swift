import AppKit
import SwiftUI

/// Draws the main window and the pill to PNG files, so each build comes with
/// pictures of how it looks. Nothing is saved to the user's history or settings.
enum Screens {
    static func run(dir: String) -> Int32 {
        let out = URL(fileURLWithPath: dir)
        try? FileManager.default.createDirectory(at: out, withIntermediateDirectories: true)
        let app = NSApplication.shared
        app.setActivationPolicy(.accessory)

        let now = Date()
        History.shared.loadPreview([
            HistoryEntry(date: now.addingTimeInterval(-600),
                         text: "Can we move the design review to Thursday afternoon? I want the new mockups in front of everyone before we lock the plan.",
                         raw: "", appName: "Slack", audioSeconds: 7, elapsedMs: 600),
            HistoryEntry(date: now.addingTimeInterval(-3_900),
                         text: "Remember to pick up the dry cleaning and grab milk on the way home.",
                         raw: "", appName: "Notes", audioSeconds: 4, elapsedMs: 380),
            HistoryEntry(date: now.addingTimeInterval(-90_000),
                         text: "Thanks for the quick turnaround. The numbers look right to me, so let's send it to the client tomorrow morning.",
                         raw: "", appName: "Mail", audioSeconds: 8, elapsedMs: 700),
        ])

        let dictator = Dictator()
        let draft = "Here's the plan for Friday.\nFirst, we finish the slides. Then we send them to Maya for a last look."
        var failed = false

        for dark in [false, true] {
            let mode = dark ? "dark" : "light"
            SetupCard.hideForPreview = true
            for (i, page) in MainView.Page.allCases.enumerated() {
                let view = MainView(page: page, draft: page == .dictate ? draft : "")
                let name = page.rawValue.lowercased().replacingOccurrences(of: " ", with: "-")
                if !shoot(view, dictator: dictator, dark: dark, to: out.appendingPathComponent("\(i + 1)-\(name)-\(mode).png")) {
                    failed = true
                }
            }
            SetupCard.hideForPreview = false
            if !shoot(MainView(), dictator: dictator, dark: dark, to: out.appendingPathComponent("0-first-run-\(mode).png")) {
                failed = true
            }
        }

        // A long dictation in the narrowest window: the action row drops to icons
        // and the text scrolls inside its panel.
        SetupCard.hideForPreview = true
        let long = Array(repeating: draft, count: 8).joined(separator: "\n\n")
        if !shoot(MainView(page: .dictate, draft: long), dictator: dictator, dark: true, width: 760,
                  to: out.appendingPathComponent("6-long-narrow-dark.png")) { failed = true }
        SetupCard.hideForPreview = false

        if !shootPill(to: out.appendingPathComponent("5-pill.png")) { failed = true }
        if !shootNotch(dictator: dictator, to: out) { failed = true }
        return failed ? 1 : 0
    }

    /// Puts the view in a real window, lets it lay out, and saves what it drew.
    private static func shoot<V: View>(_ view: V, dictator: Dictator, dark: Bool, width: CGFloat = 860, to url: URL) -> Bool {
        let root = view
            .environmentObject(dictator)
            .environmentObject(AppSettings.shared)
            .environmentObject(ModelStore.shared)
            .environmentObject(History.shared)
        let w = ActiveWindow(contentRect: NSRect(x: 0, y: 0, width: width, height: 600),
                         styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
                         backing: .buffered, defer: false)
        w.title = "Nook"
        w.titleVisibility = .hidden
        w.titlebarSeparatorStyle = .none
        w.isReleasedWhenClosed = false
        w.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
        w.contentView = NSHostingView(rootView: root)
        w.setFrameOrigin(NSPoint(x: 40, y: 40))
        NSApp.activate(ignoringOtherApps: true)
        w.makeKeyAndOrderFront(nil)
        settle(0.8)
        defer { w.orderOut(nil) }
        // The frame view holds the title bar too, so the picture looks like the window.
        guard let frameView = w.contentView?.superview else { return false }
        return save(frameView, to: url)
    }

    private static func shootPill(to url: URL) -> Bool {
        func model(_ phase: PillModel.Phase, mic: String = "") -> PillModel {
            let m = PillModel()
            m.phase = phase
            m.micName = mic
            m.startedAt = Date().addingTimeInterval(-12)
            m.levels = (0..<23).map { i in Float(0.15 + 0.6 * abs(sin(Double(i) * 0.7))) }
            return m
        }
        let rows: [(String, PillModel)] = [
            ("Holding the key", model(.listening(handsFree: false), mic: "AirPods Pro")),
            ("Hands-free", model(.listening(handsFree: true))),
            ("Writing", model(.working)),
            ("Pasted", model(.message("Pasted into Slack", isError: false))),
            ("A problem", model(.message("Didn't hear anything. Check the mic in Settings.", isError: true))),
        ]
        let view = VStack(alignment: .leading, spacing: 14) {
            ForEach(rows.indices, id: \.self) { i in
                HStack(spacing: 16) {
                    Text(rows[i].0)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.85))
                        .frame(width: 110, alignment: .trailing)
                    PillView(model: rows[i].1).frame(width: 440, height: 52, alignment: .leading)
                }
            }
        }
        .padding(28)
        .background(LinearGradient(colors: [Color(red: 0.24, green: 0.32, blue: 0.62), Color(red: 0.55, green: 0.33, blue: 0.55)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing))

        let host = NSHostingView(rootView: view)
        host.frame = NSRect(origin: .zero, size: host.fittingSize)
        let w = NSWindow(contentRect: host.frame, styleMask: [.borderless], backing: .buffered, defer: false)
        w.isReleasedWhenClosed = false
        w.contentView = host
        w.setFrameOrigin(NSPoint(x: 40, y: 40))
        w.orderFrontRegardless()
        settle(0.8)
        defer { w.orderOut(nil) }
        return save(host, to: url)
    }

    /// The notch in each state, over a desktop with a menu bar and the camera housing.
    private static func shootNotch(dictator: Dictator, to dir: URL) -> Bool {
        func make(_ setup: (NotchModel, PillModel) -> Void) -> NotchModel {
            let pill = PillModel()
            pill.startedAt = Date().addingTimeInterval(-12)
            pill.levels = (0..<23).map { i in Float(0.15 + 0.6 * abs(sin(Double(i) * 0.7))) }
            pill.pushedAt = nil
            pill.micName = "MacBook Air Microphone"
            let m = NotchModel(pill: pill, menus: MenuReader.preview(), geometry: .preview, live: false)
            setup(m, pill)
            return m
        }
        fillWithSamples()
        let notch = NotchSettings.shared
        let calendarWas = notch.showCalendar
        notch.showCalendar = true
        defer { notch.showCalendar = calendarWas }
        let open = CGSize(width: 820, height: 560)
        let closed = CGSize(width: 820, height: 130)
        let shots: [(String, NotchModel, CGSize)] = [
            ("notch-01-home", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-02-music-beside-notch", make { _, _ in }, closed),
            ("notch-03-music-hover", make { m, _ in m.hovering = true }, closed),
            ("notch-04-menus", make { m, _ in m.previewOpen(.menus) }, open),
            ("notch-05-menu-search", make { m, _ in m.previewOpen(.menus); m.menus.previewSearch("find") }, open),
            ("notch-06-dictation", make { m, _ in m.previewOpen(.dictation) }, open),
            ("notch-07-settings-notch", make { m, _ in m.settingsPage = .notch; m.previewOpen(.settings) }, open),
            ("notch-08-settings-tabs", make { m, _ in m.settingsPage = .tabs; m.previewOpen(.settings) }, open),
            ("notch-09-charging", make { m, _ in m.previewFlash(.charging(76)) }, closed),
            ("notch-10-listening", make { _, p in p.phase = .listening(handsFree: false) }, closed),
            ("notch-11-listening-hover", make { m, p in
                p.phase = .listening(handsFree: true)
                p.liveText = "move the design review to Thursday afternoon"
                m.hovering = true
            }, closed),
            ("notch-12-writing", make { _, p in p.phase = .working }, closed),
            ("notch-13-pasted", make { m, _ in m.previewFlash() }, closed),
            ("notch-14-problem", make { _, p in
                p.phase = .message("Heard nothing from AirPods Pro. Pick another mic in Settings, under Dictation.", isError: true)
            }, closed),
            ("notch-15-tray", make { m, _ in m.previewOpen(.tray) }, open),
            // Taken here, before a later board puts the Tray on Home and moves these to Home.
            ("notch-36-drop-to-send", make { m, _ in m.previewOpen(.tray) }, open),
            ("notch-37-drop-on-airdrop", make { m, _ in m.previewOpen(.tray) }, open),
            ("notch-16-settings-tray", make { m, _ in m.settingsPage = .tray; m.previewOpen(.settings) }, open),
            ("notch-17-widgets-editing", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-18-timer-beside-notch", make { _, _ in }, closed),
            ("notch-19-settings-closed", make { m, _ in m.settingsPage = .closed; m.previewOpen(.settings) }, open),
            ("notch-20-controls", make { m, _ in m.previewControls() }, open),
            ("notch-21-music-shared", make { _, _ in }, closed),
            ("notch-22-home-menu-bar-hidden", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-23-closed-charging", make { _, _ in }, closed),
            ("notch-24-new-widgets", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-25-more-widgets", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-26-tab-widgets", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-27-focus-log", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-28-extras", make { m, _ in m.settingsPage = .extras; m.previewOpen(.settings) }, open),
            ("notch-29-brightness", make { m, _ in m.previewFlash(.level(icon: "sun.max.fill", value: 0.62, text: "62%")) }, closed),
            ("notch-30-download", make { m, _ in
                m.previewFlash(.level(icon: "arrow.down.circle.fill", value: 0.42, text: "42%"))
            }, closed),
            ("notch-31-airpods", make { m, _ in m.previewFlash(.level(icon: "airpodspro", value: 0.8, text: "80%")) }, closed),
            ("notch-32-screenshot", make { m, _ in m.previewFlash(.notice(icon: "camera.viewfinder", text: "In Tray")) }, closed),
            ("notch-33-settings-widgets", make { m, _ in m.settingsPage = .widgets; m.previewOpen(.settings) }, open),
            ("notch-34-added-from-settings", make { m, _ in m.previewOpen(.home) }, open),
            ("notch-35-widget-sizes", make { m, _ in m.previewOpen(.home) }, open),
        ] + volumeShots(make, closed) + songShots(make, open)
        var ok = true
        SetupCard.hideForPreview = true
        defer { SetupCard.hideForPreview = false }
        defer { notch.previewMenuBarHidden(MenuBarHider.isHidden) }
        let musicWas = notch.musicSides
        defer { notch.musicSides = musicWas }
        defer { FeatureSettings.shared.widgetSizes = [:]; WidgetBoard.home.editing = false }
        for (name, model, size) in shots {
            prepare(name)
            let view = ZStack(alignment: .top) {
                LinearGradient(colors: [Color(red: 0.24, green: 0.32, blue: 0.62), Color(red: 0.55, green: 0.33, blue: 0.55)],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
                // The menu bar, and the camera housing the notch hides behind.
                Rectangle().fill(Color.white.opacity(0.22)).frame(height: 32)
                NotchShape(top: 6, bottom: 10).fill(Color.black).frame(width: 185 + 12, height: 32)
                NotchRoot(model: model)
            }
            .frame(width: size.width, height: size.height)
            .environmentObject(dictator)
            .environmentObject(AppSettings.shared)
            .environmentObject(ModelStore.shared)
            .environmentObject(History.shared)
            .environmentObject(NotchSettings.shared)
            .environment(\.colorScheme, .dark)

            let host = NSHostingView(rootView: view)
            host.frame = NSRect(origin: .zero, size: size)
            let w = NSWindow(contentRect: host.frame, styleMask: [.borderless], backing: .buffered, defer: false)
            w.isReleasedWhenClosed = false
            w.appearance = NSAppearance(named: .darkAqua)
            w.contentView = host
            w.setFrameOrigin(NSPoint(x: 40, y: 40))
            w.orderFrontRegardless()
            settle(1.0)
            if !save(host, to: dir.appendingPathComponent("\(name).png")) { ok = false }
            w.orderOut(nil)
        }
        return ok
    }

    /// The volume bar beside the closed notch, at a level and muted.
    private static func volumeShots(_ make: ((NotchModel, PillModel) -> Void) -> NotchModel,
                                    _ size: CGSize) -> [(String, NotchModel, CGSize)] {
        [("notch-38-volume", make { m, _ in m.previewFlash(.level(icon: "speaker.wave.2.fill", value: 0.62, text: "62%")) }, size),
         ("notch-39-volume-muted", make { m, _ in m.previewFlash(.level(icon: "speaker.slash.fill", value: -1, text: "Muted")) }, size)]
    }

    /// Name that song on Home beside Music: ready with a last song, listening, a song found,
    /// and the one-time setup.
    private static func songShots(_ make: ((NotchModel, PillModel) -> Void) -> NotchModel,
                                  _ size: CGSize) -> [(String, NotchModel, CGSize)] {
        ["notch-40-song-ready", "notch-41-song-listening", "notch-42-song-found", "notch-43-song-setup"]
            .map { ($0, make { m, _ in m.previewOpen(.home) }, size) }
    }

    private static func prepareSong(_ name: String) {
        let sample = SongFinder.Song(title: "Clair de Lune", artist: "Claude Debussy")
        switch name {
        case "notch-40-song-ready": SongFinder.shared.preview(.found(sample)); SongFinder.shared.preview(.idle)
        case "notch-41-song-listening": SongFinder.shared.preview(.listening)
        case "notch-42-song-found": SongFinder.shared.preview(.found(sample))
        case "notch-43-song-setup": SongFinder.shared.preview(.needsShortcut)
        default: return
        }
        WidgetBoard.home.preview([.song, .music])
    }

    /// Shared state that some pictures need, set just before each is taken.
    /// Sample music, meeting and battery, so Home has something to show.
    private static func fillWithSamples() {
        NowPlaying.shared.preview()
        NextMeeting.shared.preview()
        BatteryMonitor.shared.preview(BatteryState(percent: 76, charging: false, onPower: false, minutesLeft: 312))
        FileTray.shared.preview()
        ClipboardHistory.shared.preview()
        NookNotes.shared.preview()
    }

    private static func prepare(_ name: String) {
        let before: [String: () -> Void] = [
            "notch-17-tools": { NookTimer.shared.preview() },
            "notch-19-settings-closed": { NookTimer.shared.stop() },
            "notch-20-controls": { SystemControls.shared.preview() },
            "notch-21-music-shared": { NotchSettings.shared.musicSides = .share },
            "notch-22-home-menu-bar-hidden": {
                NotchSettings.shared.musicSides = .takeOver
                NotchSettings.shared.previewMenuBarHidden(true)
            },
            "notch-23-closed-charging": {
                NowPlaying.shared.previewStop()
                BatteryMonitor.shared.preview(BatteryState(percent: 100, charging: true, onPower: true, minutesLeft: nil))
            },
            "notch-36-drop-to-send": { DropSend.shared.preview(nil) },
            "notch-37-drop-on-airdrop": { DropSend.shared.preview(.airDrop) },
        ]
        DropSend.shared.previewEnd()
        before[name]?()
        setUpBoard(name)
        prepareSong(name)
    }

    /// What Home's widget board holds for each picture. This runs just before
    /// its picture is taken: the board is shared, so setting it while the list
    /// of pictures is built would leave every picture with the last board.
    private static func setUpBoard(_ name: String) {
        let board = WidgetBoard.home
        board.editing = name == "notch-17-widgets-editing" || name == "notch-35-widget-sizes"
        FeatureSettings.shared.widgetSizes = [:]
        switch name {
        case "notch-24-new-widgets": board.preview([.calendar, .worldClock, .capture])
        case "notch-25-more-widgets": board.preview([.timer, .todos, .discord])
        // Dictation and Tray on Home: their tabs leave the tab bar.
        case "notch-26-tab-widgets": board.preview([.dictation, .tray])
        case "notch-27-focus-log":
            FocusLog.shared.preview()
            board.preview([.focusLog, .timer])
        // The real way in: a switch in Settings adds the widget, and Home shows it with the plus after it.
        case "notch-34-added-from-settings":
            board.preview([.music, .meeting, .battery])
            board.set(.calendar, on: true)
        // Sizes: quick capture large, battery small, while editing (the S/M/L dot on each).
        case "notch-35-widget-sizes":
            board.preview([.capture, .discord, .battery])
            WidgetSize.set(.large, for: .capture)
            WidgetSize.set(.small, for: .battery)
        default: break
        }
    }

    private static func settle(_ seconds: TimeInterval) {
        RunLoop.main.run(until: Date().addingTimeInterval(seconds))
    }

    private static func save(_ view: NSView, to url: URL) -> Bool {
        view.layoutSubtreeIfNeeded()
        guard let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { return false }
        view.cacheDisplay(in: view.bounds, to: rep)
        guard let png = rep.representation(using: .png, properties: [:]) else { return false }
        do {
            try png.write(to: url)
            print("wrote \(url.lastPathComponent)")
            return true
        } catch {
            print("couldn't write \(url.lastPathComponent): \(error)")
            return false
        }
    }
}

/// Draws as the front window even when the app can't take focus (as on a build machine),
/// so the pictures show the colors you'd see.
private final class ActiveWindow: NSWindow {
    override var isKeyWindow: Bool { true }
    override var isMainWindow: Bool { true }
    override var canBecomeKey: Bool { true }
    override var canBecomeMain: Bool { true }
}
