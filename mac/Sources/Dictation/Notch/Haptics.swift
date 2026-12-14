import AppKit

/// A tap on the trackpad. macOS only plays `NSHapticFeedbackManager` taps for the app
/// in front, and Nook never is, so this talks to the trackpad's actuator directly
/// (the same private MultitouchSupport calls other menu bar apps use). If that isn't
/// there, it falls back to the public call.
enum Haptics {
    private typealias CreateList = @convention(c) () -> Unmanaged<CFArray>?
    private typealias GetID = @convention(c) (UnsafeMutableRawPointer, UnsafeMutablePointer<UInt64>) -> Int32
    private typealias CreateActuator = @convention(c) (UInt64) -> UnsafeMutableRawPointer?
    private typealias OpenActuator = @convention(c) (UnsafeMutableRawPointer) -> Int32
    private typealias Actuate = @convention(c) (UnsafeMutableRawPointer, Int32, UInt32, Float, Float) -> Int32

    private struct Actuator {
        let ref: UnsafeMutableRawPointer
        let actuate: Actuate
    }

    /// Looked up once, the first time a tap plays.
    private static let actuator: Actuator? = {
        guard let lib = dlopen("/System/Library/PrivateFrameworks/MultitouchSupport.framework/MultitouchSupport", RTLD_LAZY),
              let a = dlsym(lib, "MTDeviceCreateList"), let b = dlsym(lib, "MTDeviceGetDeviceID"),
              let c = dlsym(lib, "MTActuatorCreateFromDeviceID"), let d = dlsym(lib, "MTActuatorOpen"),
              let e = dlsym(lib, "MTActuatorActuate") else { return nil }
        let list = unsafeBitCast(a, to: CreateList.self)
        let getID = unsafeBitCast(b, to: GetID.self)
        let create = unsafeBitCast(c, to: CreateActuator.self)
        let open = unsafeBitCast(d, to: OpenActuator.self)
        guard let devices = list()?.takeRetainedValue() as? [AnyObject] else { return nil }
        for dev in devices {
            var id: UInt64 = 0
            let ptr = Unmanaged.passUnretained(dev).toOpaque()
            guard getID(ptr, &id) == 0, id != 0, let act = create(id), open(act) == 0 else { continue }
            return Actuator(ref: act, actuate: unsafeBitCast(e, to: Actuate.self))
        }
        return nil
    }()

    static func tap(_ strength: NotchSettings.HapticStrength) {
        if let a = actuator {
            let id: Int32
            switch strength {
            case .light: id = 3
            case .medium: id = 4
            case .strong: id = 6
            }
            if a.actuate(a.ref, id, 0, 0, 0) == 0 { return }
        }
        NSHapticFeedbackManager.defaultPerformer.perform(.levelChange, performanceTime: .now)
    }
}
