import SwiftUI

/// Wi-Fi, Bluetooth, sound and battery, opened by clicking the status icons in the
/// open notch. It reads the system only while it's on screen.
struct ControlsPanel: View {
    static let size = CGSize(width: 760, height: 300)

    @ObservedObject var model: NotchModel
    @ObservedObject var controls = SystemControls.shared
    @ObservedObject var battery = BatteryMonitor.shared
    /// A light re-read while the panel is open, for changes made elsewhere.
    private let tick = Timer.publish(every: 4, on: .main, in: .common).autoconnect()

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            wifi.frame(width: 160)
            bluetooth
            sound
            power.frame(width: 150)
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .onAppear { controls.refresh() }
        .onReceive(tick) { _ in controls.refresh() }
    }

    // MARK: Wi-Fi

    private var wifi: some View {
        ControlCard(icon: wifiIcon, title: "Wi-Fi", on: controls.wifiOn, toggle: { controls.setWiFi($0) }) {
            if controls.wifiOn {
                Text(controls.wifiName ?? (controls.wifiBars == nil ? "Not connected" : "Connected"))
                    .font(.system(size: 13, weight: .semibold))
                    .lineLimit(1)
                if let b = controls.wifiBars {
                    Text(["Weak", "Fair", "Good", "Strong"][min(b, 3)] + " signal")
                        .font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
                }
            } else {
                Text("Off").font(.system(size: 13, weight: .semibold)).foregroundColor(NotchStyle.secondary)
            }
            Spacer(minLength: 0)
            PaneLink(text: "Wi-Fi Settings") { controls.open(.wifi) }
        }
    }

    private var wifiIcon: String { controls.wifiOn ? "wifi" : "wifi.slash" }

    // MARK: Bluetooth

    private var bluetooth: some View {
        ControlCard(icon: nil, title: "Bluetooth", on: controls.bluetoothOn ?? false,
                    toggle: controls.bluetoothOn == nil ? nil : { controls.setBluetooth($0) }) {
            if controls.bluetoothOn == true {
                if controls.devices.isEmpty {
                    Text("No paired devices").font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
                } else {
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(spacing: 2) {
                            ForEach(controls.devices.prefix(8)) { d in
                                DeviceRow(device: d, busy: controls.busy.contains(d.address)) { controls.toggle(d) }
                            }
                        }
                    }
                }
            } else {
                Text(controls.bluetoothOn == nil ? "Not available" : "Off")
                    .font(.system(size: 13, weight: .semibold)).foregroundColor(NotchStyle.secondary)
            }
            Spacer(minLength: 0)
            PaneLink(text: "Bluetooth Settings") { controls.open(.bluetooth) }
        }
    }

    // MARK: Sound

    private var sound: some View {
        ControlCard(icon: SystemStatus.volumeSymbol((level: controls.volume, muted: controls.muted)), title: "Sound",
                    on: !controls.muted, toggle: controls.hasVolume ? { controls.setMuted(!$0) } : nil) {
            if controls.hasVolume {
                HStack(spacing: 8) {
                    Image(systemName: "speaker.fill").font(.system(size: 10)).foregroundColor(NotchStyle.secondary)
                    Slider(value: Binding(get: { Double(controls.volume) }, set: { controls.setVolume(Float($0)) }), in: 0...1)
                        .controlSize(.small)
                    Image(systemName: "speaker.wave.3.fill").font(.system(size: 10)).foregroundColor(NotchStyle.secondary)
                }
            } else {
                Text("This output has no volume control").font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
            }
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 2) {
                    ForEach(controls.outputs) { o in
                        OutputRow(name: o.name, on: o.id == controls.output) { controls.setOutput(o.id) }
                    }
                }
            }
            Spacer(minLength: 0)
            PaneLink(text: "Sound Settings") { controls.open(.sound) }
        }
    }

    // MARK: Battery

    private var power: some View {
        ControlCard(icon: battery.state?.symbol ?? "battery.100", title: "Battery", on: nil, toggle: nil) {
            if let b = battery.state {
                Text("\(b.percent)%")
                    .font(.system(size: 28, weight: .semibold).monospacedDigit())
                Text(b.detail).font(.system(size: 12)).foregroundColor(NotchStyle.secondary).lineLimit(2)
            } else {
                Text("On power").font(.system(size: 13, weight: .semibold))
            }
            if controls.lowPower {
                Label("Low Power Mode", systemImage: "leaf.fill")
                    .font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.amber)
            }
            Spacer(minLength: 0)
            PaneLink(text: "Battery Settings") { controls.open(.battery) }
        }
    }
}

/// A card with a heading, an optional switch, and its controls.
private struct ControlCard<Content: View>: View {
    /// An SF Symbol, or nil for the Bluetooth glyph.
    let icon: String?
    let title: String
    let on: Bool?
    let toggle: ((Bool) -> Void)?
    @ViewBuilder let content: Content
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Group {
                    if let icon = icon {
                        Image(systemName: icon).font(.system(size: 13, weight: .semibold))
                    } else {
                        BluetoothGlyph().frame(width: 8, height: 13)
                    }
                }
                .frame(width: 28, height: 28)
                .background(Circle().fill((on ?? true) ? notch.accent.color.opacity(0.35) : Color.white.opacity(0.1)))
                Text(title).font(.system(size: 13, weight: .semibold)).lineLimit(1)
                Spacer(minLength: 4)
                if let on = on, let toggle = toggle {
                    Toggle("", isOn: Binding(get: { on }, set: toggle))
                        .toggleStyle(.switch)
                        .controlSize(.mini)
                        .labelsHidden()
                        .accessibilityLabel(title)
                }
            }
            content
        }
        .padding(14)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous).fill(NotchStyle.card))
    }
}

private struct DeviceRow: View {
    let device: SystemControls.Device
    let busy: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Circle()
                    .fill(device.connected ? NotchStyle.green : Color.white.opacity(0.25))
                    .frame(width: 6, height: 6)
                Text(device.name).font(.system(size: 12, weight: .medium)).lineLimit(1).truncationMode(.tail)
                Spacer(minLength: 4)
                if busy {
                    ProgressView().controlSize(.mini)
                } else {
                    Text(device.connected ? "Disconnect" : "Connect")
                        .font(.system(size: 11)).foregroundColor(NotchStyle.secondary)
                }
            }
            .padding(.horizontal, 8)
            .frame(height: 26)
            .contentShape(Rectangle())
        }
        .buttonStyle(RowButtonStyle())
        .disabled(busy)
    }
}

private struct OutputRow: View {
    let name: String
    let on: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .bold))
                    .opacity(on ? 1 : 0)
                Text(name).font(.system(size: 12, weight: on ? .semibold : .medium)).lineLimit(1)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 8)
            .frame(height: 24)
            .contentShape(Rectangle())
        }
        .buttonStyle(RowButtonStyle())
    }
}

/// A row that lights up under the pointer.
private struct RowButtonStyle: ButtonStyle {
    @State private var hover = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(configuration.isPressed ? NotchStyle.rowHover : hover ? NotchStyle.row : Color.clear))
            .onHover { hover = $0 }
    }
}

/// "Wi-Fi Settings…" and the like, at the bottom of a card.
private struct PaneLink: View {
    let text: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Text(text + "…")
                Image(systemName: "arrow.up.right").font(.system(size: 9, weight: .semibold))
            }
            .font(.system(size: 11, weight: .medium))
            .foregroundColor(NotchStyle.secondary)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .hoverGrow(1.04)
    }
}
