import AudioToolbox
import AVFoundation
import CoreAudio
import Foundation

/// An input device as Core Audio reports it.
struct Mic: Identifiable, Hashable {
    let id: AudioDeviceID
    let uid: String
    let name: String
}

enum Mics {
    static func all() -> [Mic] {
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDevices,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain)
        var size: UInt32 = 0
        guard AudioObjectGetPropertyDataSize(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size) == noErr else { return [] }
        var ids = [AudioDeviceID](repeating: 0, count: Int(size) / MemoryLayout<AudioDeviceID>.size)
        guard AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size, &ids) == noErr else { return [] }
        return ids.compactMap { id in
            guard inputChannels(id) > 0, let uid = string(id, kAudioDevicePropertyDeviceUID),
                  let name = string(id, kAudioObjectPropertyName) else { return nil }
            return Mic(id: id, uid: uid, name: name)
        }
    }

    static func defaultInput() -> Mic? {
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultInputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain)
        var id: AudioDeviceID = 0
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        guard AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size, &id) == noErr,
              id != 0 else { return nil }
        return all().first { $0.id == id }
    }

    /// The mic to record from: the chosen one if it's plugged in, else the system default.
    static func resolve(uid: String) -> Mic? {
        if !uid.isEmpty, let m = all().first(where: { $0.uid == uid }) { return m }
        return defaultInput()
    }

    private static func inputChannels(_ id: AudioDeviceID) -> Int {
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyStreamConfiguration,
            mScope: kAudioDevicePropertyScopeInput,
            mElement: kAudioObjectPropertyElementMain)
        var size: UInt32 = 0
        guard AudioObjectGetPropertyDataSize(id, &addr, 0, nil, &size) == noErr, size > 0 else { return 0 }
        let raw = UnsafeMutableRawPointer.allocate(byteCount: Int(size), alignment: MemoryLayout<AudioBufferList>.alignment)
        defer { raw.deallocate() }
        guard AudioObjectGetPropertyData(id, &addr, 0, nil, &size, raw) == noErr else { return 0 }
        let list = UnsafeMutableAudioBufferListPointer(raw.assumingMemoryBound(to: AudioBufferList.self))
        return list.reduce(0) { $0 + Int($1.mNumberChannels) }
    }

    private static func string(_ id: AudioDeviceID, _ selector: AudioObjectPropertySelector) -> String? {
        var addr = AudioObjectPropertyAddress(
            mSelector: selector,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain)
        var value: Unmanaged<CFString>?
        var size = UInt32(MemoryLayout<Unmanaged<CFString>?>.size)
        guard AudioObjectGetPropertyData(id, &addr, 0, nil, &size, &value) == noErr,
              let v = value?.takeRetainedValue() else { return nil }
        return v as String
    }
}

/// Records the mic as 16 kHz mono float samples, which is what the model takes.
///
/// Uses an Audio Queue rather than AVAudioEngine. The queue converts whatever the
/// mic delivers (48 kHz built-in mic, 16 or 24 kHz Bluetooth headset in call mode)
/// to 16 kHz itself, and it is opened on the exact device we pick. AVAudioEngine
/// failed, and could hang the app, when a Bluetooth headset changed the audio
/// devices under it.
///
/// Every Core Audio call that can block runs on a background queue, never the
/// main thread, so a stuck mic or headset can't freeze the menu or stop Quit.
/// A fresh queue per recording, so the mic is only open while dictating.
final class Recorder {
    enum RecorderError: LocalizedError {
        case noMic, startFailed(String), timedOut(String)
        var errorDescription: String? {
            switch self {
            case .noMic: return "No microphone found."
            case .startFailed(let why): return "The mic couldn't start (\(why))."
            case .timedOut(let mic): return "\(mic) isn't responding. Pick another mic, or reconnect it."
            }
        }
    }

    /// Level from 0 to 1, on the main thread, about 20 times a second.
    var onLevel: ((Float) -> Void)?
    /// The mic stopped by itself mid-recording (unplugged, headset turned off). Main thread.
    var onLost: (() -> Void)?

    /// What the Audio Queue's callbacks hold. Retained by the queue until it is
    /// disposed, and only weakly pointing back, so a late callback is always safe.
    private final class Link {
        weak var recorder: Recorder?
        init(_ r: Recorder) { recorder = r }
    }

    private static let audio = DispatchQueue(label: "dictation.audio", qos: .userInitiated)
    private static let startTimeout: TimeInterval = 3

    private let lock = NSLock()
    /// The running queue. Callbacks from any other queue (an earlier recording) are ignored.
    private var queue: AudioQueueRef?
    private var samples: [Float] = []
    private var peak: Float = 0
    private(set) var micName = ""
    private var lastLevelAt = Date.distantPast
    /// Bumped by every start and stop; a start that finishes late sees it changed and backs out.
    private var generation = 0

    private static let rate: Double = 16_000
    private static let framesPerBuffer: UInt32 = 1_600   // 0.1 s

