import SwiftUI

/// Settings > Extras: the switches for screenshots, live activities,
/// brightness, AirPods and voice commands.
struct ExtrasOptions: View {
    @ObservedObject var x = Features.settings

    var body: some View {
        OptionsForm {
            Section("Screenshots") {
                Toggle("Put new screenshots in the Tray", isOn: $x.screenshotShelf)
                Text("The first time, macOS asks to let Nook see the folder screenshots go to.")
                    .font(.caption).foregroundColor(.secondary)
            }
            Section("Beside the closed notch") {
                Toggle("Download progress", isOn: $x.liveDownloads)
                Toggle("AirDrop arrivals", isOn: $x.liveAirDrop)
                Toggle("Charging bar", isOn: $x.chargingBar)
                Text("Nook watches your Downloads folder for changes and reads only names and sizes. "
                     + "macOS asks once.").font(.caption).foregroundColor(.secondary)
            }
            Section("Brightness") {
                Toggle("Show brightness in the notch", isOn: $x.brightness)
                Text("Replaces the macOS brightness pop-up on this Mac's screen. Option-Shift with the keys makes smaller steps.")
                    .font(.caption).foregroundColor(.secondary)
            }
            Section("Volume") {
                Toggle("Show volume in the notch", isOn: $x.volume)
                Text("Replaces the macOS volume pop-up, and shows changes made in Control Center or on AirPods too. "
                     + "Option-Shift with the keys makes smaller steps.")
                    .font(.caption).foregroundColor(.secondary)
            }
            Section("AirPods") {
                Toggle("Show AirPods when they connect", isOn: $x.airPods)
                Text("With their battery, when macOS shares it.").font(.caption).foregroundColor(.secondary)
            }
            Section("Voice commands") {
                Toggle("Run commands with the dictation key", isOn: $x.voiceCommands)
                Text("Say \u{201C}next song\u{201D}, \u{201C}open Obsidian\u{201D}, \u{201C}start a 25 minute focus\u{201D}, "
                     + "\u{201C}set a 10 minute timer\u{201D} or \u{201C}stop timer\u{201D}. It runs only when that's all you say; "
                     + "anything else is typed as usual.")
                    .font(.caption).foregroundColor(.secondary)
            }
        }
    }
}

/// The focus rows in Settings > Widgets: rounds, Do Not Disturb, the log.
struct FocusExtrasRows: View {
    @ObservedObject var x = Features.settings
    @ObservedObject var widgets = WidgetSettings.shared
    @State private var dndReady: Bool?
    @State private var note: String?

    var body: some View {
        Stepper(value: $x.focusRounds, in: 1...8) {
            Text(x.focusRounds == 1 ? "1 round, then stop" : "\(x.focusRounds) rounds in a row")
        }
        .onAppear { if x.focusDND { FocusDND.installed { dndReady = $0 } } }
        Toggle("Do Not Disturb while focusing, off for breaks", isOn: Binding(get: { x.focusDND }, set: { on in
            x.focusDND = on
            if on { FocusDND.installed { dndReady = $0 } }
        }))
        if x.focusDND {
            if dndReady == false {
                HStack {
                    Text("Needs two small shortcuts").foregroundColor(.secondary)
                    Spacer()
                    Button("Add them") {
                        FocusDND.install { problem in
                            note = problem ?? "Click Add Shortcut on each one that opens."
                        }
                    }
                }
                if let n = note { Text(n).font(.caption).foregroundColor(.secondary) }
            }
            Text("macOS lets apps set Do Not Disturb only through Shortcuts. If adding them doesn't work, make two in "
                 + "Shortcuts named \u{201C}\(FocusDND.onName)\u{201D} and \u{201C}\(FocusDND.offName)\u{201D}, each with "
                 + "one Set Focus step (Do Not Disturb, on or off).")
                .font(.caption).foregroundColor(.secondary)
        }
        Toggle("Ask what I did after each round", isOn: Binding(get: { x.focusLog }, set: { on in
            x.focusLog = on
            if on { WidgetBoard.home.add(.focusLog) }
        }))
        if x.focusLog {
            LabeledContent("Daily notes in") {
                HStack {
                    Text(FocusLog.folder.map { URL(fileURLWithPath: $0).lastPathComponent } ?? "Not chosen")
                        .foregroundColor(.secondary)
                    Button("Choose…") { FocusLog.chooseFolder() }
                }
            }
            Text("Each round adds a line like \u{201C}2:30 PM, 25 min focus: what you did\u{201D} to that day's note, "
                 + "named like 2026-12-15.md. Without a folder, it's kept in Nook's Focus log widget only.")
                .font(.caption).foregroundColor(.secondary)
        }
    }
}
