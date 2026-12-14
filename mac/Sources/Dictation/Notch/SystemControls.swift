import AppKit
import AudioToolbox
import CoreAudio
import CoreWLAN
import IOBluetooth

/// Wi-Fi, Bluetooth, sound and battery, read and changed for the controls panel.
/// Nothing here runs until the panel opens, and it stops when the panel closes.
final class SystemControls: ObservableObject {
    static let shared = SystemControls()

    struct Output: Identifiable, Equatable {
        let id: AudioDeviceID
        let name: String
    }

    struct Device: Identifiable, Equatable {
        var id: String { address }
        let address: String
        let name: String
        var connected: Bool
    }

    @Published private(set) var wifiOn = false
    @Published private(set) var wifiName: String?
    @Published private(set) var wifiBars: Int?
    /// Nil when this Mac has no Bluetooth, or Nook can't tell.
    @Published private(set) var bluetoothOn: Bool?
    @Published private(set) var devices: [Device] = []
    /// Addresses being connected or disconnected right now.
    @Published private(set) var busy: Set<String> = []
    @Published private(set) var volume: Float = 0
    @Published private(set) var muted = false
    @Published private(set) var hasVolume = false
    @Published private(set) var outputs: [Output] = []
    @Published private(set) var output: AudioDeviceID = 0
    @Published private(set) var lowPower = false

    private let work = DispatchQueue(label: "nook.controls", qos: .userInitiated)
    /// Set while drawing pictures of the app, which use sample values.
    private var previewing = false

    /// Reads everything again. Cheap, and only called while the panel is open.
    func refresh() {
        guard !previewing else { return }
        let iface = CWWiFiClient.shared().interface()
        wifiOn = iface?.powerOn() ?? false
        wifiName = wifiOn ? iface?.ssid() : nil
        wifiBars = wifiOn ? SystemStatus.wifiBars() : nil
        let dev = Self.defaultOutput()
        output = dev
        outputs = Self.outputDevices()
        if let v = SystemStatus.volume() {
            volume = v.level
            muted = v.muted
            hasVolume = true
        } else {
            hasVolume = false
        }
        lowPower = ProcessInfo.processInfo.isLowPowerModeEnabled
        work.async { [weak self] in
            let on = Self.bluetoothPower()
            let list = (on ?? false) ? Self.pairedDevices() : []
            DispatchQueue.main.async {
                self?.bluetoothOn = on
                self?.devices = list
            }
        }
    }

    // MARK: Wi-Fi

