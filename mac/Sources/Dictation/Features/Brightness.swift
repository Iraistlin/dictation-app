import AppKit
import CoreGraphics

/// The brightness keys show a small bar in the notch instead of the macOS
/// pop-up. Nook catches only those two keys, sets the built-in screen's
/// brightness itself, and lets every other key through untouched. Needs the
/// Accessibility access Nook already has for dictation.
final class BrightnessKeys {
    static let shared = BrightnessKeys()
    private var tap: CFMachPort?
    private var source: CFRunLoopSource?

    func start() {
        guard tap == nil, AXIsProcessTrusted(), Screen.builtIn != nil else { return }
        let mask = CGEventMask(1) << 14 // system-defined events: media and brightness keys
        let callback: CGEventTapCallBack = { _, type, event, _ in
            if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
                if let t = BrightnessKeys.shared.tap { CGEvent.tapEnable(tap: t, enable: true) }
                return Unmanaged.passUnretained(event)
            }
            return BrightnessKeys.shared.handle(event) ? nil : Unmanaged.passUnretained(event)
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
    }

    /// True when the event was a brightness key and Nook handled it.
    private func handle(_ event: CGEvent) -> Bool {
        guard let e = NSEvent(cgEvent: event), e.subtype.rawValue == 8 else { return false }
        let key = (e.data1 & 0xFFFF_0000) >> 16
        let down = ((e.data1 & 0xFF00) >> 8) == 0xA
        guard key == 2 || key == 3, let display = Screen.builtIn, let now = Screen.brightness(display) else { return false }
        if down {
            let fine = e.modifierFlags.contains(.option) && e.modifierFlags.contains(.shift)
            let step: Float = fine ? 1 / 64 : 1 / 16
            let next = min(1, max(0, now + (key == 2 ? step : -step)))
            Screen.setBrightness(display, next)
            let level = Double(next)
            DispatchQueue.main.async {
                NotchActions.flash?(.level(icon: level < 0.5 ? "sun.min.fill" : "sun.max.fill", value: level,
                                           text: "\(Int((level * 100).rounded()))%"), 1.5)
            }
        }
        return true
    }
}

/// The built-in screen's brightness, through the system's display service.
enum Screen {
    private typealias GetFn = @convention(c) (UInt32, UnsafeMutablePointer<Float>) -> Int32
    private typealias SetFn = @convention(c) (UInt32, Float) -> Int32
    private static let lib = dlopen("/System/Library/PrivateFrameworks/DisplayServices.framework/DisplayServices", RTLD_LAZY)
    private static let get: GetFn? = lib.flatMap { dlsym($0, "DisplayServicesGetBrightness") }.map { unsafeBitCast($0, to: GetFn.self) }
    private static let set: SetFn? = lib.flatMap { dlsym($0, "DisplayServicesSetBrightness") }.map { unsafeBitCast($0, to: SetFn.self) }

    static var builtIn: CGDirectDisplayID? {
        var ids = [CGDirectDisplayID](repeating: 0, count: 8)
        var count: UInt32 = 0
        guard CGGetOnlineDisplayList(8, &ids, &count) == .success else { return nil }
        return ids.prefix(Int(count)).first { CGDisplayIsBuiltin($0) != 0 }
    }

    static func brightness(_ id: CGDirectDisplayID) -> Float? {
        guard let get = get else { return nil }
        var v: Float = 0
        return get(id, &v) == 0 ? v : nil
    }

    static func setBrightness(_ id: CGDirectDisplayID, _ v: Float) { _ = set?(id, v) }
}
