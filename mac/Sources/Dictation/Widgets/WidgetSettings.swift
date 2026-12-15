import Combine
import Foundation

/// What the newer widgets remember: cities, the weather's place, where quick
/// capture writes. Saved to `widgets.json` in Nook's folder.
final class WidgetSettings: ObservableObject {
    static let shared = WidgetSettings()

    enum CaptureTarget: String, Codable, CaseIterable, Identifiable {
        case obsidian, appleNotes
        var id: String { rawValue }
        var title: String { self == .obsidian ? "Obsidian" : "Apple Notes" }
    }

    struct Place: Codable, Equatable {
        var name: String
        var latitude: Double
        var longitude: Double
    }

    struct City: Codable, Equatable, Identifiable, Hashable {
        var name: String
        var zone: String
        var id: String { zone + name }
    }

    private struct Saved: Codable {
        var cities: [City]
        var place: Place?
        var capture: CaptureTarget
        var obsidianFolder: String?
        var calendarDots: Bool
    }

    @Published var cities: [City] { didSet { save() } }
    @Published var place: Place? { didSet { save() } }
    @Published var capture: CaptureTarget { didSet { save() } }
    /// The Obsidian vault (or a folder in it) that capture writes to.
    @Published var obsidianFolder: String? { didSet { save() } }
    /// Dots on the calendar for days with events, from this Mac's calendars.
    @Published var calendarDots: Bool { didSet { save() } }

    private let file = "widgets.json"

    private init() {
        let s = NookData.load(Saved.self, from: file)
        cities = s?.cities ?? [City(name: "London", zone: "Europe/London"), City(name: "Tokyo", zone: "Asia/Tokyo")]
        place = s?.place
        capture = s?.capture ?? .obsidian
        obsidianFolder = s?.obsidianFolder
        calendarDots = s?.calendarDots ?? false
    }

    private func save() {
        NookData.save(Saved(cities: cities, place: place, capture: capture,
                            obsidianFolder: obsidianFolder, calendarDots: calendarDots), to: file)
    }

    /// Cities to pick from for the world clock.
    static let knownCities: [City] = [
        ("Honolulu", "Pacific/Honolulu"), ("Anchorage", "America/Anchorage"), ("Los Angeles", "America/Los_Angeles"),
        ("Denver", "America/Denver"), ("Phoenix", "America/Phoenix"), ("Chicago", "America/Chicago"),
        ("New York", "America/New_York"), ("Toronto", "America/Toronto"), ("Mexico City", "America/Mexico_City"),
        ("São Paulo", "America/Sao_Paulo"), ("London", "Europe/London"), ("Dublin", "Europe/Dublin"),
        ("Paris", "Europe/Paris"), ("Berlin", "Europe/Berlin"), ("Rome", "Europe/Rome"), ("Madrid", "Europe/Madrid"),
        ("Athens", "Europe/Athens"), ("Istanbul", "Europe/Istanbul"), ("Moscow", "Europe/Moscow"),
        ("Cairo", "Africa/Cairo"), ("Lagos", "Africa/Lagos"), ("Nairobi", "Africa/Nairobi"),
        ("Dubai", "Asia/Dubai"), ("Mumbai", "Asia/Kolkata"), ("Bangkok", "Asia/Bangkok"),
        ("Singapore", "Asia/Singapore"), ("Hong Kong", "Asia/Hong_Kong"), ("Shanghai", "Asia/Shanghai"),
        ("Seoul", "Asia/Seoul"), ("Tokyo", "Asia/Tokyo"), ("Sydney", "Australia/Sydney"),
        ("Auckland", "Pacific/Auckland")
    ].map { City(name: $0.0, zone: $0.1) }
}
