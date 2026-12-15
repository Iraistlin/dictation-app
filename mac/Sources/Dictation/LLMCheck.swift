import DictationText
import Foundation

/// `Dictation --llm-check` loads the text model, cleans up a few dictations
/// and writes one rewrite, then unloads it and loads it again. The build runs
/// it to prove llama.cpp, the model file and the safety check work together.
/// Set DICTATION_LLM_PATH to the model and DICTATION_LLM_DIR to the dylibs
/// when running outside the app bundle.
enum LLMCheck {
    static let samples = [
        "so um I think we should uh meet on Tuesday at like three thirty",
        "send the report to Priya by Friday no wait Thursday",
        "Can you pick up milk on the way home?",
    ]

    static func run() -> Int32 {
        setlinebuf(stdout)
        let llm = LLM.shared
        print("model: \(llm.modelURL.path)")
        guard llm.hasModel else {
            FileHandle.standardError.write("llm-check: no model file\n".data(using: .utf8)!)
            return 2
        }
        var failed = false
        for round in 1...2 {
            let t0 = Date()
            do {
                for s in samples {
                    print("cleaning up: \(s)")
                    let started = Date()
                    let reply = try llm.queue.sync { try llm.run(.cleanup, text: s, maxTokens: 96) }
                    let chosen = CleanupGuard.choose(source: s, reply: reply)
                    print(String(format: "cleanup %.0f ms", Date().timeIntervalSince(started) * 1000))
                    print("  in:    \(s)")
                    print("  model: \(reply)")
                    print("  kept:  \(chosen.text)\(chosen.rejection.map { " (model's text not used: \($0.rawValue))" } ?? "")")
                    if reply.isEmpty { failed = true }
                }
                let summary = try llm.queue.sync {
                    try llm.run(.summary, text: samples.joined(separator: " "), maxTokens: 80)
                }
                print("summary: \(summary)")
                if summary.isEmpty { failed = true }
            } catch {
                FileHandle.standardError.write("llm-check failed: \(error.localizedDescription)\n".data(using: .utf8)!)
                return 3
            }
            print(String(format: "round %d: %.2f s including load", round, Date().timeIntervalSince(t0)))
            llm.queue.sync { llm.unload() }
            print("unloaded: \(!llm.isLoaded)")
            print("memory after unloading the text model: \(SelfCheck.footprintMB()) MB")
        }
        return failed ? 4 : 0
    }
}
