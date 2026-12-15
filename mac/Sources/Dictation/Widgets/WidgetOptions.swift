import SwiftUI

/// Settings > Widgets: every widget with a switch, in board order. The same as
/// right-clicking the board, for anyone who'd rather not drag.
struct WidgetListSection: View {
    @ObservedObject var board: WidgetBoard

    private var ordered: [WidgetKind] { board.kinds + board.available }

    var body: some View {
        Section {
            ForEach(ordered) { kind in
                HStack(spacing: 10) {
                    Image(systemName: kind.icon).frame(width: 18).foregroundColor(.secondary)
                    Toggle(isOn: Binding(get: { board.contains(kind) }, set: { board.set(kind, on: $0) })) {
                        Text(kind.title)
                        Text(kind.blurb)
                    }
                    if board.contains(kind) {
                        ControlGroup {
                            Button { board.move(kind, by: -1) } label: { Image(systemName: "chevron.left") }
                                .help("Move left")
                            Button { board.move(kind, by: 1) } label: { Image(systemName: "chevron.right") }
                                .help("Move right")
                        }
                        .controlSize(.small)
                        .fixedSize()
                    }
                }
            }
        } header: {
            Text("Widgets on Home")
        } footer: {
            Text("Widgets that are off use no memory at all. You can also click the plus at the end of Home, or right-click Home, to add, remove and drag widgets.")
                .font(.caption).foregroundColor(.secondary)
        }
    }
}

/// Settings > Widgets: what each widget remembers.
struct WidgetOptions: View {
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var settings = WidgetSettings.shared
    @ObservedObject var meetings = NextMeeting.shared

    var body: some View {
        OptionsForm {
            WidgetListSection(board: WidgetBoard.home)
            Section("Timer and focus") {
                Picker("Focus session", selection: $notch.focusLength) {
                    ForEach(NotchSettings.FocusLength.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                Toggle("Play a sound when time is up", isOn: $notch.timerSound)
                FocusExtrasRows()
                Text("Time left shows beside the notch while it runs. Click it to come back to Home.")
                    .font(.caption).foregroundColor(.secondary)
            }
            Section("Quick capture") {
                Picker("Save to", selection: $settings.capture) {
                    ForEach(WidgetSettings.CaptureTarget.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                if settings.capture == .obsidian {
                    LabeledContent("Vault") {
                        HStack {
                            Text(settings.obsidianFolder.map { URL(fileURLWithPath: $0).lastPathComponent } ?? "Not chosen")
                                .foregroundColor(.secondary)
                            Button("Choose…") { Capture.chooseVault() }
                        }
                    }
                    Text("Each capture is a new line in Nook Inbox.md, with the date and time.")
                        .font(.caption).foregroundColor(.secondary)
                } else {
                    Text("Each capture is a new note. The first time, macOS asks to let Nook use Notes.")
                        .font(.caption).foregroundColor(.secondary)
                }
            }
            NoteVaultSection()
            Section("Calendar") {
                Toggle(isOn: Binding(get: { settings.calendarDots }, set: { on in
                    settings.calendarDots = on
                    if on { notch.showCalendar = true }
                })) {
                    Text("Mark days with events")
                    Text(meetings.access == .denied
                         ? "Calendar access is off for Nook. Turn it on in Privacy & Security, under Calendars."
                         : "Uses the same calendar access as Next meeting. Nothing leaves this Mac.")
                }
            }
            Section("Weather") {
                LabeledContent("Place") {
                    HStack {
                        Text(settings.place?.name ?? "Not set").foregroundColor(.secondary)
                        if settings.place != nil { Button("Change") { settings.place = nil } }
                    }
                }
                Text("Weather comes from Open-Meteo, with no account. Only the place's map position is sent.")
                    .font(.caption).foregroundColor(.secondary)
            }
            Section("World clock") {
                ForEach(settings.cities) { c in
                    HStack {
                        Text(c.name)
                        Spacer()
                        Button("Remove") { settings.cities.removeAll { $0 == c } }
                    }
                }
                if settings.cities.count < 4 {
                    Picker("Add a city", selection: Binding<WidgetSettings.City?>(get: { nil }, set: { c in
                        if let c = c { settings.cities.append(c) }
                    })) {
                        Text("Choose…").tag(WidgetSettings.City?.none)
                        ForEach(WidgetSettings.knownCities.filter { !settings.cities.contains($0) }) { c in
                            Text(c.name).tag(WidgetSettings.City?.some(c))
                        }
                    }
                }
            }
        }
    }
}

/// Settings > Widgets > Note: keep the note in Obsidian too.
private struct NoteVaultSection: View {
    @ObservedObject var features = FeatureSettings.shared
    @ObservedObject var settings = WidgetSettings.shared

    var body: some View {
        Section("Note") {
            Toggle(isOn: $features.noteInObsidian) {
                Text("Keep the note in Obsidian too")
                Text("Saved as Nook Note.md in your vault as you type. Edits made in Obsidian show up here.")
            }
            if features.noteInObsidian && settings.obsidianFolder == nil {
                LabeledContent("Vault") {
                    HStack {
                        Text("Not chosen").foregroundColor(.secondary)
                        Button("Choose…") {
                            Capture.chooseVault()
                            NoteMirror.write(NookNotes.shared.note)
                        }
                    }
                }
            }
        }
        .onChange(of: features.noteInObsidian) { on in if on { NoteMirror.write(NookNotes.shared.note) } }
    }
}
