import AppKit

// `Dictation --dock-watchdog <pid>` waits for that copy of Nook to exit and puts the
// macOS Dock back if Nook's dock left it hidden (see Dock/DockHider.swift).
if let i = CommandLine.arguments.firstIndex(of: "--dock-watchdog"), i + 1 < CommandLine.arguments.count,
   let pid = Int32(CommandLine.arguments[i + 1]) {
    exit(DockHider.runWatchdog(pid: pid))
}

// `Dictation --model-helper` is the model helper: it loads the speech and text
// models for a running Nook and quits once they're let go (see ModelHelper.swift).
if CommandLine.arguments.contains("--model-helper") {
    exit(ModelHelper.serve())
}

// `Dictation --helper-check file.wav` dictates a file twice through the helper and
// measures what Nook keeps afterwards.
if let i = CommandLine.arguments.firstIndex(of: "--helper-check"), i + 1 < CommandLine.arguments.count {
    exit(HelperCheck.run(file: CommandLine.arguments[i + 1]))
}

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

// `Dictation --llm-check` runs the cleanup and rewrite model on a few samples.
if CommandLine.arguments.contains("--llm-check") {
    exit(LLMCheck.run())
}

// `Dictation --update-check <unzipped Nook.app>` asks GitHub for the newest build
// and checks that the given app passes the updater's signature test, so every
// build proves the updater would accept the next one.
if let i = CommandLine.arguments.firstIndex(of: "--update-check"), i + 1 < CommandLine.arguments.count {
    exit(UpdateCheck.run(app: URL(fileURLWithPath: CommandLine.arguments[i + 1])))
}

// `Dictation --screens <dir>` draws the window and the pill to PNGs and exits,
// so every build comes with pictures of how it looks.
if let i = CommandLine.arguments.firstIndex(of: "--screens"), i + 1 < CommandLine.arguments.count {
    exit(Screens.run(dir: CommandLine.arguments[i + 1]))
}

// A menu-bar app: no Dock icon, no main window until it's asked for.
let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
