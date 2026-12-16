import DictationText
import Foundation

/// `Dictation --helper-check file.wav` dictates the file twice the way the app
/// does, through the model helper, and shows what Nook keeps afterwards.
/// After each dictation it waits for the helper to let go of both models and quit
/// (the idle wait is cut to 3 seconds here), then measures Nook's own memory.
enum HelperCheck {
    static func run(file: String) -> Int32 {
        setlinebuf(stdout)
        setenv("DICTATION_IDLE_SECONDS", "3", 1)
        ModelHost.shared.oneAtATime = ProcessInfo.processInfo.environment["DICTATION_ONE_MODEL"] == "1"
        let pcm: [Float]
        do {
            pcm = try SelfCheck.readMono16k(URL(fileURLWithPath: file))
        } catch {
            print("helper check: couldn't read \(file): \(error.localizedDescription)")
            return 2
        }
        let base = SelfCheck.footprintMB()
        var after: [Int] = []
        var helperPeak = 0
        var quit = true
        var heard = ""
        for round in 1...2 {
            let speech = SpeechClient.shared
            speech.preload(hold: true)
            do {
                let r = try speech.queue.sync { try speech.transcribe(pcm, clean: true, hotwords: []) }
                heard = DictationFormatter().format(r.text)
                print("round \(round) text: \(heard)")
            } catch {
                print("helper check: round \(round) failed: \(error.localizedDescription)")
                return 3
            }
            if TextClient.shared.hasModel {
                let c = TextClient.shared.cleanup(heard)
                print("round \(round) smart: \(c.text) (\(c.note))")
            }
            if let stats = try? ModelClient.shared.call("stats") {
                helperPeak = max(helperPeak, stats["peakMB"] as? Int ?? 0)
            }
            print("round \(round): Nook \(SelfCheck.footprintMB()) MB while the helper holds the models")
            speech.releaseSoon()
            TextClient.shared.releaseSoon()
            let stopped = ModelClient.shared.waitUntilStopped(timeout: 30)
            quit = quit && stopped
            after.append(SelfCheck.footprintMB())
            print("round \(round): helper quit: \(stopped ? "yes" : "no"), Nook \(after.last ?? -1) MB")
        }
        print("helper residue: \(base) MB before, \(after[0]) MB after one whole dictation, "
            + "\(after[1]) MB after two (helper quit after each: \(quit ? "yes" : "no"))")
        print("helper peak memory: \(helperPeak) MB, in the helper only")
        return quit && !heard.isEmpty ? 0 : 1
    }
}
