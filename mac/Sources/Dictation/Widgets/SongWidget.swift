import AppKit
import SwiftUI

/// Name that song: a tap asks macOS's own Shazam ("Recognize Music" in the
/// Shortcuts app) what's playing around you, through a shortcut you make once,
/// and shows the song. Nothing listens or runs until you tap, and nothing runs
/// between taps. Apple's ShazamKit would need a paid developer account, so this
/// is the free way.
final class SongFinder: ObservableObject {
    static let shared = SongFinder()
    /// The shortcut's name, as the setup steps ask you to name it.
    static let shortcutName = "Nook Song"
    private static let shortcuts = "/usr/bin/shortcuts"

    struct Song: Codable, Equatable {
        var title: String
        var artist: String
        var artwork: URL?
        var link: URL?
        var found = Date()
    }

    enum State: Equatable {
        case idle
        case listening
        case found(Song)
        case notFound
        case needsShortcut
        case failed(String)
    }

    @Published private(set) var state: State = .idle
    /// The last song named, kept across launches so the widget isn't blank.
    @Published private(set) var last: Song?
    /// True once a run has worked, so the setup hint steps aside.
    @Published private(set) var isSetUp: Bool

    private var process: Process?
    private var watchdog: DispatchWorkItem?
    private let lastKey = "song.last"
    private let setUpKey = "song.setUp"

    private init() {
        let d = UserDefaults.standard
        isSetUp = d.bool(forKey: setUpKey)
        if let data = d.data(forKey: lastKey) { last = try? JSONDecoder().decode(Song.self, from: data) }
    }

