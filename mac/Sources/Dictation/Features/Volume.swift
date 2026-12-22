import AppKit
import AudioToolbox
import CoreAudio

/// The volume keys show the same small bar in the notch as brightness, instead of
/// the macOS pop-up. Nook catches only the volume up, down and mute keys, sets the
/// sound itself, and lets every other key through untouched (Accessibility, which
/// Nook already has for dictation). Volume changed anywhere else, in Control
/// Center, on AirPods or in an app, shows too: macOS tells Nook when it changes,
/// so nothing is checked on a timer and it costs no CPU at rest.
final class VolumeKeys {
    static let shared = VolumeKeys()
    private var tap: CFMachPort?
    private var source: CFRunLoopSource?
    private var device = AudioDeviceID(0)
    private var listening = false
    /// What the notch last showed, so a change Nook made itself isn't shown twice.
    private var shown: (level: Float, muted: Bool)?

    /// For the build's checks: how many times the bar came up, and what it said.
    private(set) var flashes = 0
    private(set) var lastText = ""

    private static let system = AudioObjectID(kAudioObjectSystemObject)
    private static var outputAddress = AudioObjectPropertyAddress(
        mSelector: kAudioHardwarePropertyDefaultOutputDevice,
        mScope: kAudioObjectPropertyScopeGlobal, mElement: kAudioObjectPropertyElementMain)
    private static var volumeAddress = AudioObjectPropertyAddress(
        mSelector: kAudioHardwareServiceDeviceProperty_VirtualMainVolume,
        mScope: kAudioDevicePropertyScopeOutput, mElement: kAudioObjectPropertyElementMain)
    private static var muteAddress = AudioObjectPropertyAddress(
        mSelector: kAudioDevicePropertyMute,
        mScope: kAudioDevicePropertyScopeOutput, mElement: kAudioObjectPropertyElementMain)

    private lazy var outputChanged: AudioObjectPropertyListenerBlock = { [weak self] _, _ in self?.follow() }
    private lazy var soundChanged: AudioObjectPropertyListenerBlock = { [weak self] _, _ in self?.changedElsewhere() }

    func start() {
        startListening()
        guard tap == nil, AXIsProcessTrusted() else { return }
        let mask = CGEventMask(1) << 14 // system-defined events: media, brightness and volume keys
        let callback: CGEventTapCallBack = { _, type, event, _ in
            if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
                if let t = VolumeKeys.shared.tap { CGEvent.tapEnable(tap: t, enable: true) }
                return Unmanaged.passUnretained(event)
            }
            return VolumeKeys.shared.handle(event) ? nil : Unmanaged.passUnretained(event)
        }
        guard let t = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
                                        eventsOfInterest: mask, callback: callback, userInfo: nil) else { return }
        tap = t
        source = CFMachPortCreateRunLoopSource(nil, t, 0)
        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)
        CGEvent.tapEnable(tap: t, enable: true)
    }

    func stop() {
        if let t = tap { CGEvent.tapEnable(tap: t, enable: false) }
        if let s = source { CFRunLoopRemoveSource(CFRunLoopGetMain(), s, .commonModes) }
        tap = nil
        source = nil
        stopListening()
    }

    // MARK: Keys

    /// True when the event was a volume key and Nook handled it.
    private func handle(_ event: CGEvent) -> Bool {
        guard let e = NSEvent(cgEvent: event), e.subtype.rawValue == 8 else { return false }
        let key = (e.data1 & 0xFFFF_0000) >> 16
        let down = ((e.data1 & 0xFF00) >> 8) == 0xA
        // 0 volume up, 1 volume down, 7 mute.
        guard key == 0 || key == 1 || key == 7 else { return false }
        let dev = Self.defaultOutput()
        // Speakers macOS can't set (some HDMI screens): leave the key to macOS, which says so.
        guard dev != 0, Self.settable(dev, &Self.volumeAddress), let now = SystemStatus.volume() else { return false }
        guard down else { return true }
        var level = now.level
        var muted = now.muted
        if key == 7 {
            muted.toggle()
        } else {
            let fine = e.modifierFlags.contains(.option) && e.modifierFlags.contains(.shift)
            let step: Float = fine ? 1 / 64 : 1 / 16
            level = min(1, max(0, ((level / step).rounded() + (key == 0 ? 1 : -1)) * step))
            muted = false
        }
        Self.set(dev, level: level, muted: muted)
        DispatchQueue.main.async { self.show(level, muted) }
        return true
    }

    // MARK: Changes made elsewhere

    private func startListening() {
        guard !listening else { return }
        listening = true
        AudioObjectAddPropertyListenerBlock(Self.system, &Self.outputAddress, .main, outputChanged)
        follow()
    }

    private func stopListening() {
        guard listening else { return }
        listening = false
        AudioObjectRemovePropertyListenerBlock(Self.system, &Self.outputAddress, .main, outputChanged)
        unwatch()
    }

    /// The sound now plays somewhere else (AirPods, a screen): watch that device instead.
    private func follow() {
        unwatch()
        device = Self.defaultOutput()
        guard device != 0 else { return }
        if AudioObjectHasProperty(device, &Self.volumeAddress) {
            AudioObjectAddPropertyListenerBlock(device, &Self.volumeAddress, .main, soundChanged)
        }
        if AudioObjectHasProperty(device, &Self.muteAddress) {
            AudioObjectAddPropertyListenerBlock(device, &Self.muteAddress, .main, soundChanged)
        }
        // Switching speakers isn't a volume change; remember where it stands without showing it.
        shown = SystemStatus.volume()
    }

    private func unwatch() {
        guard device != 0 else { return }
        AudioObjectRemovePropertyListenerBlock(device, &Self.volumeAddress, .main, soundChanged)
        AudioObjectRemovePropertyListenerBlock(device, &Self.muteAddress, .main, soundChanged)
        device = 0
    }

    private func changedElsewhere() {
        guard let v = SystemStatus.volume() else { return }
        // The sound controls in the open notch have their own slider.
        if NotchActions.isOpen?() == true { shown = v; return }
        show(v.level, v.muted)
    }

    private func show(_ level: Float, _ muted: Bool) {
        if let s = shown, s.muted == muted, abs(s.level - level) < 0.004 { return }
        shown = (level, muted)
        let off = muted || level < 0.01
        let text = muted ? "Muted" : "\(Int((Double(level) * 100).rounded()))%"
        flashes += 1
        lastText = text
        NotchActions.flash?(.level(icon: SystemStatus.volumeSymbol((level, muted)),
                                   value: off ? -1 : Double(level), text: text), 1.5)
    }

    // MARK: Core Audio

    static func defaultOutput() -> AudioDeviceID {
        var dev = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        AudioObjectGetPropertyData(system, &outputAddress, 0, nil, &size, &dev)
        return dev
    }

    private static func settable(_ dev: AudioDeviceID, _ address: inout AudioObjectPropertyAddress) -> Bool {
        guard AudioObjectHasProperty(dev, &address) else { return false }
        var ok = DarwinBoolean(false)
        return AudioObjectIsPropertySettable(dev, &address, &ok) == noErr && ok.boolValue
    }

    static func set(_ dev: AudioDeviceID, level: Float, muted: Bool) {
        var v = Float32(level)
        AudioObjectSetPropertyData(dev, &volumeAddress, 0, nil, UInt32(MemoryLayout<Float32>.size), &v)
        if settable(dev, &muteAddress) {
            var m = UInt32(muted ? 1 : 0)
            AudioObjectSetPropertyData(dev, &muteAddress, 0, nil, UInt32(MemoryLayout<UInt32>.size), &m)
        }
    }
}

