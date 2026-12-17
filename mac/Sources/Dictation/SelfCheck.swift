import AVFoundation
import CoreAudio
import DictationText
import Foundation

enum SelfCheck {
    static func run(file: String) -> Int32 {
        do {
            return try report(readMono16k(URL(fileURLWithPath: file)))
        } catch {
            printError("check failed: \(error.localizedDescription)")
            return 2
        }
    }

    /// `--mic-check <mic name> <seconds> [sample rate]` records from a real input
    /// device through the app's own recorder, then transcribes it. The build points
    /// it at a virtual mic set to a Bluetooth headset's call-mode rate.
    static func runMic(name: String, seconds: Double, rate: Double?) -> Int32 {
        guard let mic = Mics.all().first(where: { $0.name.localizedCaseInsensitiveContains(name) }) else {
            print("mics: \(Mics.all().map(\.name))")
            printError("no mic named \(name)")
            return 3
        }
        if let rate { setRate(mic.id, rate) }
        print("mic: \(mic.name) at \(Int(nominalRate(mic.id))) Hz")
        let rec = Recorder()
        // Quick start/stop cycles first, like tapping the key, to shake out
        // teardown races. None of them may crash or hang.
        let t0 = Date()
        for _ in 0..<15 {
            try? rec.start(micUID: mic.uid)
            Thread.sleep(forTimeInterval: 0.05)
            _ = rec.stop()
        }
        print(String(format: "15 quick start/stop cycles: %.2f s", Date().timeIntervalSince(t0)))
        do {
            try rec.start(micUID: mic.uid)
        } catch {
            printError("recorder failed: \(error.localizedDescription)")
            return 4
        }
        Thread.sleep(forTimeInterval: seconds)
        let pcm = rec.stop()
        print(String(format: "recorded: %.2f s, peak %.3f", Double(pcm.count) / 16_000, rec.peakLevel))
        try? Wav.write(pcm, to: URL(fileURLWithPath: "mic-check.wav"))
        guard rec.peakLevel > 0.003 else {
            printError("the mic heard nothing")
            return 5
        }
        do { return try report(pcm) } catch {
            printError("check failed: \(error.localizedDescription)")
            return 2
        }
    }

    /// `--memory-check file.wav [rounds]` dictates the file several times the way the
    /// app does (load, transcribe, let the model go) and prints what stays behind
    /// after each round and 10 seconds later. With DICTATION_CHECK_SMART set, each
    /// round also runs the text model's cleanup, like a whole dictation.
    static func runMemory(file: String, rounds: Int) -> Int32 {
        do {
            let pcm = try readMono16k(URL(fileURLWithPath: file))
            let engine = Engine.shared
            let smart = ProcessInfo.processInfo.environment["DICTATION_CHECK_SMART"] != nil
            let base = footprintMB()
            var after: [Int] = []
            var times: [Int] = []
            for _ in 0..<max(rounds, 1) {
                let r = try engine.queue.sync { try engine.transcribe(pcm, clean: true, hotwords: []) }
                times.append(r.elapsedMs)
                if smart { _ = LLM.shared.cleanup(DictationFormatter().format(r.text)) }
                after.append(unloadBoth())
                Thread.sleep(forTimeInterval: 1)
            }
            let oneSecond = footprintMB()
            Thread.sleep(forTimeInterval: 10)
            let settled = footprintMB()
            let cache = getenv("MallocLargeCache").map { String(cString: $0) } == "0" ? "off" : "on"
            let graphics = Bundle.main.path(forResource: "default", ofType: "metallib") != nil
                ? "precompiled" : "compiled while running"
            print("memory check: large-block cache \(cache), graphics code \(graphics)\(smart ? ", with text cleanup" : "")")
            print("memory check: \(base) MB before; after each dictation with the models let go: "
                + after.map { "\($0)" }.joined(separator: ", ") + " MB; 1 s later \(oneSecond) MB; 10 s later \(settled) MB; "
                + "peak \(peakFootprintMB()) MB")
            print(String(format: "memory check: transcribing %.1f s of audio took ", Double(pcm.count) / 16_000)
                + times.map { "\($0)" }.joined(separator: ", ") + " ms (the first includes loading the graphics code)")
            return 0
        } catch {
            printError("memory check failed: \(error.localizedDescription)")
            return 2
        }
    }

    /// Writes one line to standard error.
    private static func printError(_ line: String) {
        FileHandle.standardError.write("\(line)\n".data(using: .utf8)!)
    }

