import Combine
import Foundation
import IOKit.ps

/// The internal battery's charge, read from IOKit. Nil on a Mac without one.
struct BatteryState: Equatable {
    var percent: Int
    var charging: Bool
    var onPower: Bool
    /// Minutes left on battery, or until full while charging; nil while macOS is still working it out.
    var minutesLeft: Int?

    static func read() -> BatteryState? {
        guard let info = IOPSCopyPowerSourcesInfo()?.takeRetainedValue(),
              let list = IOPSCopyPowerSourcesList(info)?.takeRetainedValue() as? [CFTypeRef] else { return nil }
        for source in list {
            guard let d = IOPSGetPowerSourceDescription(info, source)?.takeUnretainedValue() as? [String: Any],
                  (d[kIOPSTypeKey] as? String) == kIOPSInternalBatteryType,
                  let now = d[kIOPSCurrentCapacityKey] as? Int,
                  let max = d[kIOPSMaxCapacityKey] as? Int, max > 0 else { continue }
            let onPower = (d[kIOPSPowerSourceStateKey] as? String) == kIOPSACPowerValue
            let charging = d[kIOPSIsChargingKey] as? Bool ?? false
            let key = charging ? kIOPSTimeToFullChargeKey : kIOPSTimeToEmptyKey
            let mins = (d[key] as? Int).flatMap { $0 > 0 ? $0 : nil }
            return BatteryState(percent: Int((Double(now) / Double(max) * 100).rounded()),
                                charging: charging, onPower: onPower, minutesLeft: (onPower && !charging) ? nil : mins)
        }
        return nil
    }

    /// The SF Symbol for this level.
    var symbol: String {
        if charging { return "battery.100.bolt" }
        switch percent {
        case ..<13: return "battery.0"
        case ..<38: return "battery.25"
        case ..<63: return "battery.50"
        case ..<88: return "battery.75"
        default: return "battery.100"
        }
    }

    /// "2 h 10 min left", "45 min to full", "Fully charged".
    var detail: String {
        if onPower && !charging { return percent >= 99 ? "Fully charged" : "On power, not charging" }
        guard let m = minutesLeft else { return charging ? "Charging" : "On battery" }
        let text = m >= 60 ? "\(m / 60) h \(m % 60) min" : "\(m) min"
        return charging ? "\(text) to full" : "\(text) left"
    }
}

/// Tells the notch when the battery changes, from macOS's own power
/// notifications, so nothing is polled.
final class BatteryMonitor: ObservableObject {
    static let shared = BatteryMonitor()

    @Published private(set) var state: BatteryState?
    private var source: CFRunLoopSource?

    private init() {
        state = BatteryState.read()
        let context = Unmanaged.passUnretained(self).toOpaque()
        if let s = IOPSNotificationCreateRunLoopSource({ ctx in
            guard let ctx = ctx else { return }
            let me = Unmanaged<BatteryMonitor>.fromOpaque(ctx).takeUnretainedValue()
            DispatchQueue.main.async { me.update() }
        }, context)?.takeRetainedValue() {
            CFRunLoopAddSource(CFRunLoopGetMain(), s, .defaultMode)
            source = s
        }
    }

    private func update() {
        let new = BatteryState.read()
        if new != state { state = new }
    }

    /// For pictures of the app.
    func preview(_ s: BatteryState?) { state = s }
}
