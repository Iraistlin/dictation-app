import Foundation
import DictationText

struct HistoryEntry: Codable, Identifiable, Equatable {
    var id = UUID()
    var date: Date
    var text: String
    var raw: String
    var appName: String?
    var audioSeconds: Double
    var elapsedMs: Int

    var item: HistoryTools.Item {
        HistoryTools.Item(date: date, text: text, appName: appName, audioSeconds: audioSeconds)
    }
}

/// Past dictations, newest first, kept in a small JSON file on this Mac only.
final class History: ObservableObject {
    static let shared = History()
    private let limit = 500

    @Published private(set) var entries: [HistoryEntry] = []

    private var url: URL { ModelStore.supportDir.appendingPathComponent("history.json") }

    private init() {
        if let data = try? Data(contentsOf: url),
           let list = try? JSONDecoder().decode([HistoryEntry].self, from: data) {
            entries = list
        }
    }

    func add(_ e: HistoryEntry) {
        entries.insert(e, at: 0)
        if entries.count > limit { entries.removeLast(entries.count - limit) }
        save()
    }

    /// For pictures of the app: shows these entries without saving them.
    func loadPreview(_ list: [HistoryEntry]) { entries = list }

    func remove(_ id: UUID) {
        entries.removeAll { $0.id == id }
        save()
    }

    func clear() {
        entries = []
        save()
    }

    /// Entries whose text or app has every word of `query` (case and accents ignored).
    func search(_ query: String) -> [HistoryEntry] {
        let q = query.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return entries }
        return entries.filter { HistoryTools.matches($0.item, query: q) }
    }

    /// Totals for the stats view: words, speed, time saved, streak, top apps.
    var stats: HistoryTools.Stats { HistoryTools.stats(entries.map(\.item)) }

    private func save() {
        let list = entries
        let target = url
        DispatchQueue.global(qos: .utility).async {
            do {
                try JSONEncoder().encode(list).write(to: target, options: .atomic)
            } catch {
                Log.storage.error("Couldn't save history: \(error.localizedDescription, privacy: .public)")
            }
        }
    }
}
