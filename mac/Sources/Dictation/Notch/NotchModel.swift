import AppKit
import Combine

/// What the notch shows and how big it is. The panel and the view both read it.
final class NotchModel: ObservableObject {
    enum Tab: String, CaseIterable, Identifiable {
        case home, menus, tray, dictation, settings
        var id: String { rawValue }
        var title: String {
            switch self {
            case .home: return "Home"
            case .menus: return "Menus"
            case .tray: return "Tray"
            case .dictation: return "Dictation"
            case .settings: return "Settings"
            }
        }
        var icon: String {
            switch self {
            case .home: return "house.fill"
            case .menus: return "menubar.rectangle"
            case .tray: return "tray.full.fill"
            case .dictation: return "mic.fill"
            case .settings: return "gearshape.fill"
            }
        }
        /// How big the open notch is on this tab.
        var size: CGSize {
            switch self {
            case .home: return CGSize(width: 780, height: 248)
            case .menus: return CGSize(width: 720, height: 360)
            case .tray: return CGSize(width: 720, height: 292)
            case .dictation: return CGSize(width: 720, height: 500)
            case .settings: return CGSize(width: 720, height: 480)
            }
        }
    }

    /// The pages of the Settings tab.
    enum SettingsPage: String, CaseIterable, Hashable {
        case general = "General"
        case notch = "Notch"
        case closed = "Closed notch"
        case menuBar = "Menu bar"
        case home = "Home"
        case tray = "Tray"
        case widgets = "Widgets"
        case dock = "Dock"
        case tabs = "Tabs"
        case extras = "Extras"
        case dictation = "Dictation"
    }

    /// A short note shown beside the closed notch.
    enum Flash: Equatable {
        /// Dictated text was pasted.
        case done
        /// The charger went in.
        case charging(Int)
        /// The battery fell to the level set in Settings.
        case lowBattery(Int)
        /// A timer, focus session or break ended.
        case timerDone(NookTimer.Kind)
        /// An iMessage came in (the Messages widget is on Home). Who sent it.
        case newMessage(String)
        /// A short note: an icon and a word or two (a screenshot landed, AirDrop, a voice command ran).
        case notice(icon: String, text: String)
        /// A level with a small bar: brightness, a download, AirPods battery.
        case level(icon: String, value: Double, text: String)
    }

    @Published var geometry: NotchGeometry
    @Published private(set) var isOpen = false
    @Published var tab: Tab = .home
    @Published var settingsPage: SettingsPage = .general
    /// The pointer is over the notch.
    @Published var hovering = false
    /// Stays open when the pointer leaves: opened by the app, or clicked into to type.
    @Published var pinned = false
    @Published private(set) var flash: Flash?
    /// Wi-Fi, Bluetooth, sound and battery controls, opened from the status icons.
    @Published private(set) var controls = false
    /// A song just started and "When a song starts" is picked.
    @Published private(set) var musicBurst = false
    private var burstWork: DispatchWorkItem?
    /// What dictation is doing, mirrored from the pill's model.
    @Published private(set) var activity: PillModel.Phase = .hidden
    /// Size of the black shape right now (without its top flares).
    @Published private(set) var size: CGSize = .zero
    /// The last change of size made the notch bigger. Growing springs past its mark and
    /// settles; shrinking never dips below it, so the camera never peeks out.
    private(set) var grew = true

    let pill: PillModel
    let menus: MenuReader
    let settings = NotchSettings.shared
    let music = NowPlaying.shared
    let battery = BatteryMonitor.shared
    let timer = NookTimer.shared
    private var bag = Set<AnyCancellable>()
    private var flashWork: DispatchWorkItem?
    private var lastTab: Tab = .home

    /// Width of each side beside the camera while something shows there.
    static let ear: CGFloat = 78
    /// Height of the line under the notch that shows live words or a message.
    static let peekLine: CGFloat = 40