    private static func report(_ pcm: [Float]) throws -> Int32 {
        let engine = Engine.shared
        let base = footprintMB()
        let r = try engine.queue.sync { () throws -> Engine.Result in
            let first = try engine.transcribe(pcm, clean: true, hotwords: [])
            // A second run shows the warm speed, which is what each dictation gets.
            var warm = try engine.transcribe(pcm, clean: true, hotwords: [])
            warm.loadMs = first.loadMs
            print(String(format: "cold: %d ms (model load %d ms)", first.elapsedMs, first.loadMs))
            // What idle costs: memory with the model held, after it's let go, and
            // how long loading it again takes (the app does that while you talk).
            let held = footprintMB()
            engine.unloadNow()
            let idle = footprintMB()
            let reload = try engine.loadIfNeeded()
            print(String(format: "memory: %d MB with the speech model loaded, %d MB after unloading it; "
                + "loading it again: %d ms", held, idle, reload))
            return warm
        }
        let text = DictationFormatter().format(r.text)
        print(String(format: "audio: %.2f s, warm: %d ms, %.1fx real time", r.audioSeconds, r.elapsedMs,
                     r.audioSeconds * 1000 / Double(max(r.elapsedMs, 1))))
        print("raw: \(r.text)")
        print("text: \(text)")
        // With DICTATION_CHECK_SMART set, also run the text model's cleanup,
        // with the same guard the app uses, so the build can show the full result.
        // DICTATION_ONE_MODEL=1 runs it the "Lighter on memory" way.
        if ProcessInfo.processInfo.environment["DICTATION_CHECK_SMART"] != nil {
            ModelHost.shared.oneAtATime = ProcessInfo.processInfo.environment["DICTATION_ONE_MODEL"] == "1"
            let started = Date()
            let smart = LLM.shared.cleanup(text)
            print("smart: \(smart.text)")
            print("smart note: \(smart.note)")
            print(String(format: "smart cleanup %.0f ms including any load", Date().timeIntervalSince(started) * 1000))
            print("peak memory: \(peakFootprintMB()) MB (one model at a time: \(ModelHost.shared.oneAtATime ? "yes" : "no"))")
            // What a dictation leaves behind once both models are let go, and whether it grows.
            let once = unloadBoth()
            _ = try? engine.queue.sync { try engine.transcribe(pcm, clean: true, hotwords: []) }
            _ = LLM.shared.cleanup(text)
            let twice = unloadBoth()
            print("residue: \(base) MB before, \(once) MB after one whole dictation, \(twice) MB after two (both models unloaded)")
        }
        return text.isEmpty ? 1 : 0
    }

    /// Lets go of both models, the way the app does after 30 idle seconds, and returns memory in MB.
    private static func unloadBoth() -> Int {
        LLM.shared.queue.sync { LLM.shared.unload() }
        Engine.shared.queue.sync { Engine.shared.unloadNow() }
        return footprintMB()
    }

    /// The most this process's memory has been, as Activity Monitor counts it, in MB.
    static func peakFootprintMB() -> Int {
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<natural_t>.size)
        let kr = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count)
            }
        }
        return kr == KERN_SUCCESS ? Int(info.ledger_phys_footprint_peak / 1_048_576) : -1
    }

    /// This process's memory as Activity Monitor counts it, in MB.
    static func footprintMB() -> Int {
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<natural_t>.size)
        let kr = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count)
            }
        }
        return kr == KERN_SUCCESS ? Int(info.phys_footprint / 1_048_576) : -1
    }

    private static func rateAddress() -> AudioObjectPropertyAddress {
        AudioObjectPropertyAddress(mSelector: kAudioDevicePropertyNominalSampleRate,
                                   mScope: kAudioObjectPropertyScopeGlobal,
                                   mElement: kAudioObjectPropertyElementMain)
    }

    private static func setRate(_ id: AudioDeviceID, _ rate: Double) {
        var addr = rateAddress()
        var value = rate
        AudioObjectSetPropertyData(id, &addr, 0, nil, UInt32(MemoryLayout<Double>.size), &value)
        Thread.sleep(forTimeInterval: 0.5)
    }

    private static func nominalRate(_ id: AudioDeviceID) -> Double {
        var addr = rateAddress()
        var value: Double = 0
        var size = UInt32(MemoryLayout<Double>.size)
        AudioObjectGetPropertyData(id, &addr, 0, nil, &size, &value)
        return value
    }

    static func readMono16k(_ url: URL) throws -> [Float] {
        let file = try AVAudioFile(forReading: url)
        let inFormat = file.processingFormat
        guard let inBuf = AVAudioPCMBuffer(pcmFormat: inFormat, frameCapacity: AVAudioFrameCount(file.length)) else {
            throw NSError(domain: "check", code: 1)
        }
        try file.read(into: inBuf)
        let target = AVAudioFormat(commonFormat: .pcmFormatFloat32, sampleRate: 16_000, channels: 1, interleaved: false)!
        guard let conv = AVAudioConverter(from: inFormat, to: target) else { throw NSError(domain: "check", code: 2) }
        let cap = AVAudioFrameCount(Double(inBuf.frameLength) * 16_000 / inFormat.sampleRate) + 1024
        guard let out = AVAudioPCMBuffer(pcmFormat: target, frameCapacity: cap) else { throw NSError(domain: "check", code: 3) }
        var fed = false
        var err: NSError?
        conv.convert(to: out, error: &err) { _, status in
            if fed { status.pointee = .endOfStream; return nil }
            fed = true
            status.pointee = .haveData
            return inBuf
        }
        if let e = err { throw e }
        return Array(UnsafeBufferPointer(start: out.floatChannelData![0], count: Int(out.frameLength)))
    }
}
