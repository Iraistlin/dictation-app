import AppKit
import ApplicationServices

/// One item in an app's menu, read through Accessibility.
struct MenuItem: Identifiable {
    let id: Int
    let title: String
    let enabled: Bool
    let checked: Bool
    /// The keyboard shortcut as macOS draws it, like ⇧⌘S. Empty when there's none.
    let shortcut: String
    let hasSubmenu: Bool
    let isSeparator: Bool
    /// Menu names above this item, for search results ("Edit › Find").
    var path: [String] = []
    let element: AXUIElement?
}

/// One menu in the app's menu bar, like File or Edit.
struct TopMenu: Identifiable, Hashable {
    let id: Int
    let title: String
    let element: AXUIElement?

    static func == (a: TopMenu, b: TopMenu) -> Bool { a.id == b.id && a.title == b.title }
    func hash(into h: inout Hasher) { h.combine(id); h.combine(title) }
}

/// Reads the menus of the app in front, so the notch can show them and press
/// their items. Uses the Accessibility permission Dictation already has for pasting.
final class MenuReader: ObservableObject {
    enum Status: Equatable {
        case ready
        case loading
        /// Accessibility is off, so no app's menus can be read.
        case noAccess
        /// The app shares no menus (many games, some full-screen apps).
        case noMenus
    }

    @Published private(set) var appName = ""
    @Published private(set) var appIcon: NSImage?
    @Published private(set) var menus: [TopMenu] = []
    @Published private(set) var status: Status = .loading
    @Published var selected: TopMenu?
    /// Items of the open menu, and of any submenus stepped into (last is on show).
    @Published private(set) var stack: [(title: String, items: [MenuItem])] = []
    @Published private(set) var results: [MenuItem] = []
    @Published var query = "" { didSet { search() } }

    /// The app whose menus these are: the last app in front that isn't us.
    private(set) var app: NSRunningApplication?
    private var index: [MenuItem] = []
    private var indexBuiltAt = Date.distantPast
    private var indexing = false
    private var nextID = 0
    private let queue = DispatchQueue(label: "notch.menus", qos: .userInitiated)
    private var generation = 0

    init() {
        app = Self.frontApp()
        NSWorkspace.shared.notificationCenter.addObserver(
            forName: NSWorkspace.didActivateApplicationNotification, object: nil, queue: .main
        ) { [weak self] note in
            guard let a = note.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication,
                  a.processIdentifier != ProcessInfo.processInfo.processIdentifier else { return }
            self?.app = a
        }
    }

    static func frontApp() -> NSRunningApplication? {
        let me = ProcessInfo.processInfo.processIdentifier
        if let f = NSWorkspace.shared.frontmostApplication, f.processIdentifier != me { return f }
        return nil
    }

    /// Reads the menu bar again (when the notch opens on this tab).
    func refresh() {
        if let f = Self.frontApp() { app = f }
        guard let app = app else { status = .noMenus; return }
        appName = app.localizedName ?? ""
        appIcon = app.icon
        guard AXIsProcessTrusted() else {
            status = .noAccess
            menus = []
            stack = []
            return
        }
        generation += 1
        let gen = generation
        let pid = app.processIdentifier
        if menus.isEmpty { status = .loading }
        index = []
        indexBuiltAt = .distantPast
        queue.async { [weak self] in
            guard let self = self else { return }
            let found = self.readMenuBar(pid: pid)
            DispatchQueue.main.async {
                guard gen == self.generation else { return }
                let keep = self.selected?.title
                self.menus = found
                self.status = found.isEmpty ? .noMenus : .ready
                // Keep the menu that was open if this app has it, else start on File (or the first one).
                let pick = found.first { $0.title == keep } ?? found.first { $0.title == "File" } ?? found.first
                self.open(pick)
                if !self.query.isEmpty { self.search() }
            }
        }
    }

    /// Shows a top-level menu's items.
    func open(_ menu: TopMenu?) {
        selected = menu
        stack = []
        guard let menu = menu, let el = menu.element else { return }
        let gen = generation
        queue.async { [weak self] in
            guard let self = self else { return }
            let items = self.readItems(ofMenuOwner: el, path: [menu.title])
            DispatchQueue.main.async {
                guard gen == self.generation, self.selected == menu else { return }
                self.stack = [(menu.title, items)]
            }
        }
    }

