import AppKit
import SwiftUI

/// The Dictation window's pages, moved into the notch.
struct NotchDictationTab: View {
    enum Page: String, CaseIterable, Hashable {
        case dictate = "Dictate"
        case history = "History"
        case words = "Your words"
        case snippets = "Snippets"
    }

    @State private var page: Page = .dictate

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            NotchChips(items: Page.allCases, title: { $0.rawValue }, selected: page) { page = $0 }
                .padding(.horizontal, 20)
                .padding(.top, 4)
                .padding(.bottom, 4)
            SetupCard(compact: true)
            Group {
                switch page {
                case .dictate: DictateTab()
                case .history: HistoryTab()
                case .words: WordsTab()
                case .snippets: SnippetsTab()
                }
            }
            .id(page)
            .transition(.opacity)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .animation(.easeOut(duration: 0.18), value: page)
        // Never taller than the notch: anything extra is cut at the bottom, so the tabs stay put.
        .frame(minHeight: 0, maxHeight: .infinity, alignment: .top)
        .clipped()
    }
}

/// Settings for the notch itself, and Dictation's own settings, on short pages.
struct NotchSettingsTab: View {
    @ObservedObject var model: NotchModel

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            NotchChips(items: NotchModel.SettingsPage.allCases, title: { $0.rawValue }, selected: model.settingsPage) {
                model.settingsPage = $0
            }
            .padding(.horizontal, 20)
            .padding(.top, 4)
            .padding(.bottom, 4)
            Group {
                switch model.settingsPage {
                case .general: GeneralOptions()
                case .notch: NotchLookOptions()
                case .menuBar: MenuBarOptions()
                case .home: HomeOptions()
                case .closed: ClosedOptions()
                case .tray: TrayOptions()
                case .widgets: WidgetOptions()
                case .dock: DockOptions()
                case .tabs: TabOptions()
                case .extras: ExtrasOptions()
                case .dictation: SettingsTab(showsLogin: false)
                }
            }
            .id(model.settingsPage)
            .transition(.opacity)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .animation(.easeOut(duration: 0.18), value: model.settingsPage)
    }
}

/// The look shared by every settings page.
struct OptionsForm<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        Form { content }
            .formStyle(.grouped)
            .scrollContentBackground(.hidden)
    }
}

private struct GeneralOptions: View {
    @EnvironmentObject var notch: NotchSettings
    @EnvironmentObject var settings: AppSettings
    @ObservedObject var updater = Updater.shared
    @State private var loginOn = LoginItem.isOn
    @State private var loginError = ""

    var body: some View {
        OptionsForm {
            Section("Nook") {
                Toggle("Open Nook when you log in", isOn: Binding(get: { loginOn }, set: { on in
                    do {
                        try LoginItem.set(on)
                        loginError = ""
                    } catch {
                        loginError = "Couldn't change that: \(error.localizedDescription). Moving Nook to Applications can help."
                    }
                    loginOn = LoginItem.isOn
                }))
                if !loginError.isEmpty { Text(loginError).font(.caption).foregroundColor(.red) }
                Picker("Open to", selection: $notch.openTo) {
                    Text("The tab you used last").tag(NotchModel.Tab?.none)
                    ForEach(notch.tabs) { t in Text(t.title).tag(NotchModel.Tab?.some(t)) }
                }
            }
            Section("Updates") {
                Toggle(isOn: $updater.automatic) {
                    Text("Check for new builds automatically")
                    Text("Only asks GitHub which build is newest. Your audio and text never leave this Mac.")
                }
                UpdateRow(updater: updater)
            }
            Section("Memory") {
                Toggle(isOn: $settings.oneModelAtATime) {
                    Text("Lighter on memory")
                    Text("Keeps one model in memory at a time, so dictating uses about half as much. Cleanup starts a moment after you stop talking.")
                }
                MemoryRow(label: "Using now", read: SelfCheck.footprintMB)
                MemoryRow(label: "Most since the app opened", read: SelfCheck.peakFootprintMB)
            }
            Section {
                HStack {
                    Text("Quit closes the notch and dictation until you open Nook again.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Button("Quit Nook") { (NSApp.delegate as? AppDelegate)?.quit() }
                }
            }
        }
    }
}

private struct NotchLookOptions: View {
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var themes = ThemeStore.shared
    @ObservedObject var ambience = Ambience.shared

