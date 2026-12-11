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
/// A fresh audio engine per recording, so the mic is only open while dictating.
final class Recorder {
    enum RecorderError: LocalizedError {
        case noMic, startFailed(String)
        var errorDescription: String? {
            switch self {
            case .noMic: return "No microphone found."
            case .startFailed(let why): return "The mic couldn't start (\(why))."
            }
        }
    }

    /// Level from 0 to 1, on the main thread, about 20 times a second.
    var onLevel: ((Float) -> Void)?

    private var engine: AVAudioEngine?
    private let lock = NSLock()
    /// Bumped on every start and stop, so a tap callback still running from an
    /// earlier recording can't add its audio to the next one.
    private var session = 0
    private var samples: [Float] = []
    private var peak: Float = 0
    private(set) var micName = ""
    private var lastLevelAt = Date.distantPast

    private let target = AVAudioFormat(commonFormat: .pcmFormatFloat32, sampleRate: 16_000, channels: 1, interleaved: false)!

    var isRecording: Bool { engine != nil }

    func start(micUID: String) throws {
        stopEngine()
        guard let mic = Mics.resolve(uid: micUID) else { throw RecorderError.noMic }
        micName = mic.name
        lock.lock()
        session += 1
        let id = session
        samples = []; samples.reserveCapacity(16_000 * 60); peak = 0
        lock.unlock()

        let e = AVAudioEngine()
        let input = e.inputNode
        var switched = false
        if let unit = input.audioUnit {
            var dev = mic.id
            switched = AudioUnitSetProperty(unit, kAudioOutputUnitProperty_CurrentDevice, kAudioUnitScope_Global, 0,
                                            &dev, UInt32(MemoryLayout<AudioDeviceID>.size)) == noErr
        }
        if !switched {
            // The engine stays on the system default mic; say so rather than show the wrong name.
            micName = Mics.defaultInput()?.name ?? "default mic"
        }
        let format = input.outputFormat(forBus: 0)
        guard format.sampleRate > 0, format.channelCount > 0 else {
            throw RecorderError.startFailed("the mic reports no audio format")
        }
        guard let conv = AVAudioConverter(from: format, to: target) else {
            throw RecorderError.startFailed("can't convert \(Int(format.sampleRate)) Hz audio")
        }
        input.installTap(onBus: 0, bufferSize: 2048, format: format) { [weak self] buffer, _ in
            self?.handle(buffer, conv, id)
        }
        e.prepare()
        do {
            try e.start()
        } catch {
            input.removeTap(onBus: 0)
            throw RecorderError.startFailed(error.localizedDescription)
        }
        engine = e
    }

    /// Stops and returns everything recorded.
    func stop() -> [Float] {
        stopEngine()
        lock.lock(); defer { lock.unlock() }
        let out = samples
        samples = []
        return out
    }

    /// Loudest sample seen, 0 to 1. Near 0 means the mic heard nothing.
    var peakLevel: Float { lock.lock(); defer { lock.unlock() }; return peak }

    private func stopEngine() {
        if let e = engine {
            e.inputNode.removeTap(onBus: 0)
            e.stop()
            engine = nil
        }
        // After the engine stops, so audio already in flight still counts.
        lock.lock(); session += 1; lock.unlock()
    }

    /// Runs on the audio thread. Each recording has its own converter, captured by its tap.
    private func handle(_ buffer: AVAudioPCMBuffer, _ conv: AVAudioConverter, _ id: Int) {
        let ratio = target.sampleRate / buffer.format.sampleRate
        let capacity = AVAudioFrameCount(Double(buffer.frameLength) * ratio) + 64
        guard let out = AVAudioPCMBuffer(pcmFormat: target, frameCapacity: capacity) else { return }
        var fed = false
        var err: NSError?
        conv.convert(to: out, error: &err) { _, status in
            if fed {
                status.pointee = .noDataNow
                return nil
            }
            fed = true
            status.pointee = .haveData
            return buffer
        }
        guard err == nil, let ch = out.floatChannelData?[0] else { return }
        let n = Int(out.frameLength)
        if n == 0 { return }
        let chunk = Array(UnsafeBufferPointer(start: ch, count: n))
        var sum: Float = 0
        var localPeak: Float = 0
        for v in chunk {
            sum += v * v
            localPeak = max(localPeak, abs(v))
        }
        lock.lock()
        guard id == session else { lock.unlock(); return }
        samples.append(contentsOf: chunk)
        peak = max(peak, localPeak)
        lock.unlock()

        let now = Date()
        if now.timeIntervalSince(lastLevelAt) > 0.05 {
            lastLevelAt = now
            let rms = sqrt(sum / Float(n))
            // Map -55 dB..-10 dB onto 0..1.
            let db = 20 * log10(max(rms, 1e-6))
            let level = min(1, max(0, (db + 55) / 45))
            DispatchQueue.main.async { [weak self] in self?.onLevel?(level) }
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
