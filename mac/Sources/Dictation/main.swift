import AppKit

// `Dictation --check file.wav` transcribes one file and exits. The build uses
// it to prove the engine, the model and the cleanup rules work together.
if let i = CommandLine.arguments.firstIndex(of: "--check"), i + 1 < CommandLine.arguments.count {
    exit(SelfCheck.run(file: CommandLine.arguments[i + 1]))
}

// `Dictation --mic-check <mic name> <seconds> [rate]` records from a mic and transcribes it.
if let i = CommandLine.arguments.firstIndex(of: "--mic-check"), i + 2 < CommandLine.arguments.count {
    let a = CommandLine.arguments
    let rate = i + 3 < a.count ? Double(a[i + 3]) : nil
    exit(SelfCheck.runMic(name: a[i + 1], seconds: Double(a[i + 2]) ?? 5, rate: rate))
}

// A menu-bar app: no Dock icon, no main window until it's asked for.
let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