    /// `live` is false for pictures of the app, which shouldn't start the music or calendar readers.
    init(pill: PillModel, menus: MenuReader = MenuReader(), geometry: NotchGeometry, live: Bool = true) {
        self.pill = pill
        self.menus = menus
        self.geometry = geometry
        if let t = settings.openTo, settings.isShown(t) { tab = t } else { tab = settings.tabs.first ?? .settings }
        lastTab = tab
        pill.$phase.removeDuplicates().sink { [weak self] p in self?.dictationChanged(to: p) }.store(in: &bag)
        Publishers.CombineLatest4($geometry, $isOpen, $tab, $hovering)
            .combineLatest($activity, $flash, settings.$menuBarHidden)
            .sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }
            .store(in: &bag)
        Publishers.CombineLatest(music.$track.map { $0?.playing == true }.removeDuplicates(), settings.$liveActivities)
            .sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }
            .store(in: &bag)
        Publishers.CombineLatest(timer.$endsAt.map { $0 != nil }, timer.$pausedLeft.map { $0 != nil })
            .removeDuplicates { $0 == $1 }
            .sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }
            .store(in: &bag)
        // "When a song starts": cover and bars for a few seconds each time the song changes.
        music.$track.map { t -> String? in t?.playing == true ? "\(t?.title ?? "")|\(t?.artist ?? "")" : nil }
            .removeDuplicates()
            .sink { [weak self] key in
                guard let self = self, key != nil, self.settings.musicSides == .brief else { return }
                self.burstWork?.cancel()
                self.musicBurst = true
                let w = DispatchWorkItem { [weak self] in self?.musicBurst = false }
                self.burstWork = w
                DispatchQueue.main.asyncAfter(deadline: .now() + 6, execute: w)
            }
            .store(in: &bag)
        $earContent.removeDuplicates().sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }.store(in: &bag)
        Publishers.CombineLatest(settings.$musicSides, $musicBurst)
            .sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }
            .store(in: &bag)
        $controls.removeDuplicates().sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }.store(in: &bag)
        Publishers.CombineLatest(FeatureSettings.shared.$homeWidth, FeatureSettings.shared.$homeHeight)
            .sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }
            .store(in: &bag)
        Publishers.CombineLatest4(settings.$leftEar, settings.$rightEar, settings.$sidesAlways, settings.$timerLive)
            .combineLatest(NextMeeting.shared.$next.map { $0 != nil }.removeDuplicates())
            .sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }
            .store(in: &bag)
        timer.$finished.compactMap { $0 }.sink { [weak self] f in
            guard let self = self, self.activity == .hidden, !self.isOpen else { return }
            self.setFlash(.timerDone(f.kind), for: 4)
        }.store(in: &bag)
        settings.$hidden.sink { [weak self] hidden in
            DispatchQueue.main.async {
                guard let self = self, hidden.contains(self.tab) else { return }
                self.tab = self.settings.tabs.first ?? .settings
            }
        }.store(in: &bag)
        // A tab whose widget was just put on Home steps aside.
        WidgetBoard.home.$kinds.sink { [weak self] _ in
            DispatchQueue.main.async {
                guard let self = self, self.settings.onHome(self.tab), !WidgetBoard.home.editing else { return }
                self.tab = .home
            }
        }.store(in: &bag)
        if live {
            startReaders()
            WidgetServices.start()
            NotchActions.openDictation = { [weak self] in self?.open(.dictation) }
            NotchActions.flash = { [weak self] f, secs in
                guard let self = self, !self.isOpen else { return }
                self.setFlash(f, for: secs)
            }
            NotchActions.openHome = { [weak self] in self?.open(.home, pin: true) }
            Features.start()
            MessagesReader.shared.arrived.receive(on: DispatchQueue.main).sink { [weak self] m in
                guard let self = self, self.activity == .hidden, !self.isOpen else { return }
                self.setFlash(.newMessage(m.from), for: 5)
            }.store(in: &bag)
        }
        resize()
    }

    /// Music and calendar run only while they're switched on.
    private func startReaders() {
        Publishers.CombineLatest(settings.$showMusic, settings.$liveActivities)
            .map { $0 || $1 }
            .removeDuplicates()
            .sink { [weak self] on in
                guard let self = self else { return }
                if on && NowPlaying.available { self.music.start() } else { self.music.stop() }
            }
            .store(in: &bag)
        settings.$clipboardOn.removeDuplicates().sink { on in
            if on { ClipboardHistory.shared.start() } else { ClipboardHistory.shared.stop() }
        }.store(in: &bag)
        settings.$showCalendar.removeDuplicates().sink { on in
            if on { NextMeeting.shared.start() } else { NextMeeting.shared.stop() }
        }.store(in: &bag)
        var previous = battery.state
        battery.$state.dropFirst().sink { [weak self] now in
            defer { previous = now }
            guard let self = self, let now = now, let was = previous else { return }
            self.batteryChanged(from: was, to: now)
        }.store(in: &bag)
    }

    private func batteryChanged(from was: BatteryState, to now: BatteryState) {
        guard activity == .hidden, !isOpen else { return }
        if now.onPower && !was.onPower {
            setFlash(.charging(now.percent), for: 2.5)
        } else if !now.onPower, settings.batteryAlert > 0, was.percent > settings.batteryAlert, now.percent <= settings.batteryAlert {
            setFlash(.lowBattery(now.percent), for: 5)
        }
    }

    // MARK: Opening and closing

    func open(_ tab: Tab? = nil, pin: Bool = false) {
        var t = tab ?? settings.openTo ?? lastTab
        // A tab asked for by name opens even if it's hidden (Dictation's setup needs its tab).
        if tab == nil, !settings.isShown(t) { t = settings.tabs.first ?? .settings }
        if t != self.tab { self.tab = t }
        if pin { pinned = true }
        guard !isOpen else { return }
        if self.tab == .menus { menus.refresh() }
        if settings.clipboardOn { ClipboardHistory.shared.check() }
        if self.tab == .tray { FileTray.shared.prune() }
        isOpen = true
    }

    func close() {
        pinned = false
        isOpen = false
        controls = false
        menus.query = ""
    }

    /// Runs a menu item: closes first, so the keyboard goes back to the app, then presses it.
    func press(_ item: MenuItem) {
        if item.hasSubmenu { menus.enter(item); return }
        guard item.enabled else { return }
        close()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [menus] in menus.press(item) }
    }

    /// For pictures of the app: open on a tab without reading a real app's menus.
    func previewOpen(_ t: Tab) {
        tab = t
        isOpen = true
    }

    func previewControls() {
        previewOpen(tab)
        controls = true
    }

    func previewFlash(_ f: Flash = .done) { setFlash(f, for: 600) }

    /// Opens Settings on one of its pages, from the notch's right-click menu.
    func openSettings(_ page: SettingsPage) {
        settingsPage = page
        open(.settings, pin: true)
    }

    /// Opens the controls for Wi-Fi, Bluetooth, sound and battery; a second click goes back.
    func showControls() {
        controls.toggle()
        if controls { SystemControls.shared.refresh() }
    }

    func select(_ t: Tab) {
        controls = false
        tab = t
        lastTab = t
        if t == .menus { menus.refresh() }
    }

    // MARK: Dictation

    private func dictationChanged(to p: PillModel.Phase) {
        let was = activity
        guard settings.dictationInNotch else { activity = .hidden; return }
        activity = p
        if p == .hidden, was == .working {
            // Pasted: a quick check beside the notch, then back to nothing.
            setFlash(.done, for: 1.1)
        } else if p != .hidden {
            setFlash(nil, for: 0)
        }
    }

    private func setFlash(_ f: Flash?, for seconds: Double) {
        flashWork?.cancel()
        flash = f
        guard f != nil else { return }
        let w = DispatchWorkItem { [weak self] in self?.flash = nil }
        flashWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds, execute: w)
    }

    /// Music fills both sides: cover art and bars beside the camera.
    var showsMusic: Bool {
        guard settings.liveActivities && music.isPlaying else { return false }
        switch settings.musicSides {
        case .takeOver: return true
        case .brief: return musicBurst
        case .share: return false
        }
    }

    /// Music sits beside your own sides: a small cover and bars, with the time and battery kept.
    var sharesMusic: Bool { settings.liveActivities && music.isPlaying && settings.musicSides == .share }

    /// How wide each side is: a little wider while music shares it.
    var earWidth: CGFloat { max(Self.ear, earContent + 12 + 8) }

    /// The widest thing either side holds right now, measured as drawn, so a side
    /// grows outward to fit and nothing ever spills under the camera.
    @Published private(set) var earContent: CGFloat = 0

    func setEarContent(_ w: CGFloat) {
        // In steps of 4, so a ticking clock doesn't nudge the notch every minute.
        let stepped = (w / 4).rounded(.up) * 4
        if stepped != earContent { earContent = stepped }
    }

    /// A timer is running and set to take over the sides.
    var showsTimer: Bool { settings.timerLive && timer.isActive }

    /// Whether a side set to this has anything to show right now.
    func hasContent(_ e: NotchSettings.Ear) -> Bool {
        switch e {
        case .time, .date: return true
        case .battery: return battery.state != nil
        case .music: return music.isPlaying
        case .meeting: return NextMeeting.shared.next != nil
        case .timer: return timer.isActive
        case .none: return false
        }
    }

    /// Something to show beside the camera while closed.
    var showsEars: Bool {
        if activity != .hidden || flash != nil || showsMusic || sharesMusic || showsTimer { return true }
        guard settings.menuBarHidden || settings.sidesAlways else { return false }
        // A side with nothing of its own shows the time or battery instead, so any
        // pick but "Nothing" has something to show.
        return settings.leftEar != .none || settings.rightEar != .none
    }

    /// A line under the notch while closed: live words or the song when hovered, or a message.
    var showsPeek: Bool {
        switch activity {
        case .message: return true
        case .listening: return hovering
        case .working: return false
        case .hidden: return hovering && flash == nil && (showsMusic || sharesMusic) && !showsTimer
        }
    }

    private func resize() {
        let n = geometry.notch
        var new: CGSize
        if isOpen {
            new = controls ? ControlsPanel.size : tab.size
            if !controls && tab == .home {
                let f = FeatureSettings.shared
                new = CGSize(width: min(860, max(560, f.homeWidth)), height: min(380, max(200, f.homeHeight)))
            }
        } else if showsEars {
            new = CGSize(width: n.width + 2 * earWidth, height: n.height + (showsPeek ? Self.peekLine : 0))
        } else {
            new = n
        }
        if !isOpen && hovering && !showsPeek {
            // Grows a little under the pointer: "click me", or "opening".
            new.width += 16
            new.height += 4
        }
        guard new != size else { return }
        grew = new.width >= size.width && new.height >= size.height
        size = new
    }

    /// Where the shape is on screen, for deciding whether the pointer is over it.
    /// Closed, that's the notch itself and a hair around it, so passing by the menu bar doesn't wake it.
    func hitRect(in screen: NSRect) -> NSRect {
        let pad: CGFloat = isOpen ? 16 : 6
        let w = size.width + 2 * pad
        let h = size.height + (isOpen ? 8 : 4)
        return NSRect(x: screen.midX - w / 2, y: screen.maxY - h, width: w, height: h + 2)
    }
}