    var isRecording: Bool { lock.lock(); defer { lock.unlock() }; return queue != nil }

    deinit {
        if let q = queue { Self.dispose(q) }
    }

    func start(micUID: String) throws {
        stopQueue()
        guard let mic = Mics.resolve(uid: micUID) else { throw RecorderError.noMic }
        micName = mic.name

        lock.lock()
        generation += 1
        let gen = generation
        samples = []; samples.reserveCapacity(Int(Self.rate) * 60); peak = 0
        lock.unlock()

        // Open the mic off the main thread and wait a little while for it. If the
        // audio system is stuck, give up waiting; the late start cleans itself up.
        let done = DispatchSemaphore(value: 0)
        var outcome: Result<AudioQueueRef, RecorderError> = .failure(.timedOut(mic.name))
        let link = Unmanaged.passRetained(Link(self))
        Self.audio.async { [weak self] in
            let r = Self.open(mic, link)
            var keep = false
            if case .success(let q) = r, let self {
                self.lock.lock()
                if self.generation == gen {
                    self.queue = q
                    keep = true
                }
                self.lock.unlock()
            }
            if !keep, case .success(let q) = r { Self.disposeNow(q) }
            if case .failure = r { link.release() }
            outcome = r
            done.signal()
        }
        if done.wait(timeout: .now() + Self.startTimeout) == .timedOut {
            // The mic may have opened just as the wait ran out; close it so it can't
            // keep recording with nothing on screen. A later open still backs out.
            stopQueue()
            throw RecorderError.timedOut(mic.name)
        }
        if case .failure(let e) = outcome { throw e }
    }

    /// Stops and returns everything recorded. Never waits on the audio system.
    /// A copy of the last `seconds` of audio so far, for live text while recording.
    func snapshot(lastSeconds seconds: Double) -> [Float] {
        lock.lock(); defer { lock.unlock() }
        let n = Int(seconds * Self.rate)
        return samples.count > n ? Array(samples.suffix(n)) : samples
    }

    func stop() -> [Float] {
        stopQueue()
        lock.lock(); defer { lock.unlock() }
        let out = samples
        samples = []
        return out
    }

    /// Loudest sample seen, 0 to 1. Near 0 means the mic heard nothing.
    var peakLevel: Float { lock.lock(); defer { lock.unlock() }; return peak }

    private func stopQueue() {
        lock.lock()
        let q = queue
        queue = nil
        generation += 1
        lock.unlock()
        if let q { Self.dispose(q) }
    }

    // MARK: Audio Queue plumbing (runs on the background queue)

    private static func open(_ mic: Mic, _ link: Unmanaged<Link>) -> Result<AudioQueueRef, RecorderError> {
        var format = AudioStreamBasicDescription(
            mSampleRate: rate,
            mFormatID: kAudioFormatLinearPCM,
            mFormatFlags: kLinearPCMFormatFlagIsFloat | kLinearPCMFormatFlagIsPacked,
            mBytesPerPacket: 4, mFramesPerPacket: 1, mBytesPerFrame: 4,
            mChannelsPerFrame: 1, mBitsPerChannel: 32, mReserved: 0)
        let ctx = link.toOpaque()
        var newQueue: AudioQueueRef?
        var status = AudioQueueNewInput(&format, inputCallback, ctx, nil, nil, 0, &newQueue)
        guard status == noErr, let q = newQueue else {
            return .failure(.startFailed(describe(status)))
        }
        var uid: Unmanaged<CFString> = Unmanaged.passRetained(mic.uid as CFString)
        status = withUnsafePointer(to: &uid) {
            AudioQueueSetProperty(q, kAudioQueueProperty_CurrentDevice, $0, UInt32(MemoryLayout<CFString>.size))
        }
        uid.release()
        if status != noErr {
            AudioQueueDispose(q, true)
            return .failure(.startFailed("couldn't open \(mic.name): \(describe(status))"))
        }
        AudioQueueAddPropertyListener(q, kAudioQueueProperty_IsRunning, runningListener, ctx)
        for _ in 0..<4 {
            var buf: AudioQueueBufferRef?
            if AudioQueueAllocateBuffer(q, framesPerBuffer * 4, &buf) == noErr, let b = buf {
                AudioQueueEnqueueBuffer(q, b, 0, nil)
            }
        }
        status = AudioQueueStart(q, nil)
        if status != noErr {
            AudioQueueDispose(q, true)
            return .failure(.startFailed("\(mic.name): \(describe(status))"))
        }
        linkFor[q] = ctx
        return .success(q)
    }

    /// Stops and frees a queue in the background, then lets go of its link.
    private static func dispose(_ q: AudioQueueRef) {
        audio.async { disposeNow(q) }
    }

    private static func disposeNow(_ q: AudioQueueRef) {
        // Synchronous: once these return, no more callbacks for this queue.
        AudioQueueStop(q, true)
        AudioQueueDispose(q, true)
        if let ctx = linkFor.removeValue(forKey: q) { Unmanaged<Link>.fromOpaque(ctx).release() }
    }

