import AppKit
import Combine
import QuartzCore
import SwiftUI

/// "Bring the theme to life" (Settings > Look): small moving touches on the theme's widgets,
/// panels and wallpaper. Off by default.
///
/// It stays light the way Mac live wallpapers like Wisp and wallpaperd stay light: every touch
/// is a Core Animation layer or particle emitter that's set up once and then runs in the
/// window server, so Nook's own code does nothing between frames (a SwiftUI animation would
/// redraw on the main thread every frame). The layers are taken down, not just paused, when
/// nothing would see them: the window hidden or covered, the screens asleep, Low Power Mode,
/// or Reduce Motion.
final class Ambience: ObservableObject {
    static let shared = Ambience()
    /// Posted when `running` changes, for the layer views.
    static let changed = Notification.Name("nook.ambience.changed")

    @Published var alive: Bool {
        didSet { guard alive != oldValue else { return }; d.set(alive, forKey: "nook.theme.alive"); update() }
    }
    /// The wallpaper moves too, when the theme also set it.
    @Published var liveWallpaper: Bool {
        didSet { guard liveWallpaper != oldValue else { return }; d.set(liveWallpaper, forKey: "nook.theme.liveWallpaper") }
    }
    /// Alive, and something could see it.
    @Published private(set) var running = false

    private let d = UserDefaults.standard
    private var asleep = false
    /// The build machine has Reduce Motion on; `NOOK_IGNORE_REDUCE_MOTION=1` lets it film the motion anyway.
    private let honorsReduceMotion = ProcessInfo.processInfo.environment["NOOK_IGNORE_REDUCE_MOTION"] != "1"
    private var watchers: [NSObjectProtocol] = []

    private init() {
        // `NOOK_ALIVE=1` is for the build machine's measurements; it saves nothing.
        let env = ProcessInfo.processInfo.environment["NOOK_ALIVE"]
        let saved = UserDefaults.standard
        alive = env.map { $0 == "1" } ?? saved.bool(forKey: "nook.theme.alive")
        liveWallpaper = ProcessInfo.processInfo.environment["NOOK_LIVE_WALLPAPER"].map { $0 == "1" }
            ?? saved.object(forKey: "nook.theme.liveWallpaper") as? Bool ?? true
        let nc = NotificationCenter.default
        let ws = NSWorkspace.shared.notificationCenter
        watchers = [
            nc.addObserver(forName: .NSProcessInfoPowerStateDidChange, object: nil, queue: .main) { [weak self] _ in
                self?.update()
            },
            ws.addObserver(forName: NSWorkspace.screensDidSleepNotification, object: nil, queue: .main) { [weak self] _ in
                self?.asleep = true; self?.update()
            },
            ws.addObserver(forName: NSWorkspace.screensDidWakeNotification, object: nil, queue: .main) { [weak self] _ in
                self?.asleep = false; self?.update()
            },
            ws.addObserver(forName: NSWorkspace.sessionDidResignActiveNotification, object: nil, queue: .main) { [weak self] _ in
                self?.asleep = true; self?.update()
            },
            ws.addObserver(forName: NSWorkspace.sessionDidBecomeActiveNotification, object: nil, queue: .main) { [weak self] _ in
                self?.asleep = false; self?.update()
            },
            ws.addObserver(forName: NSWorkspace.accessibilityDisplayOptionsDidChangeNotification, object: nil,
                           queue: .main) { [weak self] _ in self?.update() },
        ]
        update()
    }

    private func update() {
        let now = alive && !asleep && !ProcessInfo.processInfo.isLowPowerModeEnabled
            && !(honorsReduceMotion && NSWorkspace.shared.accessibilityDisplayShouldReduceMotion)
        guard now != running else { return }
        running = now
        burstTimer?.invalidate()
        burstTimer = nil
        moving = false
        held = false
        if now { startBursts() }
        NotificationCenter.default.post(name: Self.changed, object: nil)
    }

    // MARK: Moments

