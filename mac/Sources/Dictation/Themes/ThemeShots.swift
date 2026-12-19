import AppKit
import SwiftUI

/// `Dictation --theme-shots <dir>` draws each theme on a whole desktop (its wallpaper, the
/// menu bar, the notch and the dock) and saves PNGs, then exits. Nothing is saved to
/// settings, and the real wallpaper and Dock are left alone. Set `NOOK_THEMES_DIR` to
/// mac/Support/Themes when running a bare build.
enum ThemeShots {
    static let screen = CGSize(width: 1470, height: 956)
    static let menuBar: CGFloat = 37

    private enum NotchState { case closed, home, tray }

    private struct Shot {
        let name: String
        let notch: NotchState
        var home: [WidgetKind] = [.music, .meeting, .battery]
        var dock: [WidgetKind] = [.worldClock, .timer, .battery, .calendar]
        var popup: WidgetKind? = nil
    }

    private static let shots: [Shot] = [
        Shot(name: "1-desktop", notch: .closed),
        Shot(name: "2-notch-home", notch: .home),
        Shot(name: "3-notch-more-widgets", notch: .home, home: [.calendar, .weather, .todos]),
        Shot(name: "4-notch-timer-focus", notch: .home, home: [.timer, .focusLog, .worldClock]),
        Shot(name: "5-dock-widget-open", notch: .closed, popup: .calendar),
        Shot(name: "6-notch-tray", notch: .tray),
        Shot(name: "7-dock-more-widgets", notch: .closed, dock: [.music, .todos, .focusLog]),
        Shot(name: "8-dock-notes-weather", notch: .closed, dock: [.note, .messages, .weather]),
    ]

    static func run(dir: String) -> Int32 {
        let out = URL(fileURLWithPath: dir)
        try? FileManager.default.createDirectory(at: out, withIntermediateDirectories: true)
        let app = NSApplication.shared
        app.setActivationPolicy(.accessory)
        fillWithSamples()
        let dictator = Dictator()
        let dock = DockModel()
        let state = DockController.State()
        state.shown = true
        state.side = 52
        let dockWidgets = WidgetBoard.dock.kinds
        let homeWidgets = WidgetBoard.home.kinds
        defer {
            WidgetBoard.dock.preview(dockWidgets)
            WidgetBoard.home.preview(homeWidgets)
        }
        SetupCard.hideForPreview = true
        var ok = true
        let every = "pixel,fantasy,cyberpunk,scriptorium,christmas,japan,standard"
        let themes = (ProcessInfo.processInfo.environment["NOOK_THEME_SHOTS"] ?? every)
            .split(separator: ",").compactMap { NookTheme(rawValue: String($0)) }
        for theme in themes {
            ThemeStore.shared.preview(theme)
            for shot in shots {
                WidgetBoard.home.preview(shot.home)
                WidgetBoard.dock.preview(shot.dock)
                let view = desktop(theme: theme, shot: shot, dock: dock, state: state)
                    .environmentObject(dictator)
                    .environmentObject(AppSettings.shared)
                    .environmentObject(ModelStore.shared)
                    .environmentObject(History.shared)
                    .environmentObject(NotchSettings.shared)
                    .environment(\.colorScheme, .dark)
                autoreleasepool {
                    if !shoot(view, to: out.appendingPathComponent("\(theme.rawValue)-\(shot.name).png")) { ok = false }
                }
            }
        }
        ThemeStore.shared.preview(.standard)
        SetupCard.hideForPreview = false
        return ok ? 0 : 1
    }

    private static func fillWithSamples() {
        NowPlaying.shared.preview()
        NextMeeting.shared.preview()
        BatteryMonitor.shared.preview(BatteryState(percent: 76, charging: false, onPower: false, minutesLeft: 312))
        FileTray.shared.preview()
        ClipboardHistory.shared.preview()
        NookNotes.shared.preview()
        NookTimer.shared.preview(.focus)
        FocusLog.shared.preview()
        MessagesReader.shared.preview()
        WeatherReader.shared.preview()
    }