    /// Which link each live queue was given. Only touched on the audio queue.
    private static var linkFor: [AudioQueueRef: UnsafeMutableRawPointer] = [:]

    private static let inputCallback: AudioQueueInputCallback = { ctx, q, buffer, _, _, _ in
        guard let ctx else { return }
        let link = Unmanaged<Link>.fromOpaque(ctx).takeUnretainedValue()
        guard let me = link.recorder else { return }
        me.handle(q, buffer)
    }

    private static let runningListener: AudioQueuePropertyListenerProc = { ctx, q, _ in
        guard let ctx else { return }
        let link = Unmanaged<Link>.fromOpaque(ctx).takeUnretainedValue()
        guard let me = link.recorder else { return }
        var running: UInt32 = 0
        var size = UInt32(MemoryLayout<UInt32>.size)
        guard AudioQueueGetProperty(q, kAudioQueueProperty_IsRunning, &running, &size) == noErr, running == 0 else { return }
        me.lock.lock()
        let unexpected = me.queue == q
        me.lock.unlock()
        if unexpected {
            DispatchQueue.main.async { [weak me] in me?.onLost?() }
        }
    }

    private func handle(_ q: AudioQueueRef, _ buffer: AudioQueueBufferRef) {
        let n = Int(buffer.pointee.mAudioDataByteSize) / 4
        var sum: Float = 0
        var localPeak: Float = 0
        var chunk: [Float] = []
        if n > 0 {
            let p = buffer.pointee.mAudioData.assumingMemoryBound(to: Float.self)
            chunk = Array(UnsafeBufferPointer(start: p, count: n))
            for v in chunk {
                sum += v * v
                localPeak = max(localPeak, abs(v))
            }
        }

        lock.lock()
        let current = queue == q
        if current && n > 0 {
            samples.append(contentsOf: chunk)
            peak = max(peak, localPeak)
        }
        lock.unlock()
        guard current else { return }
        AudioQueueEnqueueBuffer(q, buffer, 0, nil)

        let now = Date()
        if n > 0, now.timeIntervalSince(lastLevelAt) > 0.05 {
            lastLevelAt = now
            let rms = sqrt(sum / Float(n))
            // Map -55 dB..-10 dB onto 0..1.
            let db = 20 * log10(max(rms, 1e-6))
            let level = min(1, max(0, (db + 55) / 45))
            DispatchQueue.main.async { [weak self] in self?.onLevel?(level) }
        }
    }

    /// Core Audio errors are four-letter codes; show them readably.
    private static func describe(_ status: OSStatus) -> String {
        let n = UInt32(bitPattern: status)
        let chars = [24, 16, 8, 0].map { UInt8((n >> $0) & 0xFF) }
        if chars.allSatisfy({ $0 >= 32 && $0 < 127 }) {
            return "error '\(String(bytes: chars, encoding: .ascii) ?? "")'"
        }
        return "error \(status)"
    }
}

/// Tells the app when mics are plugged in, unplugged, or the system default changes.
enum MicWatcher {
    static let changed = Notification.Name("DictationMicsChanged")
    private static var started = false

    static func start() {
        guard !started else { return }
        started = true
        for selector in [kAudioHardwarePropertyDevices, kAudioHardwarePropertyDefaultInputDevice] {
            var addr = AudioObjectPropertyAddress(
                mSelector: selector,
                mScope: kAudioObjectPropertyScopeGlobal,
                mElement: kAudioObjectPropertyElementMain)
            AudioObjectAddPropertyListenerBlock(AudioObjectID(kAudioObjectSystemObject), &addr, DispatchQueue.main) { _, _ in
                NotificationCenter.default.post(name: changed, object: nil)
            }
        }
    }
}

/// Writes 16 kHz mono samples as a 16-bit WAV, so the last recording can be played back.
enum Wav {
    static func write(_ samples: [Float], to url: URL) throws {
        var data = Data()
        let rate: UInt32 = 16_000
        let bytes = UInt32(samples.count * 2)
        func u32(_ v: UInt32) { var x = v.littleEndian; data.append(Data(bytes: &x, count: 4)) }
        func u16(_ v: UInt16) { var x = v.littleEndian; data.append(Data(bytes: &x, count: 2)) }
        data.append("RIFF".data(using: .ascii)!); u32(36 + bytes)
        data.append("WAVE".data(using: .ascii)!)
        data.append("fmt ".data(using: .ascii)!); u32(16); u16(1); u16(1); u32(rate); u32(rate * 2); u16(2); u16(16)
        data.append("data".data(using: .ascii)!); u32(bytes)
        var pcm = [Int16](repeating: 0, count: samples.count)
        for (i, v) in samples.enumerated() { pcm[i] = Int16(max(-1, min(1, v)) * 32767) }
        pcm.withUnsafeBytes { data.append(contentsOf: $0) }
        try data.write(to: url, options: .atomic)
    }
}