    /// The dock and wallpaper stay on screen all day, and anything moving there makes macOS
    /// redraw it every frame. So they move in short moments (10 seconds every 45)
    /// and are perfectly still in between, with nothing left running. The open notch, which is
    /// only up while you're looking, moves the whole time.
    /// `NOOK_MOMENTS=on,every` changes the timing for the build machine; `NOOK_MOMENTS=0` never pauses.
    static let moments: (burst: TimeInterval, cycle: TimeInterval)? = {
        let raw = ProcessInfo.processInfo.environment["NOOK_MOMENTS"] ?? ""
        if raw == "0" { return nil }
        let parts = raw.split(separator: ",").compactMap { Double($0) }
        if parts.count == 2, parts[0] > 0, parts[1] > parts[0] { return (parts[0], parts[1]) }
        return (10, 45)
    }()
    static let momentChanged = Notification.Name("nook.ambient.moment")
    /// In a moment: the dock and wallpaper may move.
    private(set) var moving = false
    private var burstTimer: Timer?

    private func startBursts() {
        guard let m = Self.moments else { moving = true; return }
        setMoving(true)
        burstTimer = Timer.scheduledTimer(withTimeInterval: m.burst, repeats: false) { [weak self] _ in
            self?.pause(m)
        }
    }

    private func pause(_ m: (burst: TimeInterval, cycle: TimeInterval)) {
        guard !held else { return }
        setMoving(false)
        burstTimer = Timer.scheduledTimer(withTimeInterval: m.cycle - m.burst, repeats: false) { [weak self] _ in
            guard let self, self.running else { return }
            self.startBursts()
        }
        burstTimer?.tolerance = 2
    }

    /// The pointer is over the dock: keep it moving while you're there, and a moment after.
    private var held = false
    func hold(_ on: Bool) {
        guard running, let m = Self.moments, on != held else { return }
        held = on
        burstTimer?.invalidate()
        if on { return setMoving(true) }
        burstTimer = Timer.scheduledTimer(withTimeInterval: m.burst / 2, repeats: false) { [weak self] _ in
            self?.pause(m)
        }
    }

    private func setMoving(_ on: Bool) {
        guard on != moving else { return }
        moving = on
        NotificationCenter.default.post(name: Self.momentChanged, object: nil)
    }
}

/// One moving touch and where it goes, as a fraction of the space it's given (from the top left).
struct AmbientSpot: Equatable {
    var effect: AmbientEffect
    var area = CGRect(x: 0, y: 0, width: 1, height: 1)
    /// Rounds off the area's corners, so a sweep stays inside a rounded tile; `.infinity` makes a circle.
    var corner: CGFloat = 0
    /// Keeps whatever moves inside the area.
    var clips = false

    init(_ effect: AmbientEffect, _ area: CGRect = CGRect(x: 0, y: 0, width: 1, height: 1),
         corner: CGFloat = 0, clips: Bool = false) {
        self.effect = effect
        self.area = area
        self.corner = corner
        self.clips = clips || corner > 0
    }
}

/// Hosts the layers. Builds them once for its size, and takes them all down whenever the
/// theme isn't alive or its window can't be seen, so nothing runs for no one.
final class AmbientLayerView: NSView {
    var spots: [AmbientSpot] { didSet { if spots != oldValue { rebuild() } } }
    /// The picture the areas refer to, filling the view the way the desktop picture fills a
    /// screen (aspect fill); nil means the view itself.
    var picture: CGSize? { didSet { if picture != oldValue { rebuild() } } }

    private var built: CGSize = .zero
    private var watchers: [NSObjectProtocol] = []
    private var occlusion: NSObjectProtocol?

    init(spots: [AmbientSpot], picture: CGSize? = nil) {
        self.spots = spots
        self.picture = picture
        super.init(frame: .zero)
        wantsLayer = true
        layer = CALayer()
        layer?.masksToBounds = false
        watchers.append(NotificationCenter.default.addObserver(forName: Ambience.changed, object: nil, queue: .main) {
            [weak self] _ in self?.rebuild()
        })
        watchers.append(NotificationCenter.default.addObserver(forName: Ambience.momentChanged, object: nil,
                                                               queue: .main) { [weak self] _ in self?.moment() }
        )
    }

    /// The open notch moves the whole time; everything else only in moments.
    private var steady: Bool { window is NotchPanel }
    private static let keep = "keep"

