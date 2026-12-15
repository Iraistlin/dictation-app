import SwiftUI

/// The time here and in up to four other cities. No internet needed.
struct WorldClockWidget: View {
    @ObservedObject var settings = WidgetSettings.shared

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                WidgetHeader(icon: "globe", text: "World clock") { addMenu }
                TimelineView(.everyMinute) { ctx in
                    VStack(alignment: .leading, spacing: 7) {
                        ForEach(settings.cities) { city in row(city, now: ctx.date) }
                        if settings.cities.isEmpty {
                            Text("Add a city with +").font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
                        }
                    }
                }
            }
        }
    }

    private var addMenu: some View {
        Menu {
            ForEach(WidgetSettings.knownCities.filter { !settings.cities.contains($0) }) { c in
                Button(c.name) { settings.cities.append(c) }
            }
        } label: {
            Image(systemName: "plus").font(.system(size: 10, weight: .semibold))
        }
        .menuStyle(.borderlessButton)
        .menuIndicator(.hidden)
        .fixedSize()
        .disabled(settings.cities.count >= 4)
        .help(settings.cities.count >= 4 ? "Four cities at most. Right-click one to remove it." : "Add a city")
    }

    private func row(_ city: WidgetSettings.City, now: Date) -> some View {
        let zone = TimeZone(identifier: city.zone) ?? .current
        return HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 0) {
                Text(city.name).font(.system(size: 12, weight: .semibold)).lineLimit(1)
                Text(Self.dayNote(zone, now: now)).font(.system(size: 10)).foregroundColor(NotchStyle.secondary)
            }
            Spacer(minLength: 4)
            Text(Self.time(now, zone)).font(.system(size: 15, weight: .semibold).monospacedDigit()).tracking(-0.3)
        }
        .contextMenu {
            Button("Remove \(city.name)") { settings.cities.removeAll { $0 == city } }
        }
    }

    static func time(_ date: Date, _ zone: TimeZone) -> String {
        let f = DateFormatter()
        f.timeZone = zone
        f.timeStyle = .short
        f.dateStyle = .none
        return f.string(from: date)
    }

    /// "Today", "Tomorrow" or "Yesterday", with the hours ahead or behind.
    static func dayNote(_ zone: TimeZone, now: Date) -> String {
        var here = Calendar.current
        var there = Calendar.current
        here.timeZone = .current
        there.timeZone = zone
        let a = here.dateComponents([.year, .month, .day], from: now)
        let b = there.dateComponents([.year, .month, .day], from: now)
        let dayDiff = (here.date(from: b).map { here.dateComponents([.day], from: here.date(from: a) ?? now, to: $0).day ?? 0 }) ?? 0
        let hours = Double(zone.secondsFromGMT(for: now) - TimeZone.current.secondsFromGMT(for: now)) / 3600
        let day = dayDiff > 0 ? "Tomorrow" : dayDiff < 0 ? "Yesterday" : "Today"
        if hours == 0 { return day }
        let h = hours == hours.rounded() ? String(Int(abs(hours))) : String(format: "%.1f", abs(hours))
        return "\(day), \(h) h \(hours > 0 ? "ahead" : "behind")"
    }
}
