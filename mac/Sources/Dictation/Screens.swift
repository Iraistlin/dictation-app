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
        w.title = "Dictation"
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
