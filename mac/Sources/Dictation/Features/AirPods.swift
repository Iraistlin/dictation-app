import Foundation
import IOBluetooth

/// When AirPods (or Beats) connect, the notch shows them with their battery.
/// macOS tells Nook about each connection, so nothing runs in between. The
/// battery comes from a reading macOS doesn't document, so on some versions
/// only the name shows.
final class AirPodsWatcher: NSObject {
    static let shared = AirPodsWatcher()
    private var note: IOBluetoothUserNotification?

    func start() {
        guard note == nil else { return }
        note = IOBluetoothDevice.register(forConnectNotifications: self, selector: #selector(connected(_:device:)))
    }

    func stop() {
        note?.unregister()
        note = nil
    }

    @objc private func connected(_ note: IOBluetoothUserNotification, device: IOBluetoothDevice) {
        let name = device.name ?? ""
        let lower = name.lowercased()
        guard lower.contains("airpods") || lower.contains("beats") else { return }
        // The battery arrives a moment after the connection.
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            let icon = lower.contains("max") ? "airpodsmax" : lower.contains("pro") ? "airpodspro" : "airpods"
            if let level = Self.battery(device) {
                NotchActions.flash?(.level(icon: icon, value: Double(level) / 100, text: "\(level)%"), 4)
            } else {
                NotchActions.flash?(.notice(icon: icon, text: "Connected"), 3)
            }
        }
    }

    /// The lower of the two buds, or the single battery, from 1 to 100.
    private static func battery(_ d: IOBluetoothDevice) -> Int? {
        func read(_ key: String) -> Int? {
            guard d.responds(to: NSSelectorFromString(key)), let n = d.value(forKey: key) as? NSNumber else { return nil }
            let v = n.intValue
            return (1...100).contains(v) ? v : nil
        }
        let buds = [read("batteryPercentLeft"), read("batteryPercentRight")].compactMap { $0 }
        return buds.min() ?? read("batteryPercentSingle")
    }
}