    /// Listens once. A second tap while it listens stops it.
    func listen() {
        if state == .listening { stop(); return }
        state = .listening
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let has = Self.hasShortcut()
            DispatchQueue.main.async {
                guard let self, self.state == .listening else { return }  // stopped meanwhile
                guard has else { self.state = .needsShortcut; return }
                self.markSetUp()
                self.run()
            }
        }
    }

    func stop() {
        watchdog?.cancel()
        process?.terminate()
        process = nil
        state = .idle
    }

    func showSetup() { if state != .listening { state = .needsShortcut } }

    /// Back to the button after a result or a setup card.
    func dismiss() { if state != .listening { state = .idle } }

    func openShortcuts() {
        // Opens a new, empty shortcut; falls back to the app itself.
        if let u = URL(string: "shortcuts://create-shortcut"), NSWorkspace.shared.open(u) { return }
        NSWorkspace.shared.open(URL(fileURLWithPath: "/System/Applications/Shortcuts.app"))
    }

    // MARK: Running the shortcut

    /// Whether the shortcut exists, by name, ignoring case and spaces at the ends.
    static func hasShortcut() -> Bool {
        guard let out = runTool(["list"]) else { return false }
        return names(in: out).contains { $0.caseInsensitiveCompare(shortcutName) == .orderedSame }
    }

    static func names(in list: String) -> [String] {
        list.split(whereSeparator: \.isNewline).map { $0.trimmingCharacters(in: .whitespaces) }
    }

    private static func runTool(_ args: [String]) -> String? {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: shortcuts)
        p.arguments = args
        let pipe = Pipe()
        p.standardOutput = pipe
        p.standardError = FileHandle.nullDevice
        do { try p.run() } catch { return nil }
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        p.waitUntilExit()
        return String(data: data, encoding: .utf8)
    }

    private func run() {
        let out = FileManager.default.temporaryDirectory.appendingPathComponent("nook-song-\(UUID().uuidString).txt")
        let p = Process()
        p.executableURL = URL(fileURLWithPath: Self.shortcuts)
        p.arguments = ["run", Self.shortcutName, "--output-path", out.path, "--output-type", "public.plain-text"]
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        p.terminationHandler = { [weak self] proc in
            let text = (try? String(contentsOf: out, encoding: .utf8)) ?? ""
            try? FileManager.default.removeItem(at: out)
            DispatchQueue.main.async { self?.finished(reason: proc.terminationReason, text: text) }
        }
        do { try p.run() } catch {
            state = .failed("Couldn't start Shortcuts")
            return
        }
        process = p
        // Recognize Music gives up on its own after about 15 seconds; this is a backstop.
        let w = DispatchWorkItem { [weak self] in
            guard let self, self.process === p else { return }
            p.terminate()
        }
        watchdog = w
        DispatchQueue.main.asyncAfter(deadline: .now() + 40, execute: w)
    }

    private func finished(reason: Process.TerminationReason, text: String) {
        watchdog?.cancel()
        let stopped = process == nil  // stop() already cleared it
        process = nil
        if stopped { return }
        if reason == .uncaughtSignal { state = .notFound; return }
        // A run that ends with no words (no match, or Recognize Music gave up) is "not found".
        guard let song = Self.parse(text) else {
            state = .notFound
            return
        }
        state = .found(song)
        remember(song)
        Self.lookUp(song) { [weak self] art, link in
            guard let self, case .found(let shown) = self.state, shown.title == song.title else { return }
            var better = shown
            better.artwork = art
            better.link = link
            self.state = .found(better)
            self.remember(better)
        }
    }

    /// The shortcut's text: the title on the first line and the artist on the next.
    /// A shortcut with Recognize Music alone may give just the title.
    static func parse(_ text: String) -> Song? {
        let lines = text.split(whereSeparator: \.isNewline)
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
        guard let title = lines.first else { return nil }
        let artist = lines.count > 1 ? lines[1] : ""
        return Song(title: title, artist: artist)
    }

    private func markSetUp() {
        guard !isSetUp else { return }
        isSetUp = true
        UserDefaults.standard.set(true, forKey: setUpKey)
    }

    private func remember(_ song: Song) {
        last = song
        if let data = try? JSONEncoder().encode(song) { UserDefaults.standard.set(data, forKey: lastKey) }
    }

    /// The cover and an Apple Music link, from Apple's public song search. Sends only
    /// the title and artist that were just named, once per song.
    private static func lookUp(_ song: Song, done: @escaping (URL?, URL?) -> Void) {
        var c = URLComponents(string: "https://itunes.apple.com/search")
        c?.queryItems = [URLQueryItem(name: "term", value: "\(song.title) \(song.artist)"),
                         URLQueryItem(name: "entity", value: "song"),
                         URLQueryItem(name: "limit", value: "1")]
        guard let url = c?.url else { return }
        URLSession.shared.dataTask(with: url) { data, _, _ in
            struct Reply: Decodable {
                struct Item: Decodable { let artworkUrl100: String?; let trackViewUrl: String? }
                let results: [Item]
            }
            let item = data.flatMap { try? JSONDecoder().decode(Reply.self, from: $0) }?.results.first
            let art = item?.artworkUrl100.map { $0.replacingOccurrences(of: "100x100", with: "300x300") }.flatMap(URL.init(string:))
            let link = item?.trackViewUrl.flatMap(URL.init(string:))
            DispatchQueue.main.async { done(art, link) }
        }.resume()
    }

    // MARK: Pictures

    func preview(_ s: State) {
        state = s
        if case .found(let song) = s { last = song }
    }
}

// MARK: The widget