/// For the build's checks only: with NOOK_VOLUME_TEST set, presses the volume keys the
/// way the keyboard does, changes the volume the way Control Center does, and says
/// whether the notch showed each one. Puts the volume back after.
enum VolumeTest {
    static func startIfAsked() {
        guard ProcessInfo.processInfo.environment["NOOK_VOLUME_TEST"] != nil else { return }
        setlinebuf(stdout)  // the check reads this log after the app is stopped
        let v = VolumeKeys.shared
        func now() -> String {
            guard let s = SystemStatus.volume() else { return "no volume on this output" }
            return "\(Int((s.level * 100).rounded()))%\(s.muted ? ", muted" : "")"
        }
        func press(_ key: Int) {
            for state in [0xA, 0xB] {
                let e = NSEvent.otherEvent(with: .systemDefined, location: .zero, modifierFlags: [], timestamp: 0,
                                           windowNumber: 0, context: nil, subtype: 8,
                                           data1: (key << 16) | (state << 8), data2: -1)
                e?.cgEvent?.post(tap: .cghidEventTap)
            }
        }
        var start: (level: Float, muted: Bool)?
        let steps: [(Double, () -> Void)] = [
            (3, {
                start = SystemStatus.volume()
                print("Volume test: Accessibility allowed: \(AXIsProcessTrusted() ? "yes" : "no"); output: \(now())")
                if start != nil { VolumeKeys.set(VolumeKeys.defaultOutput(), level: 0.5, muted: false) }
            }),
            (4.5, { print("Volume test: set to 50% elsewhere, notch showed: \(v.lastText) (\(v.flashes) so far)") }),
            (5, { press(0) }),
            (6, { print("Volume test: after volume up: \(now()), notch showed: \(v.lastText) (\(v.flashes))") }),
            (6.5, { press(1); press(1) }),
            (7.5, { print("Volume test: after volume down twice: \(now()), notch showed: \(v.lastText) (\(v.flashes))") }),
            (8, { press(7) }),
            (9, { print("Volume test: after mute: \(now()), notch showed: \(v.lastText) (\(v.flashes))") }),
            (9.5, { press(7) }),
            (10.5, { print("Volume test: after unmute: \(now()), notch showed: \(v.lastText) (\(v.flashes))") }),
            (11, {
                if let s = start { VolumeKeys.set(VolumeKeys.defaultOutput(), level: s.level, muted: s.muted) }
                print("Volume test: put back to \(now())")
            }),
        ]
        for (t, step) in steps { DispatchQueue.main.asyncAfter(deadline: .now() + t, execute: step) }
    }
}
