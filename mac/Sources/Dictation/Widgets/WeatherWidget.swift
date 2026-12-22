import Foundation
import SwiftUI

/// Today's weather for one place, from Open-Meteo (free, no account, no key).
/// Nook asks only when the widget is showing and the last answer is over
/// 30 minutes old, so a closed notch never touches the network.
final class WeatherReader: ObservableObject {
    static let shared = WeatherReader()

    struct Report: Equatable {
        var temperature: Double
        var high: Double
        var low: Double
        var code: Int
        var at: Date
    }

    @Published private(set) var report: Report?
    /// For pictures of the app.
    func preview(code: Int = 2) { report = Report(temperature: 26, high: 29, low: 18, code: code, at: Date()) }
    @Published private(set) var failed = false
    @Published private(set) var searching = false
    private var loading = false

    private lazy var session: URLSession = {
        let c = URLSessionConfiguration.ephemeral
        c.timeoutIntervalForRequest = 15
        c.urlCache = nil
        return URLSession(configuration: c)
    }()

    static var fahrenheit: Bool {
        Locale.current.measurementSystem == .us
    }

    /// Refreshes if the report is missing or older than 30 minutes.
    func refreshIfStale(force: Bool = false) {
        guard let place = WidgetSettings.shared.place, !loading else { return }
        if !force, let r = report, Date().timeIntervalSince(r.at) < 30 * 60 { return }
        loading = true
        var u = URLComponents(string: "https://api.open-meteo.com/v1/forecast")!
        u.queryItems = [
            .init(name: "latitude", value: String(format: "%.3f", place.latitude)),
            .init(name: "longitude", value: String(format: "%.3f", place.longitude)),
            .init(name: "current", value: "temperature_2m,weather_code"),
            .init(name: "daily", value: "temperature_2m_max,temperature_2m_min"),
            .init(name: "forecast_days", value: "1"),
            .init(name: "timezone", value: "auto"),
            .init(name: "temperature_unit", value: Self.fahrenheit ? "fahrenheit" : "celsius")
        ]
        session.dataTask(with: u.url!) { [weak self] data, _, _ in
            let r = data.flatMap(Self.parse)
            DispatchQueue.main.async {
                self?.loading = false
                self?.failed = r == nil
                if let r = r { self?.report = r }
            }
        }.resume()
    }

    private static func parse(_ data: Data) -> Report? {
        guard let o = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let cur = o["current"] as? [String: Any], let daily = o["daily"] as? [String: Any],
              let t = (cur["temperature_2m"] as? NSNumber)?.doubleValue,
              let code = (cur["weather_code"] as? NSNumber)?.intValue,
              let hi = ((daily["temperature_2m_max"] as? [Any])?.first as? NSNumber)?.doubleValue,
              let lo = ((daily["temperature_2m_min"] as? [Any])?.first as? NSNumber)?.doubleValue
        else { return nil }
        return Report(temperature: t, high: hi, low: lo, code: code, at: Date())
    }

    /// Finds a place by name and keeps the best match.
    func find(_ name: String) {
        let q = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return }
        searching = true
        var u = URLComponents(string: "https://geocoding-api.open-meteo.com/v1/search")!
        u.queryItems = [.init(name: "name", value: q), .init(name: "count", value: "1"),
                        .init(name: "language", value: Locale.current.language.languageCode?.identifier ?? "en")]
        session.dataTask(with: u.url!) { [weak self] data, _, _ in
            var place: WidgetSettings.Place?
            if let d = data, let o = try? JSONSerialization.jsonObject(with: d) as? [String: Any],
               let first = (o["results"] as? [[String: Any]])?.first,
               let lat = (first["latitude"] as? NSNumber)?.doubleValue,
               let lon = (first["longitude"] as? NSNumber)?.doubleValue {
                place = .init(name: first["name"] as? String ?? q, latitude: lat, longitude: lon)
            }
            DispatchQueue.main.async {
                self?.searching = false
                if let p = place {
                    WidgetSettings.shared.place = p
                    self?.report = nil
                    self?.refreshIfStale(force: true)
                } else {
                    self?.failed = true
                }
            }
        }.resume()
    }

    static func symbol(_ code: Int) -> String {
        switch code {
        case 0: return "sun.max.fill"
        case 1, 2: return "cloud.sun.fill"
        case 3: return "cloud.fill"
        case 45, 48: return "cloud.fog.fill"
        case 51...57: return "cloud.drizzle.fill"
        case 61...67, 80...82: return "cloud.rain.fill"
        case 71...77, 85, 86: return "cloud.snow.fill"
        case 95...99: return "cloud.bolt.rain.fill"
        default: return "cloud.fill"
        }
    }

    static func words(_ code: Int) -> String {
        switch code {
        case 0: return "Clear"
        case 1: return "Mostly clear"
        case 2: return "Partly cloudy"
        case 3: return "Cloudy"
        case 45, 48: return "Fog"
        case 51...57: return "Drizzle"
        case 61...67, 80...82: return "Rain"
        case 71...77, 85, 86: return "Snow"
        case 95...99: return "Storms"
        default: return "Cloudy"
        }
    }
}

struct WeatherWidget: View {
    @ObservedObject var settings = WidgetSettings.shared
    @ObservedObject var weather = WeatherReader.shared
    @State private var draft = ""

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 6) {
                WidgetHeader(icon: "cloud.sun.fill", text: settings.place?.name ?? "Weather")
                Spacer(minLength: 0)
                if settings.place == nil {
                    pickPlace
                } else if let r = weather.report {
                    HStack(alignment: .center, spacing: 8) {
                        Image(systemName: WeatherReader.symbol(r.code))
                            .symbolRenderingMode(.multicolor)
                            .font(.nook(size: 24))
                            .ambience(.weather(r.code))
                        Text("\(Int(r.temperature.rounded()))°")
                            .font(.nook(size: 30, weight: .semibold).monospacedDigit()).tracking(-0.8)
                    }
                    Text(WeatherReader.words(r.code)).font(.nook(size: 12, weight: .medium)).lineLimit(1)
                    Text("H \(Int(r.high.rounded()))°  L \(Int(r.low.rounded()))°")
                        .font(.nook(size: 12).monospacedDigit()).foregroundColor(NotchStyle.secondary)
                } else if weather.failed {
                    Text("Couldn't reach the weather").font(.nook(size: 13, weight: .semibold))
                    Button("Try again") { weather.refreshIfStale(force: true) }
                        .buttonStyle(.bordered).controlSize(.small)
                } else {
                    ProgressView().controlSize(.small)
                }
            }
        }
        .onAppear { weather.refreshIfStale() }
        .contextMenu {
            Button("Change place…") { settings.place = nil }
        }
    }

    private var pickPlace: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Which city?").font(.nook(size: 13, weight: .semibold))
            TextField("City", text: $draft)
                .textFieldStyle(.roundedBorder)
                .controlSize(.small)
                .onSubmit { weather.find(draft) }
            if weather.searching { ProgressView().controlSize(.mini) }
        }
    }
}