    @ViewBuilder
    private static func desktop(theme: NookTheme, shot: Shot, dock: DockModel, state: DockController.State,
                                size: CGSize = screen, live: Bool = false) -> some View {
        let w = size.width, h = size.height
        ZStack(alignment: .top) {
            wallpaper(theme).frame(width: w, height: h).clipped()
            if live {
                // The live wallpaper's touches, placed as the desktop window places them.
                AmbientOverlay(spots: AmbientSlot.wallpaper(theme), picture: AmbientSlot.pictureSize).frame(width: w, height: h)
            }
            // The menu bar: the wallpaper shows through, a little shaded, as on macOS.
            menuBarStrip.frame(width: w, height: menuBar)
            // The camera housing the notch hides behind.
            NotchShape(top: 6, bottom: 10).fill(Color.black).frame(width: 185 + 12, height: 32)
            NotchRoot(model: notchModel(shot.notch))
                .frame(width: 900, height: 600)
            VStack(spacing: 0) {
                Spacer(minLength: 0)
                if let k = shot.popup {
                    let size = DockWidgetPopup.size(k)
                    DockWidgetPanel(kind: k, content: size)
                        .frame(width: size.width + 2 * DockWidgetPopup.padding + 60,
                               height: size.height + 2 * DockWidgetPopup.padding + 60)
                        .offset(x: 90)
                        .padding(.bottom, -18)
                }
                DockView(model: dock, state: state)
                    .frame(width: w, height: 52 * 1.45 + DockView.pad * 2 + 48 + DockController.bottomGap)
            }
            .frame(width: w, height: h)
        }
        .frame(width: w, height: h)
    }

    private static var menuBarStrip: some View {
        HStack(spacing: 18) {
            Image(systemName: "applelogo")
            Text("Finder").fontWeight(.bold)
            Text("File")
            Text("Edit")
            Text("View")
            Spacer()
            Image(systemName: "wifi")
            Image(systemName: "battery.75percent")
            Text("Wed 1:42 PM")
        }
        .font(.system(size: 13))
        .foregroundColor(.white)
        .padding(.horizontal, 18)
        .background(Color.black.opacity(0.18))
    }

