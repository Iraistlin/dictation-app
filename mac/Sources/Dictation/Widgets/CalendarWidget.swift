import SwiftUI

/// This month at a glance, with today marked. Optional dots for days with events.
struct CalendarWidget: View {
    @ObservedObject var settings = WidgetSettings.shared
    @ObservedObject var meetings = NextMeeting.shared
    @EnvironmentObject var notch: NotchSettings
    @State private var offset = 0
    @State private var busy: Set<Int> = []

    private var calendar: Calendar { Calendar.current }

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            let month = calendar.date(byAdding: .month, value: offset, to: ctx.date) ?? ctx.date
            NotchCard {
                VStack(alignment: .leading, spacing: 6) {
                    WidgetHeader(icon: "calendar", text: Self.title(month)) {
                        HStack(spacing: 2) {
                            step("chevron.left", -1)
                            step("chevron.right", 1)
                        }
                    }
                    grid(month, today: ctx.date)
                }
            }
            .onAppear { loadDots(month) }
            .onChange(of: offset) { _ in loadDots(calendar.date(byAdding: .month, value: offset, to: Date()) ?? Date()) }
            .onChange(of: settings.calendarDots) { _ in loadDots(month) }
        }
    }

    private func step(_ icon: String, _ by: Int) -> some View {
        Button { offset += by } label: {
            Image(systemName: icon).font(.system(size: 10, weight: .semibold)).frame(width: 18, height: 18)
        }
        .buttonStyle(.plain)
        .foregroundColor(NotchStyle.secondary)
        .help(by < 0 ? "Last month" : "Next month")
    }

    private func grid(_ month: Date, today: Date) -> some View {
        let days = Self.cells(for: month, calendar: calendar)
        let isThisMonth = calendar.isDate(month, equalTo: today, toGranularity: .month)
        let todayNumber = calendar.component(.day, from: today)
        let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)
        return LazyVGrid(columns: columns, spacing: 2) {
            ForEach(Array(Self.weekdayInitials(calendar).enumerated()), id: \.offset) { _, d in
                Text(d).font(.system(size: 9, weight: .semibold)).foregroundColor(NotchStyle.secondary)
            }
            ForEach(Array(days.enumerated()), id: \.offset) { _, day in
                if let n = day {
                    let isToday = isThisMonth && n == todayNumber
                    VStack(spacing: 1) {
                        Text("\(n)")
                            .font(.system(size: 10, weight: isToday ? .bold : .medium).monospacedDigit())
                            .foregroundColor(isToday ? .white : .white.opacity(0.86))
                            .frame(width: 18, height: 15)
                            .background(Circle().fill(isToday ? notch.accent.color : .clear).frame(width: 18, height: 18))
                        Circle().fill(busy.contains(n) ? notch.accent.color : .clear).frame(width: 3, height: 3)
                    }
                } else {
                    Color.clear.frame(height: 19)
                }
            }
        }
    }

    private func loadDots(_ month: Date) {
        guard settings.calendarDots, meetings.access == .granted else { busy = []; return }
        busy = meetings.daysWithEvents(in: month)
    }

    static func title(_ month: Date) -> String {
        let f = DateFormatter()
        f.setLocalizedDateFormatFromTemplate(Calendar.current.isDate(month, equalTo: Date(), toGranularity: .year) ? "MMMM" : "MMM yyyy")
        return f.string(from: month)
    }

    static func weekdayInitials(_ calendar: Calendar) -> [String] {
        let symbols = calendar.veryShortStandaloneWeekdaySymbols
        let first = calendar.firstWeekday - 1
        return Array(symbols[first...] + symbols[..<first])
    }

    /// Day numbers laid out in weeks, with blanks before the 1st.
    static func cells(for month: Date, calendar: Calendar) -> [Int?] {
        guard let start = calendar.date(from: calendar.dateComponents([.year, .month], from: month)),
              let range = calendar.range(of: .day, in: .month, for: start) else { return [] }
        let lead = (calendar.component(.weekday, from: start) - calendar.firstWeekday + 7) % 7
        return Array(repeating: nil, count: lead) + range.map { Optional($0) }
    }
}
