import AppKit

// `Dictation --check file.wav` transcribes one file and exits. The build uses
// it to prove the engine, the model and the cleanup rules work together.
if let i = CommandLine.arguments.firstIndex(of: "--check"), i + 1 < CommandLine.arguments.count {
    exit(SelfCheck.run(file: CommandLine.arguments[i + 1]))
}

// A menu-bar app: no Dock icon, no main window until it's asked for.
let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