    /// Steps into a submenu.
    func enter(_ item: MenuItem) {
        guard item.hasSubmenu, let el = item.element else { return }
        queue.async { [weak self] in
            guard let self = self else { return }
            let items = self.readItems(ofMenuOwner: el, path: item.path + [item.title])
            DispatchQueue.main.async { self.stack.append((item.title, items)) }
        }
    }

    func back() { if stack.count > 1 { stack.removeLast() } }

    /// Presses a menu item in the app it belongs to.
    func press(_ item: MenuItem) {
        guard item.enabled, let el = item.element else { return }
        if item.hasSubmenu { enter(item); return }
        queue.async { _ = AXUIElementPerformAction(el, kAXPressAction as CFString) }
    }

    // MARK: Search

    private func search() {
        let q = query.trimmingCharacters(in: .whitespaces).lowercased()
        guard !q.isEmpty else { results = []; return }
        if index.isEmpty || Date().timeIntervalSince(indexBuiltAt) > 15 {
            buildIndex()
        }
        results = Self.rank(index, q)
    }

    static func rank(_ items: [MenuItem], _ q: String) -> [MenuItem] {
        let words = q.split(separator: " ").map(String.init)
        let hits = items.filter { item in
            guard !item.isSeparator, !item.hasSubmenu else { return false }
            let hay = (item.path + [item.title]).joined(separator: " ").lowercased()
            return words.allSatisfy { hay.contains($0) }
        }
        // Titles that start with the query first, then enabled items, then the rest.
        return hits.sorted { a, b in
            let pa = a.title.lowercased().hasPrefix(q), pb = b.title.lowercased().hasPrefix(q)
            if pa != pb { return pa }
            if a.enabled != b.enabled { return a.enabled }
            return false
        }.prefix(40).map { $0 }
    }

    private func buildIndex() {
        guard !indexing, !menus.isEmpty else { return }
        indexing = true
        let tops = menus
        let gen = generation
        queue.async { [weak self] in
            guard let self = self else { return }
            var all: [MenuItem] = []
            for m in tops {
                guard let el = m.element else { continue }
                self.collect(el, path: [m.title], depth: 0, into: &all)
                if all.count > 3000 { break }
            }
            DispatchQueue.main.async {
                self.indexing = false
                guard gen == self.generation else { return }
                self.index = all
                self.indexBuiltAt = Date()
                self.search()
            }
        }
    }

    private func collect(_ owner: AXUIElement, path: [String], depth: Int, into all: inout [MenuItem]) {
        for item in readItems(ofMenuOwner: owner, path: path) where !item.isSeparator {
            all.append(item)
            if item.hasSubmenu, depth < 2, let el = item.element, all.count < 3000 {
                collect(el, path: path + [item.title], depth: depth + 1, into: &all)
            }
        }
    }

    // MARK: Accessibility reads (on the queue)

    private func readMenuBar(pid: pid_t) -> [TopMenu] {
        let appEl = AXUIElementCreateApplication(pid)
        AXUIElementSetMessagingTimeout(appEl, 0.5)
        guard let bar: AXUIElement = Self.element(appEl, kAXMenuBarAttribute) else { return [] }
        let items: [AXUIElement] = Self.value(bar, kAXChildrenAttribute) ?? []
        var out: [TopMenu] = []
        // The first is the Apple menu, which belongs to macOS, not the app.
        for (i, el) in items.enumerated() where i > 0 {
            let title: String = Self.value(el, kAXTitleAttribute) ?? ""
            guard !title.isEmpty else { continue }
            out.append(TopMenu(id: i, title: title, element: el))
        }
        return out
    }

