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

/// Time, Wi-Fi, Bluetooth, volume and battery, for beside the notch while the menu bar is hidden.
/// A click on any of them opens their controls.
///
/// Every version is drawn at its full natural width and never squeezed: squeezing let the
/// pieces slide over each other on a real MacBook (build 63). `StatusStrip.fitting` tries
/// the longest version first and steps down until one fits.
struct StatusStrip: View {
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var battery = BatteryMonitor.shared
    /// 0 shows everything; each step leaves one more thing out (see `fitting`).
    var level = 0
    /// Opens the controls.
    var open: () -> Void = {}

    /// The longest version of the strip that fits the room it's given.
    static func fitting(open: @escaping () -> Void) -> some View {
        ViewThatFits(in: .horizontal) {
            StatusStrip(level: 0, open: open)   // everything
            StatusStrip(level: 1, open: open)   // no weekday
            StatusStrip(level: 2, open: open)   // no volume or Bluetooth
            StatusStrip(level: 3, open: open)   // no battery percent
            StatusStrip(level: 4, open: open)   // battery and time
        }
        // Swap versions instantly. While the notch springs open the room beside the camera
        // can change mid-animation; animating that swap faded one version out over the next
        // for about half a second, so two strips showed on top of each other (Zach's photo
        // after build 67: "96%" twice, the clock over the battery).
        .transaction { $0.animation = nil }
    }

    private var volume: Bool { notch.showVolume && level < 2 }
    private var bluetooth: Bool { notch.showBluetooth && level < 2 }
    private var wifi: Bool { notch.showWiFi && level < 4 }
    private var percent: Bool { notch.showBatteryPercent && level < 3 }

    var body: some View {
        HStack(spacing: 10) {
            Button(action: open) {
                HStack(spacing: 12) {
                    // Wi-Fi and volume don't announce changes cheaply, so they're read every few seconds while on show.
                    if volume || wifi {
                        TimelineView(.periodic(from: .now, by: 5)) { _ in
                            HStack(spacing: 12) {
                                if volume, let v = SystemStatus.volume() {
                                    Image(systemName: SystemStatus.volumeSymbol(v)).font(.system(size: 12, weight: .medium))
                                }
                                if wifi {
                                    WiFiBars(bars: SystemStatus.wifiBars())
                                }
                            }
                            .fixedSize()
                        }
                    }
                    if bluetooth { BluetoothGlyph().frame(width: 7, height: 12) }
                    if let b = battery.state { BatteryBadge(state: b, percent: percent).fixedSize() }
                }
                .padding(.horizontal, 8)
                .frame(height: 24)
                .contentShape(Capsule())
            }
            .buttonStyle(StatusButtonStyle())
            .help("Wi-Fi, Bluetooth, sound and battery")
            ClockText(weekday: level < 1)
        }
        .lineLimit(1)
        .fixedSize()
        .foregroundColor(.white)
    }
}

/// A soft capsule behind the status icons on hover, so they read as one button.
struct StatusButtonStyle: ButtonStyle {
    @State private var hover = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(Capsule().fill(Color.white.opacity(configuration.isPressed ? 0.16 : hover ? 0.1 : 0)))
            .onHover { hover = $0 }
            .animation(.easeOut(duration: 0.12), value: hover)
    }
}

/// The Bluetooth rune, drawn here since SF Symbols has none.
struct BluetoothGlyph: View {
    var body: some View {
        GeometryReader { g in
            let w = g.size.width, h = g.size.height
            Path { p in
                p.move(to: CGPoint(x: 0, y: h * 0.28))
                p.addLine(to: CGPoint(x: w, y: h * 0.72))
                p.addLine(to: CGPoint(x: w * 0.5, y: h))
                p.addLine(to: CGPoint(x: w * 0.5, y: 0))
                p.addLine(to: CGPoint(x: w, y: h * 0.28))
                p.addLine(to: CGPoint(x: 0, y: h * 0.72))
            }
            .stroke(style: StrokeStyle(lineWidth: 1.5, lineCap: .round, lineJoin: .round))
        }
    }
}

struct ClockText: View {
    @EnvironmentObject var notch: NotchSettings
    var weekday = true

    var body: some View {
        TimelineView(.everyMinute) { ctx in
            Text(Self.format(ctx.date, h24: notch.clock24, weekday: weekday))
                .font(.system(size: 12, weight: .semibold).monospacedDigit())
                .lineLimit(1)
                .fixedSize()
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
                Text("\(state.percent)%")
                    .font(.system(size: 12, weight: .semibold).monospacedDigit())
                    .lineLimit(1)
                    .fixedSize()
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