    private static func still(_ l: CALayer) {
        l.removeAllAnimations()
        l.sublayers?.forEach(still)
    }

    private func moment() {
        guard !steady else { return }
        if Ambience.shared.moving { return rebuild(fadeIn: true) }
        // Fade the touches out, then take them away, so nothing is left for macOS to redraw.
        guard let root = layer, let all = root.sublayers, !all.isEmpty else { return }
        // Steam that stands in for the drawn wisps stops where it is and stays.
        let kept = all.filter { $0.name == Self.keep }
        kept.forEach(Self.still)
        let boxes = all.filter { $0.name != Self.keep }
        guard !boxes.isEmpty else { return }
        CATransaction.begin()
        CATransaction.setAnimationDuration(0.8)
        CATransaction.setCompletionBlock { [weak self] in
            guard let self, !Ambience.shared.moving || self.steady else { return }
            boxes.forEach { $0.removeAllAnimations(); $0.removeFromSuperlayer() }
        }
        boxes.forEach { $0.opacity = 0 }
        CATransaction.commit()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { nil }

    deinit {
        watchers.forEach { NotificationCenter.default.removeObserver($0) }
        if let occlusion { NotificationCenter.default.removeObserver(occlusion) }
    }

    /// `NOOK_AMBIENT_LOG=1` says on stderr each time the layers are built, for the build machine.
    private static let logs = ProcessInfo.processInfo.environment["NOOK_AMBIENT_LOG"] == "1"

    override var isFlipped: Bool { false }
    override func hitTest(_ point: NSPoint) -> NSView? { nil }

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        if let occlusion { NotificationCenter.default.removeObserver(occlusion) }
        occlusion = window.map { window in
            NotificationCenter.default.addObserver(forName: NSWindow.didChangeOcclusionStateNotification,
                                                   object: window, queue: .main) { [weak self] _ in self?.rebuild() }
        }
        rebuild()
    }

    override func layout() {
        super.layout()
        if bounds.size != built { rebuild() }
    }

    override func viewDidChangeBackingProperties() {
        super.viewDidChangeBackingProperties()
        rebuild()
    }

    private var seen: Bool {
        guard let window else { return false }
        return window.isVisible && window.occlusionState.contains(.visible)
    }

    func rebuild() { rebuild(fadeIn: false) }

    private func rebuild(fadeIn: Bool) {
        guard let root = layer else { return }
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        defer { CATransaction.commit() }
        root.sublayers?.forEach { $0.removeAllAnimations(); $0.removeFromSuperlayer() }
        built = bounds.size
        if Self.logs {
            let line = "ambient \(spots.count) spots, \(bounds.size), running \(Ambience.shared.running), seen \(seen), "
                + "occlusion \(window?.occlusionState.rawValue ?? 0)\n"
            FileHandle.standardError.write(Data(line.utf8))
        }
        guard Ambience.shared.running, seen, bounds.width > 4, bounds.height > 4 else { return }
        let scale = window?.backingScaleFactor ?? 2
        let animate = steady || Ambience.shared.moving
        for spot in spots {
            // Between moments only what stands in for the widget's own still art stays up.
            guard animate || spot.effect.keepsStill else { continue }
            let frame = place(spot.area)
            guard frame.width > 1, frame.height > 1 else { continue }
            let box = CALayer()
            box.frame = frame
            box.contentsScale = scale
            if spot.clips {
                box.masksToBounds = true
                box.cornerRadius = spot.corner.isInfinite ? min(frame.width, frame.height) / 2 : spot.corner
            }
            AmbientEffects.build(spot.effect, in: box, scale: scale, animate: animate)
            if spot.effect.keepsStill { box.name = Self.keep }
            if fadeIn, !spot.effect.keepsStill {
                let f = CABasicAnimation(keyPath: "opacity")
                f.fromValue = 0
                f.toValue = 1
                f.duration = 0.6
                box.add(f, forKey: "in")
            }
            root.addSublayer(box)
        }
    }

    /// A unit area (from the top left) in this view's layer, which counts from the bottom left.
    private func place(_ a: CGRect) -> CGRect { Self.placed(a, in: bounds.size, picture: picture) }