struct SongWidget: View {
    @ObservedObject var finder = SongFinder.shared
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                WidgetHeader(icon: "waveform.and.magnifyingglass", text: "Name that song") {
                    if dismissable {
                        Button { finder.dismiss() } label: { Image(systemName: "xmark") }
                            .buttonStyle(.plain)
                            .font(.nook(size: 11, weight: .semibold))
                            .foregroundColor(NotchStyle.secondary)
                            .help("Back")
                    }
                }
                content
            }
        }
        .animation(.easeOut(duration: 0.2), value: finder.state)
    }

    private var dismissable: Bool {
        switch finder.state {
        case .found, .notFound, .needsShortcut, .failed: return true
        default: return false
        }
    }

    @ViewBuilder private var content: some View {
        switch finder.state {
        case .idle: idle
        case .listening: listening
        case .found(let song): found(song)
        case .notFound:
            message("Couldn't name it", "Try again closer to the sound, or while the song has words.")
        case .needsShortcut: setup
        case .failed(let why): message(why, "Try again in a moment.")
        }
    }

    // A big round button; the last song under it.
    private var idle: some View {
        VStack(alignment: .leading, spacing: 8) {
            Spacer(minLength: 0)
            HStack(spacing: 12) {
                listenButton(listening: false)
                VStack(alignment: .leading, spacing: 2) {
                    Text("What's playing?").font(.nook(size: 15, weight: .semibold)).tracking(-0.3)
                    Text("Listens only when you tap").font(.nook(size: 12)).foregroundColor(NotchStyle.secondary)
                }
            }
            Spacer(minLength: 0)
            if let s = finder.last {
                lastRow(s)
            } else if !finder.isSetUp {
                Button("One-time setup") { finder.showSetup() }
                    .buttonStyle(.plain)
                    .font(.nook(size: 12, weight: .semibold))
                    .foregroundColor(notch.accentColor)
            }
        }
    }

    private var listening: some View {
        VStack(alignment: .leading, spacing: 8) {
            Spacer(minLength: 0)
            HStack(spacing: 12) {
                listenButton(listening: true)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Listening…").font(.nook(size: 15, weight: .semibold)).tracking(-0.3)
                    Text("Tap to stop").font(.nook(size: 12)).foregroundColor(NotchStyle.secondary)
                }
            }
            Spacer(minLength: 0)
        }
    }

    private func listenButton(listening: Bool) -> some View {
        Button { finder.listen() } label: {
            ZStack {
                if listening { Pulse(color: notch.accentColor) }
                Circle().fill(notch.accentColor)
                Image(systemName: listening ? "stop.fill" : "waveform")
                    .font(.nook(size: 20, weight: .semibold))
                    .foregroundColor(.white)
            }
            .frame(width: 52, height: 52)
            .contentShape(Circle())
        }
        .buttonStyle(PressGrow())
        .hoverGrow(1.06)
        .accessibilityLabel(listening ? "Stop listening" : "Name the song playing")
    }

    private func found(_ s: SongFinder.Song) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 10) {
                cover(s, size: 64)
                VStack(alignment: .leading, spacing: 2) {
                    Text(s.title).font(.nook(size: 15, weight: .semibold)).tracking(-0.3).lineLimit(2)
                    if !s.artist.isEmpty {
                        Text(s.artist).font(.nook(size: 12)).foregroundColor(NotchStyle.secondary).lineLimit(1)
                    }
                }
            }
            Spacer(minLength: 0)
            HStack(spacing: 8) {
                if let link = s.link {
                    Button("Open in Music") { NSWorkspace.shared.open(link) }
                        .buttonStyle(.borderedProminent).controlSize(.small)
                }
                Button { finder.listen() } label: { Image(systemName: "waveform") }
                    .buttonStyle(.bordered).controlSize(.small)
                    .help("Name another song")
                Button("Copy") {
                    NSPasteboard.general.clearContents()
                    NSPasteboard.general.setString(s.artist.isEmpty ? s.title : "\(s.title) by \(s.artist)", forType: .string)
                }
                .buttonStyle(.bordered).controlSize(.small)
            }
        }
    }

    private func lastRow(_ s: SongFinder.Song) -> some View {
        HStack(spacing: 8) {
            cover(s, size: 28)
            VStack(alignment: .leading, spacing: 0) {
                Text(s.title).font(.nook(size: 12, weight: .semibold)).lineLimit(1)
                if !s.artist.isEmpty {
                    Text(s.artist).font(.nook(size: 11)).foregroundColor(NotchStyle.secondary).lineLimit(1)
                }
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { finder.preview(.found(s)) }
        .help("Last song named")
    }

    private func cover(_ s: SongFinder.Song, size: CGFloat) -> some View {
        let shape = RoundedRectangle(cornerRadius: size * 0.18, style: .continuous)
        return ZStack {
            shape.fill(NotchStyle.row)
            Image(systemName: "music.note").font(.nook(size: size * 0.4, weight: .semibold))
                .foregroundColor(NotchStyle.secondary)
            if let art = s.artwork {
                AsyncImage(url: art) { img in img.resizable().scaledToFill() } placeholder: { Color.clear }
            }
        }
        .frame(width: size, height: size)
        .clipShape(shape)
    }

    private func message(_ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Spacer(minLength: 0)
            Text(title).font(.nook(size: 14, weight: .semibold))
            Text(detail).font(.nook(size: 12)).foregroundColor(NotchStyle.secondary).fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
            Button("Try again") { finder.listen() }.buttonStyle(.bordered).controlSize(.small)
        }
    }

    // The one-time setup: four short steps and a button that opens Shortcuts.
    private var setup: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("Make one shortcut, once").font(.nook(size: 13, weight: .semibold))
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 4) {
                    step(1, "Start a new shortcut")
                    step(2, "Add Recognize Music")
                    step(3, "Add Text: Title, new line, Artist")
                    step(4, "Name it \u{201C}\(SongFinder.shortcutName)\u{201D}")
                }
            }
            HStack(spacing: 8) {
                Button("Open Shortcuts") { finder.openShortcuts() }
                    .buttonStyle(.borderedProminent).controlSize(.small)
                Button("Try it") { finder.listen() }
                    .buttonStyle(.bordered).controlSize(.small)
            }
        }
    }

    private func step(_ n: Int, _ text: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 6) {
            Text("\(n)").font(.nook(size: 11, weight: .bold).monospacedDigit()).foregroundColor(notch.accentColor)
            Text(text).font(.nook(size: 12)).fixedSize(horizontal: false, vertical: true)
        }
    }
}

