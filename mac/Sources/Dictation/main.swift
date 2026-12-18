import AppKit

// Large freed memory goes straight back to macOS. With macOS's cache for large
// freed blocks on (its default), up to about 200 MB from a dictation could stay
// counted as Nook's for minutes. Off, Nook settled at 57 MB after dictating, for
// a few hundredths of a second more per dictation. The setting is read only when
// a process starts, so Info.plist sets it (LSEnvironment) for every launch from
// Finder, the Dock, login and updates; anything else (Terminal, or macOS still
// remembering the old Info.plist after an update) starts Nook once more with it set.
// MallocLargeCache=1 keeps the cache, which the build uses to measure the difference.
if getenv("MallocLargeCache") == nil {
    setenv("MallocLargeCache", "0", 1)
    if let exe = Bundle.main.executablePath {
        execv(exe, CommandLine.unsafeArgv)
    }
    // Only reached if that failed: carry on with the cache as it is.
}

// `Dictation --dock-watchdog <pid>` waits for that copy of Nook to exit and puts the
// macOS Dock back if Nook's dock left it hidden (see Dock/DockHider.swift).
if let i = CommandLine.arguments.firstIndex(of: "--dock-watchdog"), i + 1 < CommandLine.arguments.count,
   let pid = Int32(CommandLine.arguments[i + 1]) {
    exit(DockHider.runWatchdog(pid: pid))
}

// `Dictation --check file.wav` transcribes one file and exits. The build uses
// it to prove the engine, the model and the cleanup rules work together.
if let i = CommandLine.arguments.firstIndex(of: "--check"), i + 1 < CommandLine.arguments.count {
    exit(SelfCheck.run(file: CommandLine.arguments[i + 1]))
}

// `Dictation --memory-check file.wav [rounds]` dictates a file a few times and
// prints the memory left behind after each, for the build's memory measurements.
if let i = CommandLine.arguments.firstIndex(of: "--memory-check"), i + 1 < CommandLine.arguments.count {
    let rounds = i + 2 < CommandLine.arguments.count ? Int(CommandLine.arguments[i + 2]) ?? 4 : 4
    exit(SelfCheck.runMemory(file: CommandLine.arguments[i + 1], rounds: rounds))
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

// `Dictation --theme-shots <dir>` draws each theme on a whole desktop and exits.
if let i = CommandLine.arguments.firstIndex(of: "--theme-shots"), i + 1 < CommandLine.arguments.count {
    exit(ThemeShots.run(dir: CommandLine.arguments[i + 1]))
}

// `Dictation --motion-demo <theme> <seconds>` shows a theme alive (or not, with NOOK_ALIVE=0) and quits.
if let i = CommandLine.arguments.firstIndex(of: "--motion-demo"), i + 2 < CommandLine.arguments.count,
   let theme = NookTheme(rawValue: CommandLine.arguments[i + 1]), let seconds = Double(CommandLine.arguments[i + 2]) {
    exit(ThemeShots.demo(theme: theme, seconds: seconds))
}

// A menu-bar app: no Dock icon, no main window until it's asked for.
let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
