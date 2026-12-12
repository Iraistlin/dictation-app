import Foundation

struct HistoryEntry: Codable, Identifiable, Equatable {
    var id = UUID()
    var date: Date
    var text: String
    var raw: String
    var appName: String?
    var audioSeconds: Double
    var elapsedMs: Int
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

    private func save() {
        let list = entries
        let target = url
        DispatchQueue.global(qos: .utility).async {
            if let data = try? JSONEncoder().encode(list) { try? data.write(to: target, options: .atomic) }
        }
    }
}