    /// A unit area of a picture filled into `size` (from the top left), counted from the bottom left.
    static func placed(_ a: CGRect, in size: CGSize, picture: CGSize?) -> CGRect {
        let b = CGRect(origin: .zero, size: size)
        var x0: CGFloat = 0, y0: CGFloat = 0, pw = b.width, ph = b.height
        if let p = picture, p.width > 0, p.height > 0 {
            let s = max(b.width / p.width, b.height / p.height)
            pw = p.width * s
            ph = p.height * s
            x0 = (b.width - pw) / 2
            y0 = (b.height - ph) / 2
        }
        let top = y0 + a.minY * ph
        return CGRect(x: x0 + a.minX * pw, y: b.height - top - a.height * ph, width: a.width * pw, height: a.height * ph)
    }
}

struct AmbientView: NSViewRepresentable {
    let spots: [AmbientSpot]
    var picture: CGSize?

    func makeNSView(context: Context) -> AmbientLayerView { AmbientLayerView(spots: spots, picture: picture) }

    func updateNSView(_ view: AmbientLayerView, context: Context) {
        view.spots = spots
        view.picture = picture
    }
}

/// The touches over a widget or panel, only while the theme is alive.
struct AmbientOverlay: View {
    @ObservedObject private var ambience = Ambience.shared
    let spots: [AmbientSpot]
    /// For the wallpaper: spots are fractions of this picture, filled into the view as macOS fills it.
    var picture: CGSize?

    var body: some View {
        if ambience.alive, !spots.isEmpty {
            AmbientView(spots: spots, picture: picture).allowsHitTesting(false)
        }
    }
}

extension View {
    /// Moving touches over this view when the theme is alive (Settings > Look).
    func ambience(_ spots: [AmbientSpot]) -> some View { overlay(AmbientOverlay(spots: spots)) }

    func ambience(_ slot: AmbientSlot) -> some View {
        overlay(AmbientOverlay(spots: AmbientSlot.spots(slot, ThemeStore.look.theme)))
    }
}

// MARK: The live wallpaper

/// A clear window just above the desktop picture on each screen, under the desktop's icons,
/// holding the wallpaper's touches. Shown only when the theme is alive, the live wallpaper is
/// on and the theme set the wallpaper. It takes no clicks and joins every Space.
final class AmbientWallpaper {
    static let shared = AmbientWallpaper()
    private var windows: [NSWindow] = []
    private var bag: Set<AnyCancellable> = []
    private var watcher: NSObjectProtocol?

    func start() {
        guard bag.isEmpty else { return }
        let themes = ThemeStore.shared, ambience = Ambience.shared
        Publishers.CombineLatest4(themes.$theme, themes.$setsWallpaper, ambience.$running, ambience.$liveWallpaper)
            .receive(on: RunLoop.main)
            .sink { [weak self] theme, sets, running, live in self?.show(running && live && sets ? theme : nil) }
            .store(in: &bag)
        watcher = NotificationCenter.default.addObserver(forName: NSApplication.didChangeScreenParametersNotification,
                                                         object: nil, queue: .main) { [weak self] _ in
            guard let self, !self.windows.isEmpty else { return }
            self.show(ThemeStore.shared.theme)
        }
    }

    private func show(_ theme: NookTheme?) {
        windows.forEach { $0.orderOut(nil) }
        windows.removeAll()
        guard let theme, theme != .standard else { return }
        let spots = AmbientSlot.wallpaper(theme)
        guard !spots.isEmpty else { return }
        for screen in NSScreen.screens {
            let view = AmbientLayerView(spots: spots, picture: AmbientSlot.pictureSize)
            windows.append(window(frame: screen.frame, view: view))
        }
    }

    private func window(frame: CGRect, view: NSView) -> NSWindow {
        let w = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
        w.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopWindow)) + 1)
        w.isOpaque = false
        w.backgroundColor = .clear
        w.hasShadow = false
        w.ignoresMouseEvents = true
        w.isReleasedWhenClosed = false
        w.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle, .fullScreenNone]
        w.contentView = view
        w.setFrame(frame, display: false)
        w.orderFront(nil)
        return w
    }
}
