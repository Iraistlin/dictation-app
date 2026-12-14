import AppKit
import AudioToolbox
import CoreAudio
import CoreWLAN
import SwiftUI

/// The bits of the menu bar's right side that Nook can show itself: Wi-Fi
/// signal and output volume. Read only while they're on screen.
enum SystemStatus {
    /// Wi-Fi signal as 0 to 3 bars, or nil when Wi-Fi is off or not joined.
    static func wifiBars() -> Int? {
        guard let iface = CWWiFiClient.shared().interface(), iface.powerOn() else { return nil }
        let rssi = iface.rssiValue()
        guard rssi != 0 else { return nil }
        switch rssi {
        case ..<(-75): return 1
        case ..<(-62): return 2
        default: return 3
        }
    }

    /// Volume of the current output, 0 to 1, and whether it's muted. Nil when the device has no volume.
    static func volume() -> (level: Float, muted: Bool)? {
        var device = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        var address = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyDefaultOutputDevice,
                                                 mScope: kAudioObjectPropertyScopeGlobal,
                                                 mElement: kAudioObjectPropertyElementMain)
        guard AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &address, 0, nil, &size, &device) == noErr,
              device != 0 else { return nil }

        var level = Float32(0)
        size = UInt32(MemoryLayout<Float32>.size)
        address.mSelector = kAudioHardwareServiceDeviceProperty_VirtualMainVolume
        address.mScope = kAudioDevicePropertyScopeOutput
        guard AudioObjectHasProperty(device, &address),
              AudioObjectGetPropertyData(device, &address, 0, nil, &size, &level) == noErr else { return nil }

        var mute = UInt32(0)
        size = UInt32(MemoryLayout<UInt32>.size)
        address.mSelector = kAudioDevicePropertyMute
        let muted = AudioObjectHasProperty(device, &address)
            && AudioObjectGetPropertyData(device, &address, 0, nil, &size, &mute) == noErr
            && mute != 0
        return (Float(level), muted)
    }

    static func volumeSymbol(_ v: (level: Float, muted: Bool)) -> String {
        if v.muted || v.level < 0.01 { return "speaker.slash.fill" }
        if v.level < 0.34 { return "speaker.wave.1.fill" }
        if v.level < 0.67 { return "speaker.wave.2.fill" }
        return "speaker.wave.3.fill"
    }

    /// The macOS major version, read at run time: 13 for Ventura up to 27 for the newest.
    static var macOSMajor: Int { ProcessInfo.processInfo.operatingSystemVersion.majorVersion }
}

/// Time, Wi-Fi, volume and battery, for beside the notch while the menu bar is hidden.
struct StatusStrip: View {
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var battery = BatteryMonitor.shared
    /// Leaves out the clock when it already shows elsewhere.
    var clock = true

    var body: some View {
        HStack(spacing: 12) {
            // Wi-Fi and volume don't announce changes cheaply, so they're read every few seconds while on show.
            if notch.showWiFi || notch.showVolume {
                TimelineView(.periodic(from: .now, by: 5)) { _ in
                    HStack(spacing: 12) {
                        if notch.showVolume, let v = SystemStatus.volume() {
                            Image(systemName: SystemStatus.volumeSymbol(v)).font(.system(size: 12, weight: .medium))
                        }
                        if notch.showWiFi {
                            WiFiBars(bars: SystemStatus.wifiBars())
                        }
                    }
                }
            }
            if let b = battery.state { BatteryBadge(state: b, percent: notch.showBatteryPercent) }
            if clock { ClockText() }
        }
        .foregroundColor(.white)
    }
}

/// The time, as the menu bar shows it.
struct ClockText: View {
    @EnvironmentObject var notch: NotchSettings
    var weekday = true

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            Text(Self.format(ctx.date, h24: notch.clock24, weekday: weekday))
                .font(.system(size: 12, weight: .semibold).monospacedDigit())
        }
    }

    static func format(_ d: Date, h24: Bool, weekday: Bool) -> String {
        let f = DateFormatter()
        f.locale = Locale.current
        f.dateFormat = (weekday ? "EEE " : "") + (h24 ? "HH:mm" : "h:mm")
        return f.string(from: d)
    }
}

struct BatteryBadge: View {
    let state: BatteryState
    var percent = true

    var body: some View {
        HStack(spacing: 4) {
            if percent {
                Text("\(state.percent)%").font(.system(size: 12, weight: .semibold).monospacedDigit())
            }
            Image(systemName: state.symbol)
                .font(.system(size: 13))
                .foregroundColor(state.percent <= 15 && !state.onPower ? NotchStyle.amber : .white)
        }
    }
}

/// Three small bars, filled up to the signal. A slashed icon when Wi-Fi is off.
struct WiFiBars: View {
    let bars: Int?

    var body: some View {
        if let n = bars {
            Image(systemName: "wifi", variableValue: Double(n) / 3)
                .font(.system(size: 12, weight: .semibold))
        } else {
            Image(systemName: "wifi.slash").font(.system(size: 12, weight: .semibold)).foregroundColor(NotchStyle.secondary)
        }
    }
}
