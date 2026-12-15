import Combine
import Foundation

/// The widgets on one board, in order, and whether it's being edited.
/// Saved to `board-<name>.json` in Nook's folder. A widget that isn't on any
/// board is never made, and its reader never starts, so it costs nothing.
final class WidgetBoard: ObservableObject {
    /// Nook's Home tab.
    static let home = WidgetBoard(name: "home", defaults: [.music, .meeting, .battery])

    let name: String
    @Published private(set) var kinds: [WidgetKind]
    @Published var editing = false

    /// Starts and stops what widgets read in the background (iMessages, weather).
    /// Called with every board's kinds after each change.
    static var onChange: (([WidgetKind]) -> Void)?

    private var file: String { "board-\(name).json" }

    init(name: String, defaults: [WidgetKind]) {
        self.name = name
        kinds = NookData.load([String].self, from: "board-\(name).json")
            .map { $0.compactMap(WidgetKind.init(rawValue:)) } ?? defaults
    }

    func contains(_ kind: WidgetKind) -> Bool { kinds.contains(kind) }

    /// Widgets that could still be added.
    var available: [WidgetKind] { WidgetKind.allCases.filter { !kinds.contains($0) } }

    func add(_ kind: WidgetKind) {
        guard !kinds.contains(kind) else { return }
        kinds.append(kind)
        changed()
    }

    func remove(_ kind: WidgetKind) {
        kinds.removeAll { $0 == kind }
        changed()
    }

    func set(_ kind: WidgetKind, on: Bool) { on ? add(kind) : remove(kind) }

    /// Moves `kind` to where `target` is (drag and drop).
    func move(_ kind: WidgetKind, to target: WidgetKind) {
        guard kind != target, let from = kinds.firstIndex(of: kind), let to = kinds.firstIndex(of: target) else { return }
        kinds.remove(at: from)
        kinds.insert(kind, at: to)
        changed()
    }

    func move(_ kind: WidgetKind, by step: Int) {
        guard let i = kinds.firstIndex(of: kind) else { return }
        let j = min(max(i + step, 0), kinds.count - 1)
        guard i != j else { return }
        kinds.swapAt(i, j)
        changed()
    }

    /// For pictures of the app: shows these widgets without saving them.
    func preview(_ list: [WidgetKind]) { kinds = list }

    private func changed() {
        NookData.save(kinds.map(\.rawValue), to: file)
        Self.onChange?(kinds)
    }
}