    var body: some View {
        OptionsForm {
            Section("Opening") {
                Picker("When the pointer reaches the notch", selection: $notch.openStyle) {
                    ForEach(NotchSettings.OpenStyle.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                Text(notch.openStyle.detail).font(.caption).foregroundColor(.secondary)
                if notch.openStyle == .hover {
                    Picker("Opens after", selection: $notch.openDelay) {
                        ForEach(NotchSettings.OpenDelay.allCases) { Text($0.title).tag($0) }
                    }
                    .pickerStyle(.segmented)
                }
                Picker("Stays open after you leave", selection: $notch.stayOpen) {
                    ForEach(NotchSettings.StayOpen.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                Toggle(isOn: $notch.haptics) {
                    Text("Tap the trackpad as the notch grows")
                    Text("You feel it on a Force Touch trackpad. Nothing happens with a mouse.")
                }
                if notch.haptics {
                    HStack {
                        Picker("Strength", selection: $notch.hapticStrength) {
                            ForEach(NotchSettings.HapticStrength.allCases) { Text($0.title).tag($0) }
                        }
                        .pickerStyle(.segmented)
                        Button("Feel it") { Haptics.tap(notch.hapticStrength) }
                    }
                }
            }
            Section("Look") {
                Picker("Theme", selection: Binding(get: { themes.theme }, set: { themes.pick($0) })) {
                    ForEach(NookTheme.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.menu)
                Text(themes.theme.detail).font(.caption).foregroundColor(.secondary)
                Toggle(isOn: $themes.setsWallpaper) {
                    Text("Set the wallpaper too")
                    Text("With any theme but Mac picked. Pick Mac or turn this off and your old wallpaper comes back, or the Mac's own if that one is gone.")
                }
                Toggle(isOn: $ambience.alive) {
                    Text("Bring the theme to life")
                    Text("Steam, candlelight, snow, rain on the weather. Always moving in the open notch; on the dock, 10 s of every 45.")
                }
                if ambience.alive {
                    Toggle(isOn: $ambience.liveWallpaper) {
                        Text("Live wallpaper too")
                        Text("Bats over the castle, falling snow, drifting petals. Only while the theme set the wallpaper.")
                    }
                    .disabled(!themes.setsWallpaper || themes.theme == .standard)
                }
                if themes.theme == .standard {
                    Picker("Open notch", selection: $notch.style) {
                        ForEach(NotchSettings.Style.allCases) { Text($0.title).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Text(notch.style.detail).font(.caption).foregroundColor(.secondary)
                }
                if notch.style == .glass && themes.theme == .standard {
                    HStack(spacing: 10) {
                        Text("Glass")
                        Slider(value: $notch.glassOpacity, in: 0...1, step: 0.05) {
                            Text("Glass")
                        } minimumValueLabel: {
                            Image(systemName: "circle.dashed").foregroundColor(.secondary)
                        } maximumValueLabel: {
                            Image(systemName: "circle.fill").foregroundColor(.secondary)
                        }
                        .labelsHidden()
                        Text("\(Int((notch.glassOpacity * 100).rounded()))%")
                            .monospacedDigit()
                            .frame(width: 40, alignment: .trailing)
                    }
                    Text("Lower is clearer, so more of what's behind shows through. 100% is the frosted look from build 67.")
                        .font(.caption).foregroundColor(.secondary)
                }
                if themes.theme == .standard {
                    HStack {
                        Text("Accent")
                        Spacer()
                        AccentSwatches(selection: $notch.accent)
                    }
                }
                if notch.accent == .custom && themes.theme == .standard {
                    CustomAccentPicker(color: $notch.customAccent)
                }
                Text("What shows beside the camera while it's closed is under Closed notch.")
                    .font(.caption).foregroundColor(.secondary)
            }
        }
    }
}

/// One circle per accent color; a tap picks it. The last circle, ringed with
/// every hue, is Custom: picking it shows a color well underneath.
private struct AccentSwatches: View {
    @Binding var selection: NotchSettings.Accent

    var body: some View {
        HStack(spacing: 6) {
            ForEach(NotchSettings.Accent.allCases) { a in
                let on = a == selection
                Button { selection = a } label: {
                    swatch(a)
                        .frame(width: 18, height: 18)
                        .overlay(Circle().strokeBorder(Color.white.opacity(on ? 0.9 : 0), lineWidth: 2).padding(-3))
                        .padding(3)
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .help(a.title)
                .accessibilityLabel(a.title)
                .accessibilityAddTraits(on ? .isSelected : [])
                .hoverGrow(1.15)
            }
        }
        .animation(.easeOut(duration: 0.15), value: selection)
    }

    @ViewBuilder private func swatch(_ a: NotchSettings.Accent) -> some View {
        if a == .custom {
            Circle()
                .fill(AngularGradient(colors: [.red, .orange, .yellow, .green, .teal, .blue, .purple, .pink, .red], center: .center))
                .overlay(Circle().fill(a.color).padding(4))
        } else {
            Circle().fill(a.color)
        }
    }
}

private struct MenuBarOptions: View {
    @EnvironmentObject var notch: NotchSettings

    private var hideDetail: String {
        let v = SystemStatus.macOSMajor
        var text = "It slides back down when you move to the very top of the screen. While it's hidden, the open notch shows what you pick below."
        if v >= 27 {
            text += " On macOS \(v), hiding it also hides other apps' menu bar icons until it slides down."
        }
        return text
    }

    var body: some View {
        OptionsForm {
            Section("Menu bar") {
                Toggle(isOn: Binding(get: { notch.menuBarHidden }, set: { notch.setMenuBarHidden($0) })) {
                    Text("Hide the menu bar")
                    Text(hideDetail)
                }
                Button("Open the same setting in System Settings") { MenuBarHider.openSystemSettings() }
                    .buttonStyle(.link)
            }
            Section("Show in the notch while it's hidden") {
                Toggle("24-hour clock", isOn: $notch.clock24)
                Toggle("Battery percentage", isOn: $notch.showBatteryPercent)
                Toggle("Wi-Fi signal", isOn: $notch.showWiFi)
                Toggle("Volume", isOn: $notch.showVolume)
                Toggle("Bluetooth", isOn: $notch.showBluetooth)
                Text("Click any of them in the open notch for Wi-Fi, Bluetooth, sound and battery controls.")
                    .font(.caption).foregroundColor(.secondary)
            }
        }
    }
}

private struct HomeOptions: View {
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var music = NowPlaying.shared
    @ObservedObject var meetings = NextMeeting.shared

    var body: some View {
        OptionsForm {
            Section("Music and meetings") {
                Toggle(isOn: $notch.showMusic) {
                    Text("Show what's playing")
                    Text("Works with Music, Spotify, browsers and most other players.")
                }
                if notch.showMusic {
                    Picker(selection: $music.preferred) {
                        ForEach(NowPlaying.Preferred.allCases) { Text($0.title).tag($0) }
                    } label: {
                        Text("When more than one app plays")
                        Text(music.preferred == .spotify
                             ? "Spotify shows whenever it's playing, even if a browser tab is too. "
                                + "The first time, macOS asks to let Nook control Spotify, for its cover and buttons."
                             : "Shows the app macOS picks for Now Playing, which can be a browser tab.")
                    }
                }
                Toggle(isOn: $notch.showCalendar) {
                    Text("Show your next meeting")
                    Text(meetings.access == .denied
                         ? "Calendar access is off for Nook. Turn it on in Privacy & Security, under Calendars."
                         : "Reads the calendars on this Mac the first time you turn this on. Nothing leaves it.")
                }
            }
            Section("Battery") {
                Picker("Tell me when the battery reaches", selection: $notch.batteryAlert) {
                    Text("Off").tag(0)
                    Text("10%").tag(10)
                    Text("20%").tag(20)
                    Text("30%").tag(30)
                }
                .pickerStyle(.segmented)
                Text("A short note shows beside the notch. Plugging in shows one too.").font(.caption).foregroundColor(.secondary)
            }
        }
    }
}

private struct TrayOptions: View {
    @EnvironmentObject var notch: NotchSettings
    @ObservedObject var clipboard = ClipboardHistory.shared

    var body: some View {
        OptionsForm {
            Section("Files") {
                Picker("Files leave the tray after", selection: $notch.trayDays) {
                    Text("A day").tag(1)
                    Text("A week").tag(7)
                    Text("A month").tag(30)
                    Text("Never").tag(0)
                }
                .pickerStyle(.segmented)
                Text("The tray keeps a link to each file, not a copy, so it takes no space.")
                    .font(.caption).foregroundColor(.secondary)
            }
            Section("Clipboard") {
                Toggle(isOn: $notch.clipboardOn) {
                    Text("Keep a clipboard history")
                    Text("Text you copy, kept only on this Mac. Copies from password managers are never kept.")
                }
                Picker("Keep the last", selection: $notch.clipboardKeep) {
                    Text("50").tag(50)
                    Text("200").tag(200)
                    Text("500").tag(500)
                }
                .pickerStyle(.segmented)
                .disabled(!notch.clipboardOn)
                HStack {
                    Text("\(clipboard.clips.count) saved").foregroundColor(.secondary)
                    Spacer()
                    Button("Clear History") { clipboard.clear() }.disabled(clipboard.clips.isEmpty)
                }
            }
        }
    }
}

/// What the closed notch shows on each side, and what can take it over.
private struct ClosedOptions: View {
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        OptionsForm {
            Section {
                ClosedPreview()
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 4)
                EarPicker(title: "Left side", selection: $notch.leftEar)
                EarPicker(title: "Right side", selection: $notch.rightEar)
                Toggle(isOn: $notch.sidesAlways) {
                    Text("Show the sides while the menu bar shows")
                    Text("Off: they appear only while the menu bar is hidden, so the time and battery never show twice.")
                }
            } header: {
                Text("Sides")
            } footer: {
                VStack(alignment: .leading, spacing: 2) {
                    Text("You can also right-click the notch to change a side. A side with nothing to show uses the time or battery.")
                    if let g = NotchGeometry.preferredScreen().map(NotchGeometry.of) {
                        Text(g.summary)
                    }
                }
                .font(.caption).foregroundColor(.secondary)
            }
            Section("What takes over the sides") {
                Toggle(isOn: $notch.liveActivities) {
                    Text("Music while it plays")
                    Text("Cover art and bars. Click them to open the controls.")
                }
                if notch.liveActivities {
                    Picker("Music shows", selection: $notch.musicSides) {
                        ForEach(NotchSettings.MusicSides.allCases) { Text($0.title).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Text(notch.musicSides.detail).font(.caption).foregroundColor(.secondary)
                }
                Toggle(isOn: $notch.timerLive) {
                    Text("A timer while it runs")
                    Text("Time left, counting down. Click it to open Tools.")
                }
                Picker("Dictation", selection: $notch.dictationPlace) {
                    ForEach(NotchSettings.DictationPlace.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                Text(notch.dictationPlace.detail).font(.caption).foregroundColor(.secondary)
            }
            Section {
                Picker("Gentle animations", selection: $notch.motion) {
                    ForEach(NotchSettings.Motion.allCases) { Text($0.title).tag($0) }
                }
                .pickerStyle(.segmented)
                Text(notch.motion.detail).font(.caption).foregroundColor(.secondary)
                if notch.motion.glows {
                    Picker("Glow strength", selection: $notch.glowStrength) {
                        ForEach(NotchSettings.GlowStrength.allCases) { Text($0.title).tag($0) }
                    }
                    .pickerStyle(.segmented)
                }
            } header: {
                Text("Motion while closed")
            } footer: {
                Text("macOS draws these itself, so Nook stays asleep: 0% CPU with any of them on. Music bars move with every choice but Off.")
                    .font(.caption).foregroundColor(.secondary)
            }
        }
    }
}

/// A row of choices for one side, each with its icon.
private struct EarPicker: View {
    let title: String
    @Binding var selection: NotchSettings.Ear

    var body: some View {
        Picker(title, selection: $selection) {
            ForEach(NotchSettings.Ear.allCases) { e in
                Label(e.title, systemImage: e.icon).tag(e)
            }
        }
        .pickerStyle(.menu)
    }
}

/// The closed notch with the sides as picked, so a change shows straight away.
private struct ClosedPreview: View {
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        HStack(spacing: 0) {
            EarView(item: notch.leftEar, leading: true)
                .padding(.leading, 12).frame(width: NotchModel.ear, alignment: .leading)
            Color.clear.frame(width: 120)
            EarView(item: notch.rightEar, leading: false)
                .padding(.trailing, 12).frame(width: NotchModel.ear, alignment: .trailing)
        }
        .frame(height: 32)
        .foregroundColor(.white)
        .background(NotchShape(top: 6, bottom: 12).fill(Color.black))
        .animation(.easeOut(duration: 0.2), value: notch.leftEar)
        .animation(.easeOut(duration: 0.2), value: notch.rightEar)
    }
}

/// Show, hide and reorder the notch's tabs.
private struct TabOptions: View {
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        OptionsForm {
            Section {
                ForEach(Array(notch.order.enumerated()), id: \.element) { i, t in
                    row(t, index: i)
                }
            } header: {
                Text("Tabs")
            } footer: {
                Text("Right-click the notch any time to come back here.").font(.caption).foregroundColor(.secondary)
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.85), value: notch.order)
    }

    private func row(_ t: NotchModel.Tab, index i: Int) -> some View {
        HStack(spacing: 12) {
            Image(systemName: t.icon).frame(width: 20).foregroundColor(.secondary)
            Text(t.title)
            Spacer()
            if t == .settings {
                Text("Always last").font(.caption).foregroundColor(.secondary)
            } else if notch.onHome(t) {
                Text("On Home as a widget").font(.caption).foregroundColor(.secondary)
                Button("Bring back") { WidgetBoard.home.kinds.filter { $0.replacesTab == t }.forEach(WidgetBoard.home.remove) }
                    .controlSize(.small)
                    .help("Takes the widget off Home, and the tab comes back")
            } else {
                Button { notch.move(t, by: -1) } label: { Image(systemName: "chevron.up") }
                    .buttonStyle(.borderless).disabled(i == 0).help("Move left")
                Button { notch.move(t, by: 1) } label: { Image(systemName: "chevron.down") }
                    .buttonStyle(.borderless).disabled(i >= notch.order.count - 2).help("Move right")
                Toggle("Show \(t.title)", isOn: Binding(get: { notch.isShown(t) }, set: { notch.setShown(t, $0) }))
                    .labelsHidden()
                    .toggleStyle(.switch)
                    .controlSize(.small)
            }
        }
    }
}

/// Where updates stand, with the one button that fits.
private struct UpdateRow: View {
    @ObservedObject var updater: Updater

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                if let detail = detail {
                    Text(detail).font(.caption).foregroundColor(.secondary)
                }
            }
            Spacer()
            switch updater.state {
            case .checking, .installing:
                ProgressView().controlSize(.small)
            case .available(let build):
                Button("Install and Restart") { updater.install(build) }
                    .buttonStyle(.borderedProminent)
            default:
                Button("Check Now") { updater.check(userAsked: true) }
            }
        }
    }

    private var title: String {
        switch updater.state {
        case .idle: return "This is build \(Updater.currentBuild)"
        case .checking: return "Checking GitHub…"
        case .upToDate: return "Build \(Updater.currentBuild) is the newest"
        case .available(let build): return "Build \(build.number) is ready"
        case .installing: return "Installing…"
        case .failed: return "Couldn't update"
        }
    }

    private var detail: String? {
        switch updater.state {
        case .available(let build): return "\(Updater.size(build.bytes)) download. Nook restarts to finish."
        case .installing: return "Nook reopens on its own in a moment."
        case .failed(let why): return why
        default: return nil
        }
    }
}

/// This app's memory as Activity Monitor counts it, read every two seconds.
private struct MemoryRow: View {
    let label: String
    let read: () -> Int

    var body: some View {
        TimelineView(.periodic(from: .now, by: 2)) { _ in
            HStack {
                Text(label)
                Spacer()
                Text("\(read()) MB").monospacedDigit().foregroundColor(.secondary)
            }
        }
    }
}

/// Custom accent, picked right here: a hue slider and a softness slider.
/// (The system color panel opened behind the notch, and the notch closed as the
/// pointer went to it, so picks were lost. This stays inside the notch.)
struct CustomAccentPicker: View {
    @Binding var color: Color
    @State private var hue: Double = 0.7
    @State private var saturation: Double = 0.55
    /// Kept from the saved color, so a darker pick stays dark.
    @State private var brightness: Double = 1
    /// Only a drag or a key press changes the saved color; opening the page never does.
    @State private var touched = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Circle().fill(color).frame(width: 22, height: 22)
                    .overlay(Circle().strokeBorder(Color.white.opacity(0.25), lineWidth: 1))
                Text("Custom color")
                Spacer()
            }
            track(LinearGradient(colors: stride(from: 0.0, through: 1.0, by: 1.0 / 12).map {
                Color(hue: $0, saturation: saturation, brightness: brightness)
            }, startPoint: .leading, endPoint: .trailing), value: $hue, label: "Hue")
            track(LinearGradient(colors: [Color(hue: hue, saturation: 0.1, brightness: brightness),
                                          Color(hue: hue, saturation: 1, brightness: brightness)],
                                 startPoint: .leading, endPoint: .trailing), value: $saturation, label: "Strength")
        }
        .onAppear(perform: load)
        .onChange(of: hue) { _ in save() }
        .onChange(of: saturation) { _ in save() }
    }

    private func track(_ fill: LinearGradient, value: Binding<Double>, label: String) -> some View {
        GeometryReader { g in
            ZStack(alignment: .leading) {
                Capsule().fill(fill).frame(height: 10)
                Circle().fill(Color.white).frame(width: 18, height: 18)
                    .shadow(color: .black.opacity(0.25), radius: 3, y: 1)
                    .offset(x: CGFloat(value.wrappedValue) * max(0, g.size.width - 18))
            }
            .frame(maxHeight: .infinity)
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { d in
                touched = true
                value.wrappedValue = Double(max(0, min(1, (d.location.x - 9) / max(1, g.size.width - 18))))
            })
        }
        .frame(height: 20)
        .accessibilityElement()
        .accessibilityLabel(label)
        .accessibilityValue("\(Int((value.wrappedValue * 100).rounded()))%")
        .accessibilityAdjustableAction { dir in
            touched = true
            let step = dir == .increment ? 0.05 : -0.05
            value.wrappedValue = max(0, min(1, value.wrappedValue + step))
        }
    }

    private func load() {
        let n = NSColor(color).usingColorSpace(.sRGB) ?? .systemPurple
        hue = Double(n.hueComponent)
        saturation = Double(max(0.1, n.saturationComponent))
        brightness = Double(max(0.2, n.brightnessComponent))
    }

    private func save() {
        guard touched else { return }
        color = Color(hue: hue, saturation: saturation, brightness: brightness)
    }
}