/// Soft rings that grow out of the button while it listens. Runs only while listening.
private struct Pulse: View {
    let color: Color
    @State private var on = false

    var body: some View {
        ZStack {
            ForEach(0..<2) { i in
                Circle().stroke(color.opacity(0.5), lineWidth: 2)
                    .scaleEffect(on ? 1.3 : 1)
                    .opacity(on ? 0 : 0.8)
                    .animation(.easeOut(duration: 1.4).repeatForever(autoreverses: false).delay(Double(i) * 0.7), value: on)
            }
        }
        .onAppear { on = true }
    }
}

/// For the build's checks only: with NOOK_SONG_TEST set, says whether the shortcuts
/// tool is there, whether the shortcut is (it isn't on the test Mac, so the widget
/// should ask for setup), and reads two sample outputs.
enum SongTest {
    static func startIfAsked() {
        guard ProcessInfo.processInfo.environment["NOOK_SONG_TEST"] != nil else { return }
        setlinebuf(stdout)  // the check reads this log after the app is stopped
        let f = SongFinder.shared
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            print("Song test: shortcuts tool: \(FileManager.default.isExecutableFile(atPath: "/usr/bin/shortcuts") ? "yes" : "no")")
            let a = SongFinder.parse("Blinding Lights\nThe Weeknd\n")
            let b = SongFinder.parse("  Clair de Lune  \n")
            let c = SongFinder.parse("\n \n")
            print("Song test: reads title and artist: \(a?.title == "Blinding Lights" && a?.artist == "The Weeknd" ? "yes" : "no")")
            print("Song test: reads a title alone: \(b?.title == "Clair de Lune" && b?.artist == "" ? "yes" : "no")")
            print("Song test: empty output means not found: \(c == nil ? "yes" : "no")")
            f.listen()
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 8) {
            let s: String
            switch f.state {
            case .needsShortcut: s = "asks for setup"
            case .listening: s = "still listening"
            case .notFound: s = "not found"
            case .found(let song): s = "found \(song.title)"
            case .failed(let why): s = "failed: \(why)"
            case .idle: s = "idle"
            }
            print("Song test: tap with no shortcut: \(s)")
        }
    }
}
