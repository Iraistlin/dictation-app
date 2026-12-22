import Combine
import Foundation

/// Nook's extras: screenshot shelf, live activities, focus rounds and log,
/// brightness, volume, AirPods and voice commands. Each one starts only while it's
/// switched on, and each watches for events instead of checking on a timer,
/// so together they cost about 4 MB and no CPU at rest.
enum Features {
    static let settings = FeatureSettings.shared
    private static var started = false
    private static var bag = Set<AnyCancellable>()

    static func start() {
        guard !started else { return }
        started = true
        settings.objectWillChange
            .debounce(for: .milliseconds(50), scheduler: DispatchQueue.main)
            .sink { _ in sync() }
            .store(in: &bag)
        FocusRounds.shared.start()
        sync()
    }

    static func sync() {
        let s = settings
        s.screenshotShelf ? ScreenshotShelf.shared.start() : ScreenshotShelf.shared.stop()
        s.liveDownloads || s.liveAirDrop ? DownloadWatcher.shared.start() : DownloadWatcher.shared.stop()
        s.brightness ? BrightnessKeys.shared.start() : BrightnessKeys.shared.stop()
        s.volume ? VolumeKeys.shared.start() : VolumeKeys.shared.stop()
        s.airPods ? AirPodsWatcher.shared.start() : AirPodsWatcher.shared.stop()
    }
}

/// The switches for the extras, saved in Nook's own defaults.
final class FeatureSettings: ObservableObject {
    static let shared = FeatureSettings()
    private let d = UserDefaults.standard

    @Published var screenshotShelf: Bool { didSet { d.set(screenshotShelf, forKey: "x.screenshotShelf") } }
    @Published var liveDownloads: Bool { didSet { d.set(liveDownloads, forKey: "x.liveDownloads") } }
    @Published var liveAirDrop: Bool { didSet { d.set(liveAirDrop, forKey: "x.liveAirDrop") } }
    @Published var chargingBar: Bool { didSet { d.set(chargingBar, forKey: "x.chargingBar") } }
    @Published var brightness: Bool { didSet { d.set(brightness, forKey: "x.brightness") } }
    @Published var volume: Bool { didSet { d.set(volume, forKey: "x.volume") } }
    @Published var airPods: Bool { didSet { d.set(airPods, forKey: "x.airPods") } }
    @Published var voiceCommands: Bool { didSet { d.set(voiceCommands, forKey: "x.voiceCommands") } }
    /// Focus rounds in a row: work, break, work, break...
    @Published var focusRounds: Int { didSet { d.set(focusRounds, forKey: "x.focusRounds") } }
    @Published var focusDND: Bool { didSet { d.set(focusDND, forKey: "x.focusDND") } }
    @Published var focusLog: Bool { didSet { d.set(focusLog, forKey: "x.focusLog") } }
    /// Where the focus log's daily notes go. Nil means the Quick capture vault.
    @Published var focusLogFolder: String? { didSet { d.set(focusLogFolder, forKey: "x.focusLogFolder") } }
    /// The Note widget also lives in the Obsidian vault, as Nook Note.md.
    @Published var noteInObsidian: Bool { didSet { d.set(noteInObsidian, forKey: "x.noteInObsidian") } }
    /// How big the open notch is on Home.
    @Published var homeWidth: Double { didSet { d.set(homeWidth, forKey: "x.homeWidth") } }
    @Published var homeHeight: Double { didSet { d.set(homeHeight, forKey: "x.homeHeight") } }
    /// Each widget's size, by kind; medium when it isn't listed.
    @Published var widgetSizes: [String: String] { didSet { d.set(widgetSizes, forKey: "x.widgetSizes") } }

    private init() {
        let d = UserDefaults.standard
        func flag(_ key: String, _ fallback: Bool) -> Bool { d.object(forKey: key) as? Bool ?? fallback }
        screenshotShelf = flag("x.screenshotShelf", true)
        liveDownloads = flag("x.liveDownloads", true)
        liveAirDrop = flag("x.liveAirDrop", true)
        chargingBar = flag("x.chargingBar", true)
        brightness = flag("x.brightness", true)
        volume = flag("x.volume", true)
        airPods = flag("x.airPods", true)
        voiceCommands = flag("x.voiceCommands", true)
        focusRounds = d.object(forKey: "x.focusRounds") as? Int ?? 4
        focusDND = flag("x.focusDND", false)
        focusLog = flag("x.focusLog", false)
        focusLogFolder = d.string(forKey: "x.focusLogFolder")
        noteInObsidian = flag("x.noteInObsidian", true)
        homeWidth = d.object(forKey: "x.homeWidth") as? Double ?? 780
        homeHeight = d.object(forKey: "x.homeHeight") as? Double ?? 248
        widgetSizes = d.dictionary(forKey: "x.widgetSizes") as? [String: String] ?? [:]
    }
}