    @ViewBuilder
    private static func wallpaper(_ theme: NookTheme) -> some View {
        if let img = wallpaperImage(theme) {
            Image(nsImage: img)
                .resizable()
                .interpolation(theme == .pixel ? .none : .high)
                .aspectRatio(contentMode: .fill)
        } else {
            // Nook's own look has no wallpaper: the same gradient as the build's notch pictures.
            LinearGradient(colors: [Color(red: 0.24, green: 0.32, blue: 0.62), Color(red: 0.55, green: 0.33, blue: 0.55)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    /// Each wallpaper is read once, so seven themes' pictures don't pile up large images.
    private static var wallpapers: [NookTheme: NSImage] = [:]

    private static func wallpaperImage(_ theme: NookTheme) -> NSImage? {
        if let img = wallpapers[theme] { return img }
        guard let file = theme.wallpaper, let url = ThemeStore.folder?.appendingPathComponent(file),
              let img = NSImage(contentsOf: url) else { return nil }
        wallpapers[theme] = img
        return img
    }

    private static func notchModel(_ s: NotchState) -> NotchModel {
        let pill = PillModel()
        let m = NotchModel(pill: pill, menus: MenuReader.preview(), geometry: .preview, live: false)
        switch s {
        case .closed: break
        case .home: m.previewOpen(.home)
        case .tray: m.previewOpen(.tray)
        }
        return m
    }

    private static func shoot<V: View>(_ view: V, to url: URL) -> Bool {
        let host = NSHostingView(rootView: view)
        host.frame = NSRect(origin: .zero, size: screen)
        let w = NSWindow(contentRect: host.frame, styleMask: [.borderless], backing: .buffered, defer: false)
        w.isReleasedWhenClosed = false
        w.appearance = NSAppearance(named: .darkAqua)
        w.contentView = host
        w.setFrameOrigin(NSPoint(x: 0, y: 0))
        w.orderFrontRegardless()
        // Long enough for the notch's open animation to finish even on a slow, shared Mac.
        RunLoop.main.run(until: Date().addingTimeInterval(2.5))
        defer { w.orderOut(nil) }
        host.layoutSubtreeIfNeeded()
        // Twice the points, like a Retina screen, so the pictures stay sharp when cropped.
        guard let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(screen.width * 2),
                                         pixelsHigh: Int(screen.height * 2), bitsPerSample: 8,
                                         samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                                         colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)
        else { return false }
        rep.size = host.bounds.size
        host.cacheDisplay(in: host.bounds, to: rep)
        guard let png = rep.representation(using: .png, properties: [:]) else { return false }
        return (try? png.write(to: url)) != nil
    }
}

// MARK: Motion demo

/// `Dictation --motion-demo <theme> <seconds>` shows the theme's desktop (wallpaper, open notch,
/// dock with the clock, battery, weather, timer and note) in an ordinary window filling the
/// screen, then quits. The build machine measures it with `NOOK_ALIVE=0` and `=1` and films it,
/// because a CI Mac shows no real dock. Nothing is saved to settings.
extension ThemeShots {
    static func demo(theme: NookTheme, seconds: Double) -> Int32 {
        let app = NSApplication.shared
        app.setActivationPolicy(.regular)
        fillWithSamples()
        let code = Int(ProcessInfo.processInfo.environment["NOOK_WEATHER_CODE"] ?? "") ?? 63
        WeatherReader.shared.preview(code: code)
        ThemeStore.shared.preview(theme)
        // `NOOK_DEMO_CLOSED=1` keeps the notch shut, so the whole wallpaper shows.
        let closed = ProcessInfo.processInfo.environment["NOOK_DEMO_CLOSED"] == "1"
        let shot = Shot(name: "demo", notch: closed ? .closed : .home, home: [.music, .battery, .timer],
                        dock: [.worldClock, .battery, .weather, .timer, .note])
        WidgetBoard.home.preview(shot.home)
        WidgetBoard.dock.preview(shot.dock)
        SetupCard.hideForPreview = true
        let dock = DockModel()
        let state = DockController.State()
        state.shown = true
        state.side = 52
        let frame = NSScreen.main?.frame ?? NSRect(origin: .zero, size: screen)
        let view = desktop(theme: theme, shot: shot, dock: dock, state: state, size: frame.size,
                           live: Ambience.shared.liveWallpaper)
            .environmentObject(Dictator())
            .environmentObject(AppSettings.shared)
            .environmentObject(ModelStore.shared)
            .environmentObject(History.shared)
            .environmentObject(NotchSettings.shared)
            .environment(\.colorScheme, .dark)
        let window = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
        // Above the build machine's own menu bar and Dock, so Nook's dock shows.
        window.level = .screenSaver
        window.isReleasedWhenClosed = false
        window.contentView = NSHostingView(rootView: view)
        window.setFrame(frame, display: true)
        window.orderFrontRegardless()
        app.activate(ignoringOtherApps: true)
        let a = Ambience.shared
        let line = "motion demo \(theme.rawValue): alive \(a.alive), running \(a.running), low power "
            + "\(ProcessInfo.processInfo.isLowPowerModeEnabled), reduce motion "
            + "\(NSWorkspace.shared.accessibilityDisplayShouldReduceMotion)\n"
        FileHandle.standardError.write(Data(line.utf8))
        // Previews save nothing, so quitting straight away leaves settings as they were.
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds) { exit(0) }
        app.run()
        return 0
    }
}
