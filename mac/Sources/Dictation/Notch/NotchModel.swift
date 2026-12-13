import AppKit
import Combine

/// What the notch shows and how big it is. The panel and the view both read it.
final class NotchModel: ObservableObject {
    enum Tab: String, CaseIterable, Identifiable {
        case menus = "Menus"
        case dictation = "Dictation"
        case settings = "Settings"
        var id: String { rawValue }
        var icon: String {
            switch self {
            case .menus: return "menubar.rectangle"
            case .dictation: return "mic.fill"
            case .settings: return "gearshape.fill"
            }
        }
        /// How big the open notch is on this tab.
        var size: CGSize {
            switch self {
            case .menus: return CGSize(width: 620, height: 360)
            case .dictation: return CGSize(width: 720, height: 500)
            case .settings: return CGSize(width: 640, height: 470)
            }
        }
    }

    /// A short "done" shown beside the notch after text is pasted.
    enum Flash: Equatable { case done }

    @Published var geometry: NotchGeometry
    @Published private(set) var isOpen = false
    @Published var tab: Tab = .menus
    /// The pointer is over the notch.
    @Published var hovering = false
    /// Stays open when the pointer leaves: opened by the app, or clicked into to type.
    @Published var pinned = false
    @Published private(set) var flash: Flash?
    /// What dictation is doing, mirrored from the pill's model.
    @Published private(set) var activity: PillModel.Phase = .hidden
    /// Size of the black shape right now (without its top flares).
    @Published private(set) var size: CGSize = .zero

    let pill: PillModel
    let menus: MenuReader
    let settings = NotchSettings.shared
    private var bag = Set<AnyCancellable>()
    private var flashWork: DispatchWorkItem?

    /// Width of each side beside the camera while something shows there.
    static let ear: CGFloat = 78
    /// Height of the line under the notch that shows live words or a message.
    static let peekLine: CGFloat = 40

    init(pill: PillModel, menus: MenuReader = MenuReader(), geometry: NotchGeometry) {
        self.pill = pill
        self.menus = menus
        self.geometry = geometry
        pill.$phase.removeDuplicates().sink { [weak self] p in self?.dictationChanged(to: p) }.store(in: &bag)
        Publishers.CombineLatest4($geometry, $isOpen, $tab, $hovering)
            .combineLatest($activity, $flash, settings.$menuBarHidden)
            .sink { [weak self] _ in DispatchQueue.main.async { self?.resize() } }
            .store(in: &bag)
        resize()
    }

    // MARK: Opening and closing

    func open(_ tab: Tab? = nil, pin: Bool = false) {
        if let t = tab { self.tab = t }
        if pin { pinned = true }
        guard !isOpen else { return }
        if self.tab == .menus { menus.refresh() }
        isOpen = true
    }

    func close() {
        pinned = false
        isOpen = false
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

    func previewFlash() { setFlash(.done, for: 600) }

    func select(_ t: Tab) {
        tab = t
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

    /// Something to show beside the camera while closed.
    var showsEars: Bool {
        if activity != .hidden || flash != nil { return true }
        return settings.menuBarHidden
    }

    /// A line under the notch while closed: live words when hovered, or a message.
    var showsPeek: Bool {
        switch activity {
        case .message: return true
        case .listening: return hovering
        default: return false
        }
    }

    private func resize() {
        let n = geometry.notch
        let new: CGSize
        if isOpen {
            new = tab.size
        } else if showsEars {
            new = CGSize(width: n.width + 2 * Self.ear, height: n.height + (showsPeek ? Self.peekLine : 0))
        } else if hovering && !settings.openOnHover {
            // A small nudge that says "click me".
            new = CGSize(width: n.width + 12, height: n.height + 4)
        } else {
            new = n
        }
        if new != size { size = new }
    }

    /// Where the shape is on screen, for deciding whether the pointer is over it.
    func hitRect(in screen: NSRect) -> NSRect {
        let pad: CGFloat = isOpen ? 6 : 10
        let w = size.width + 2 * pad
        let h = size.height + pad
        return NSRect(x: screen.midX - w / 2, y: screen.maxY - h, width: w, height: h + 2)
    }
}
