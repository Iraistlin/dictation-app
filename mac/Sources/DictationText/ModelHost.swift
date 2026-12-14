import Foundation

/// A model the app loads and unloads: the speech model, the text model, and
/// any model a later feature adds.
public protocol HostedModel: AnyObject {
    /// A short name for logs, like "speech" or "text".
    var hostName: String { get }
    /// About how much memory the model holds once loaded.
    var residentBytes: Int64 { get }
    /// Whether it is loaded now. Must be safe to read from any thread.
    var isLoadedNow: Bool { get }
    /// Frees its memory after any work already queued. Safe from any thread.
    func unloadSoon()
}

/// Keeps the loaded models within one memory budget.
///
/// Every model calls `makeRoom(for:)` just before it loads. If the models
/// already loaded plus the new one would go over the budget, the host unloads
/// the others, the least recently used first, until it fits. The speech and
/// text models fit together, so dictation keeps both; a bigger model added
/// later (a coding model, say) would push them out while it runs, and they
/// load again when they're next needed.
public final class ModelHost {
    public static let shared = ModelHost(budgetBytes: ModelHost.defaultBudget())

    /// A quarter of the machine's memory, and never less than 1.5 GB:
    /// 2 GB on an 8 GB Mac.
    public static func defaultBudget(physicalMemory: UInt64 = ProcessInfo.processInfo.physicalMemory) -> Int64 {
        max(1_500_000_000, Int64(physicalMemory / 4))
    }

    public let budgetBytes: Int64
    /// Keep only one model in memory: loading one unloads every other.
    /// Dictation then holds the speech model while you talk and swaps in
    /// the text model for the cleanup, so it peaks at the bigger of the two
    /// instead of both together.
    public var oneAtATime: Bool {
        get { lock.sync { oneOnly } }
        set { lock.sync { oneOnly = newValue } }
    }
    private var oneOnly = false
    private let lock = NSLock()
    private var entries: [Entry] = []
    private var clock: UInt64 = 0

    private struct Entry {
        weak var model: HostedModel?
        var lastUsed: UInt64
    }

    public init(budgetBytes: Int64) {
        self.budgetBytes = budgetBytes
    }

    /// Call just before `model` loads. Unloads other loaded models, least
    /// recently used first, until everything fits. Returns the names of the
    /// models it unloaded.
    @discardableResult
    public func makeRoom(for model: HostedModel) -> [String] {
        let victims: [HostedModel] = lock.sync {
            markUsedLocked(model)
            let others = entries
                .compactMap { entry -> (HostedModel, UInt64)? in
                    guard let other = entry.model, other !== model, other.isLoadedNow else { return nil }
                    return (other, entry.lastUsed)
                }
                .sorted { $0.1 < $1.1 }
                .map { $0.0 }
            var total = others.reduce(model.residentBytes) { $0 + $1.residentBytes }
            var out: [HostedModel] = []
            for other in others where oneOnly || total > budgetBytes {
                out.append(other)
                total -= other.residentBytes
            }
            return out
        }
        for victim in victims {
            NSLog("Dictation: unloading the \(victim.hostName) model to make room for the \(model.hostName) model")
            victim.unloadSoon()
        }
        return victims.map(\.hostName)
    }

    /// Call when a model does work, so it counts as recently used.
    public func used(_ model: HostedModel) {
        lock.sync { markUsedLocked(model) }
    }

    private func markUsedLocked(_ model: HostedModel) {
        clock += 1
        entries.removeAll { $0.model == nil }
        if let i = entries.firstIndex(where: { $0.model === model }) {
            entries[i].lastUsed = clock
        } else {
            entries.append(Entry(model: model, lastUsed: clock))
        }
    }
}

/// A Bool that any thread can read and write.
public final class LockedFlag {
    private let lock = NSLock()
    private var stored: Bool

    public init(_ value: Bool = false) {
        stored = value
    }

    public var value: Bool {
        get { lock.sync { stored } }
        set { lock.sync { stored = newValue } }
    }
}

extension NSLock {
    /// Runs `body` holding the lock. (NSLock's own withLock needs macOS 14.)
    func sync<T>(_ body: () throws -> T) rethrows -> T {
        lock()
        defer { unlock() }
        return try body()
    }
}
