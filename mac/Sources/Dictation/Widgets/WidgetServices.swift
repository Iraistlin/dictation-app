import Foundation

/// Starts the background readers some widgets need, only while those widgets
/// are on a board. Everything else a widget does happens while it's showing.
enum WidgetServices {
    private static var started = false

    static func start() {
        guard !started else { return }
        started = true
        WidgetBoard.onChange = { _ in sync() }
        sync()
    }

    static func sync() {
        // The dock's widgets count only while the dock is on.
        let kinds = Set(WidgetBoard.home.kinds + (DockSettings.shared.enabled ? WidgetBoard.dock.kinds : []))
        // The tab bar drops or brings back tabs whose widget is on Home.
        NotchSettings.shared.objectWillChange.send()
        if kinds.contains(.messages) { MessagesReader.shared.start() } else { MessagesReader.shared.stop() }
    }
}
