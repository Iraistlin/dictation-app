import AppKit
import Combine
import EventKit

/// Your next meeting today, from the calendars on this Mac (iCloud, Google,
/// Exchange: whatever Calendar.app shows). Read only when something changes,
/// never sent anywhere.
final class NextMeeting: ObservableObject {
    static let shared = NextMeeting()

    struct Meeting: Equatable {
        var title: String
        var start: Date
        var end: Date
        var color: NSColor?
        var calendar: String
        /// A video call link found in the event, if any.
        var link: URL?
    }

    enum Access: Equatable { case unknown, granted, denied }

    @Published private(set) var next: Meeting?
    @Published private(set) var access: Access = .unknown

    private let store = EKEventStore()
    private var observer: Any?
    private var timer: Timer?

    private init() {
        access = Self.currentAccess()
    }

    static func currentAccess() -> Access {
        let s = EKEventStore.authorizationStatus(for: .event)
        if #available(macOS 14.0, *) {
            switch s {
            case .fullAccess: return .granted
            case .notDetermined: return .unknown
            default: return .denied
            }
        }
        switch s {
        case .authorized: return .granted
        case .notDetermined: return .unknown
        default: return .denied
        }
    }

    /// Starts reading, asking for access the first time.
    func start() {
        access = Self.currentAccess()
        switch access {
        case .granted: begin()
        case .denied: break
        case .unknown: ask()
        }
    }

    func stop() {
        if let o = observer { NotificationCenter.default.removeObserver(o) }
        observer = nil
        timer?.invalidate()
        timer = nil
        next = nil
    }

    private func ask() {
        let done: (Bool, Error?) -> Void = { [weak self] ok, _ in
            DispatchQueue.main.async {
                self?.access = ok ? .granted : .denied
                if ok { self?.begin() }
            }
        }
        if #available(macOS 14.0, *) {
            store.requestFullAccessToEvents(completion: done)
        } else {
            store.requestAccess(to: .event, completion: done)
        }
    }

    private func begin() {
        if observer == nil {
            observer = NotificationCenter.default.addObserver(forName: .EKEventStoreChanged, object: store, queue: .main) { [weak self] _ in
                self?.refresh()
            }
        }
        refresh()
    }

    func refresh() {
        guard access == .granted else { return }
        let now = Date()
        let until = Calendar.current.date(byAdding: .hour, value: 18, to: now) ?? now.addingTimeInterval(18 * 3600)
        let predicate = store.predicateForEvents(withStart: now, end: until, calendars: nil)
        let found = store.events(matching: predicate)
            .filter { !$0.isAllDay && $0.endDate > now && $0.status != .canceled }
            .sorted { $0.startDate < $1.startDate }
            .first
        let m = found.map { e in
            Meeting(title: e.title ?? "Untitled",
                    start: e.startDate,
                    end: e.endDate,
                    color: e.calendar?.color,
                    calendar: e.calendar?.title ?? "",
                    link: Self.callLink(in: e))
        }
        if m != next { next = m }
        scheduleNextCheck(m, now: now)
    }

    /// One wake-up, when the shown meeting ends (or in an hour if there's none),
    /// instead of a clock ticking all day. Calendar edits arrive as notifications.
    private func scheduleNextCheck(_ m: Meeting?, now: Date) {
        timer?.invalidate()
        let at = m.map { $0.end.addingTimeInterval(1) } ?? now.addingTimeInterval(3600)
        let t = Timer(fire: at, interval: 0, repeats: false) { [weak self] _ in self?.refresh() }
        t.tolerance = 30
        RunLoop.main.add(t, forMode: .common)
        timer = t
    }

    /// The first Zoom, Meet, Teams or Webex link in the event.
    static func callLink(in e: EKEvent) -> URL? {
        var texts: [String] = []
        if let u = e.url { texts.append(u.absoluteString) }
        if let l = e.location { texts.append(l) }
        if let n = e.notes { texts.append(n) }
        return callLink(in: texts.joined(separator: " "))
    }

    static func callLink(in text: String) -> URL? {
        guard let detector = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue) else { return nil }
        let hosts = ["zoom.us", "meet.google.com", "teams.microsoft.com", "teams.live.com", "webex.com", "facetime.apple.com"]
        let range = NSRange(text.startIndex..., in: text)
        for match in detector.matches(in: text, range: range) {
            guard let u = match.url, u.scheme == "https", let host = u.host?.lowercased() else { continue }
            if hosts.contains(where: { host == $0 || host.hasSuffix("." + $0) }) { return u }
        }
        return nil
    }

    /// For pictures of the app.
    func preview() {
        access = .granted
        next = Meeting(title: "Design review", start: Date().addingTimeInterval(14 * 60), end: Date().addingTimeInterval(44 * 60),
                       color: NSColor.systemPurple, calendar: "Work", link: URL(string: "https://zoom.us/j/1"))
    }

    /// "in 14 min", "now", "at 3:30 PM".
    static func when(_ m: Meeting, now: Date = Date()) -> String {
        if m.start <= now { return "Now, until \(m.end.formatted(date: .omitted, time: .shortened))" }
        let mins = Int((m.start.timeIntervalSince(now) / 60).rounded(.up))
        if mins < 60 { return "In \(mins) min" }
        return m.start.formatted(date: .omitted, time: .shortened)
    }
}