    func setWiFi(_ on: Bool) {
        try? CWWiFiClient.shared().interface()?.setPower(on)
        wifiOn = on
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in self?.refresh() }
    }

    // MARK: Bluetooth

    private typealias SetPower = @convention(c) (Int32) -> Void
    private typealias GetPower = @convention(c) () -> Int32
    private static let bluetoothLib = dlopen("/System/Library/Frameworks/IOBluetooth.framework/IOBluetooth", RTLD_LAZY)
    private static let setPowerFn: SetPower? = {
        guard let lib = bluetoothLib, let f = dlsym(lib, "IOBluetoothPreferenceSetControllerPowerState") else { return nil }
        return unsafeBitCast(f, to: SetPower.self)
    }()
    private static let getPowerFn: GetPower? = {
        guard let lib = bluetoothLib, let f = dlsym(lib, "IOBluetoothPreferenceGetControllerPowerState") else { return nil }
        return unsafeBitCast(f, to: GetPower.self)
    }()

    /// Whether Nook can turn Bluetooth on and off itself (otherwise the switch opens Settings).
    var canSetBluetooth: Bool { Self.setPowerFn != nil }

    func setBluetooth(_ on: Bool) {
        guard let set = Self.setPowerFn else { open(.bluetooth); return }
        bluetoothOn = on
        work.async { [weak self] in
            set(on ? 1 : 0)
            Thread.sleep(forTimeInterval: 1.5)
            DispatchQueue.main.async { self?.refresh() }
        }
    }

    func toggle(_ d: Device) {
        guard !busy.contains(d.address) else { return }
        busy.insert(d.address)
        work.async { [weak self] in
            if let dev = IOBluetoothDevice(addressString: d.address) {
                if dev.isConnected() { _ = dev.closeConnection() } else { _ = dev.openConnection() }
            }
            let list = Self.pairedDevices()
            DispatchQueue.main.async {
                self?.busy.remove(d.address)
                self?.devices = list
            }
        }
    }

    private static func bluetoothPower() -> Bool? {
        guard IOBluetoothHostController.default() != nil, let get = getPowerFn else { return nil }
        return get() != 0
    }

    private static func pairedDevices() -> [Device] {
        let all = (IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice]) ?? []
        return all.compactMap { d in
            guard let addr = d.addressString else { return nil }
            return Device(address: addr, name: d.name ?? addr, connected: d.isConnected())
        }
        .sorted { ($0.connected ? 0 : 1, $0.name) < ($1.connected ? 0 : 1, $1.name) }
    }

    // MARK: Sound

    func setVolume(_ v: Float) {
        var level = Float32(max(0, min(1, v)))
        var address = AudioObjectPropertyAddress(mSelector: kAudioHardwareServiceDeviceProperty_VirtualMainVolume,
                                                 mScope: kAudioDevicePropertyScopeOutput,
                                                 mElement: kAudioObjectPropertyElementMain)
        let dev = Self.defaultOutput()
        guard AudioObjectHasProperty(dev, &address) else { return }
        AudioObjectSetPropertyData(dev, &address, 0, nil, UInt32(MemoryLayout<Float32>.size), &level)
        volume = level
        if muted && level > 0 { setMuted(false) }
    }

    func setMuted(_ on: Bool) {
        var value = UInt32(on ? 1 : 0)
        var address = AudioObjectPropertyAddress(mSelector: kAudioDevicePropertyMute,
                                                 mScope: kAudioDevicePropertyScopeOutput,
                                                 mElement: kAudioObjectPropertyElementMain)
        let dev = Self.defaultOutput()
        guard AudioObjectHasProperty(dev, &address) else { return }
        AudioObjectSetPropertyData(dev, &address, 0, nil, UInt32(MemoryLayout<UInt32>.size), &value)
        muted = on
    }

    func setOutput(_ id: AudioDeviceID) {
        var dev = id
        var address = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyDefaultOutputDevice,
                                                 mScope: kAudioObjectPropertyScopeGlobal,
                                                 mElement: kAudioObjectPropertyElementMain)
        AudioObjectSetPropertyData(AudioObjectID(kAudioObjectSystemObject), &address, 0, nil,
                                   UInt32(MemoryLayout<AudioDeviceID>.size), &dev)
        refresh()
    }

    private static func defaultOutput() -> AudioDeviceID {
        var dev = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        var address = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyDefaultOutputDevice,
                                                 mScope: kAudioObjectPropertyScopeGlobal,
                                                 mElement: kAudioObjectPropertyElementMain)
        AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &address, 0, nil, &size, &dev)
        return dev
    }

    /// Every device that plays sound, by name.
    private static func outputDevices() -> [Output] {
        var address = AudioObjectPropertyAddress(mSelector: kAudioHardwarePropertyDevices,
                                                 mScope: kAudioObjectPropertyScopeGlobal,
                                                 mElement: kAudioObjectPropertyElementMain)
        var size = UInt32(0)
        let system = AudioObjectID(kAudioObjectSystemObject)
        guard AudioObjectGetPropertyDataSize(system, &address, 0, nil, &size) == noErr, size > 0 else { return [] }
        var ids = [AudioDeviceID](repeating: 0, count: Int(size) / MemoryLayout<AudioDeviceID>.size)
        guard AudioObjectGetPropertyData(system, &address, 0, nil, &size, &ids) == noErr else { return [] }
        return ids.compactMap { id in
            var streams = AudioObjectPropertyAddress(mSelector: kAudioDevicePropertyStreams,
                                                     mScope: kAudioDevicePropertyScopeOutput,
                                                     mElement: kAudioObjectPropertyElementMain)
            var n = UInt32(0)
            guard AudioObjectGetPropertyDataSize(id, &streams, 0, nil, &n) == noErr, n > 0 else { return nil }
            var nameAddress = AudioObjectPropertyAddress(mSelector: kAudioObjectPropertyName,
                                                         mScope: kAudioObjectPropertyScopeGlobal,
                                                         mElement: kAudioObjectPropertyElementMain)
            var name: Unmanaged<CFString>?
            var nameSize = UInt32(MemoryLayout<Unmanaged<CFString>?>.size)
            guard AudioObjectGetPropertyData(id, &nameAddress, 0, nil, &nameSize, &name) == noErr,
                  let cf = name?.takeRetainedValue() else { return nil }
            return Output(id: id, name: cf as String)
        }
    }

    // MARK: System Settings

    enum Pane {
        case wifi, bluetooth, sound, battery
        var url: String {
            switch self {
            case .wifi: return "x-apple.systempreferences:com.apple.wifi-settings-extension"
            case .bluetooth: return "x-apple.systempreferences:com.apple.BluetoothSettings"
            case .sound: return "x-apple.systempreferences:com.apple.Sound-Settings.extension"
            case .battery: return "x-apple.systempreferences:com.apple.Battery-Settings.extension"
            }
        }
    }

    func open(_ pane: Pane) {
        if let url = URL(string: pane.url) { NSWorkspace.shared.open(url) }
    }

    /// Sample values for the screenshots.
    func preview() {
        previewing = true
        wifiOn = true
        wifiName = "Home"
        wifiBars = 3
        bluetoothOn = true
        devices = [
            Device(address: "a", name: "AirPods Pro", connected: true),
            Device(address: "b", name: "Magic Keyboard", connected: false),
            Device(address: "c", name: "MX Master 3S", connected: false),
        ]
        hasVolume = true
        volume = 0.55
        muted = false
        outputs = [Output(id: 1, name: "MacBook Air Speakers"), Output(id: 2, name: "AirPods Pro")]
        output = 1
        lowPower = false
    }
}
