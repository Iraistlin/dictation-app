import AVFoundation
import DictationText
import Foundation

enum SelfCheck {
    static func run(file: String) -> Int32 {
        do {
            let pcm = try readMono16k(URL(fileURLWithPath: file))
            let engine = Engine.shared
            let r = try engine.queue.sync { () throws -> Engine.Result in
                let first = try engine.transcribe(pcm, clean: true, hotwords: [])
                // A second run shows the warm speed, which is what each dictation gets.
                var warm = try engine.transcribe(pcm, clean: true, hotwords: [])
                warm.loadMs = first.loadMs
                print(String(format: "cold: %d ms (model load %d ms)", first.elapsedMs, first.loadMs))
                return warm
            }
            let text = DictationFormatter().format(r.text)
            print(String(format: "audio: %.2f s, warm: %d ms, %.1fx real time", r.audioSeconds, r.elapsedMs,
                         r.audioSeconds * 1000 / Double(max(r.elapsedMs, 1))))
            print("raw: \(r.text)")
            print("text: \(text)")
            return text.isEmpty ? 1 : 0
        } catch {
            FileHandle.standardError.write("check failed: \(error.localizedDescription)\n".data(using: .utf8)!)
            return 2
        }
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