    /// Items of the menu under a menu bar item or a submenu item.
    private func readItems(ofMenuOwner owner: AXUIElement, path: [String]) -> [MenuItem] {
        let kids: [AXUIElement] = Self.value(owner, kAXChildrenAttribute) ?? []
        guard let menu = kids.first else { return [] }
        let els: [AXUIElement] = Self.value(menu, kAXChildrenAttribute) ?? []
        var out: [MenuItem] = []
        for el in els {
            let title: String = Self.value(el, kAXTitleAttribute) ?? ""
            let id = nextIDSafe()
            if title.isEmpty {
                // Drop separators at the start or doubled up.
                if let last = out.last, !last.isSeparator {
                    out.append(MenuItem(id: id, title: "", enabled: false, checked: false, shortcut: "",
                                        hasSubmenu: false, isSeparator: true, element: nil))
                }
                continue
            }
            let enabled: Bool = Self.value(el, kAXEnabledAttribute) ?? true
            let mark: String = Self.value(el, kAXMenuItemMarkCharAttribute) ?? ""
            let sub: [AXUIElement] = Self.value(el, kAXChildrenAttribute) ?? []
            let key: String = Self.value(el, kAXMenuItemCmdCharAttribute) ?? ""
            let mods: Int = Self.value(el, kAXMenuItemCmdModifiersAttribute) ?? 0
            out.append(MenuItem(id: id, title: title, enabled: enabled, checked: !mark.isEmpty,
                                shortcut: Self.shortcut(key: key, mods: mods), hasSubmenu: !sub.isEmpty,
                                isSeparator: false, path: path, element: el))
        }
        while out.last?.isSeparator == true { out.removeLast() }
        return out
    }

    private let idLock = NSLock()
    private func nextIDSafe() -> Int {
        idLock.lock(); defer { idLock.unlock() }
        nextID += 1
        return nextID
    }

    /// ⌃⌥⇧⌘ then the key, as macOS menus show it.
    static func shortcut(key: String, mods: Int) -> String {
        let k = key.trimmingCharacters(in: .whitespaces)
        guard !k.isEmpty, k.unicodeScalars.allSatisfy({ $0.value >= 0x20 && $0.value != 0x7F }) else { return "" }
        var s = ""
        if mods & 4 != 0 { s += "⌃" }  // kAXMenuItemModifierControl
        if mods & 2 != 0 { s += "⌥" }  // kAXMenuItemModifierOption
        if mods & 1 != 0 { s += "⇧" }  // kAXMenuItemModifierShift
        if mods & 8 == 0 { s += "⌘" }  // kAXMenuItemModifierNoCommand
        return s + k.uppercased()
    }

    private static func value<T>(_ el: AXUIElement, _ attr: String) -> T? {
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el, attr as CFString, &v) == .success, let v = v else { return nil }
        return v as? T
    }

    private static func element(_ el: AXUIElement, _ attr: String) -> AXUIElement? {
        var v: CFTypeRef?
        guard AXUIElementCopyAttributeValue(el, attr as CFString, &v) == .success, let v = v,
              CFGetTypeID(v) == AXUIElementGetTypeID() else { return nil }
        return unsafeBitCast(v, to: AXUIElement.self)
    }

    // MARK: Preview (pictures of the app)

    static func preview() -> MenuReader {
        let r = MenuReader()
        r.appName = "Slack"
        r.appIcon = NSImage(systemSymbolName: "bubble.left.and.bubble.right.fill", accessibilityDescription: nil)
        r.menus = ["Slack", "File", "Edit", "View", "Go", "Channel", "Window", "Help"].enumerated()
            .map { TopMenu(id: $0.offset, title: $0.element, element: nil) }
        r.selected = r.menus[1]
        func item(_ t: String, _ s: String = "", on: Bool = true, sub: Bool = false) -> MenuItem {
            r.nextID += 1
            return MenuItem(id: r.nextID, title: t, enabled: on, checked: false, shortcut: s, hasSubmenu: sub,
                            isSeparator: false, path: ["File"], element: nil)
        }
        func sep() -> MenuItem {
            r.nextID += 1
            return MenuItem(id: r.nextID, title: "", enabled: false, checked: false, shortcut: "", hasSubmenu: false,
                            isSeparator: true, element: nil)
        }
        r.stack = [("File", [
            item("New Message", "⌘N"), item("New Channel…", "⇧⌘N"), item("Open Recent", sub: true), sep(),
            item("Workspace", sub: true), item("Close Window", "⌘W"), sep(), item("Print…", "⌘P", on: false),
        ])]
        r.status = .ready
        return r
    }

    func previewSearch(_ q: String) {
        let items = ["Find…", "Find in Channel", "Find Next", "Find Previous", "Use Selection for Find"].map { t -> MenuItem in
            nextID += 1
            return MenuItem(id: nextID, title: t, enabled: t != "Find Previous", checked: false,
                            shortcut: t == "Find…" ? "⌘F" : (t == "Find Next" ? "⌘G" : ""), hasSubmenu: false,
                            isSeparator: false, path: ["Edit", "Find"], element: nil)
        }
        index = items
        indexBuiltAt = Date()
        query = q
    }
}
