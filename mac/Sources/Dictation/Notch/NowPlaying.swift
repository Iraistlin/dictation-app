import AppKit
import Combine
import ImageIO

/// What's playing on this Mac, from any app that shows in Control Center.
///
/// macOS only lets its own apps read this directly, so Nook runs the small
/// open-source mediaremote-adapter (BSD 3-Clause) through the system's Perl,
/// which is allowed to. It streams one line of JSON each time something
/// changes, so nothing is polled. The adapter only runs while music is
/// switched on in Settings.
final class NowPlaying: ObservableObject {
    static let shared = NowPlaying()

    struct Track: Equatable {
        var title: String
        var artist: String
        var album: String
        /// Seconds, or 0 when the app doesn't say (a live stream).
        var duration: Double
        /// Seconds into the track at `at`.
        var elapsed: Double
        var at: Date
        var playing: Bool
        var app: String?

        /// Where the track is now, counting the time since the last update.
        func position(at now: Date = Date()) -> Double {
            let p = elapsed + (playing ? now.timeIntervalSince(at) : 0)
            return duration > 0 ? min(max(p, 0), duration) : max(p, 0)
        }
    }

    enum Command: Int {
        case play = 0, pause = 1, toggle = 2, next = 4, previous = 5
    }

    /// Which player the notch shows when more than one has a song.
    enum Preferred: String, CaseIterable, Identifiable {
        case spotify, system
        var id: String { rawValue }
        var title: String { self == .spotify ? "Spotify first" : "Whatever macOS shows" }
    }

    @Published private(set) var track: Track?
    @Published private(set) var artwork: NSImage?
    /// Spotify by default: a browser tab can take over the Mac's Now Playing
    /// while Spotify keeps playing, and the notch should still show Spotify.
    @Published var preferred: Preferred {
        didSet {
            UserDefaults.standard.set(preferred.rawValue, forKey: "notch.musicPreferred")
            if wanted { syncSpotify() }
            resolve()
        }
    }
    /// Playing right now, for the live activity beside the notch.
    var isPlaying: Bool { track?.playing == true }

    private var process: Process?
    /// Nook holds the writing end of the adapter's input. When Nook goes away for
    /// any reason, even a crash or a force quit, macOS closes it, and the adapter stops.
    private var lifeline: Pipe?
    private var wanted = false
    private var buffer = Data()
    private var artworkKey = ""
    private var restarts = 0
    private let queue = DispatchQueue(label: "notch.nowplaying", qos: .utility)
    /// What macOS's Now Playing says, and what Spotify says, kept apart so
    /// `resolve` can pick between them.
    private var system: (track: Track?, art: NSImage?) = (nil, nil)
    private var fromSpotify: (track: Track?, art: NSImage?) = (nil, nil)
    private let spotify = SpotifyReader()
    /// True when the notch is showing Spotify's own reading, so the buttons go to Spotify.
    private var showingSpotify = false

    init() {
        preferred = Preferred(rawValue: UserDefaults.standard.string(forKey: "notch.musicPreferred") ?? "") ?? .spotify
        spotify.onChange = { [weak self] t, art in
            self?.fromSpotify = (t, art)
            self?.resolve()
        }
    }

    /// Spotify's song wins while it plays, or while nothing else plays;
    /// otherwise whatever macOS shows.
    private func resolve() {
        if Self.previewing { return }
        let s = fromSpotify
        let useSpotify = preferred == .spotify && s.track != nil
            && (s.track?.playing == true || system.track?.playing != true)
        showingSpotify = useSpotify
        let pick = useSpotify ? s : system
        if track != pick.track { track = pick.track }
        if artwork !== pick.art { artwork = pick.art }
    }

    private func syncSpotify() {
        if preferred == .spotify { spotify.start() } else { spotify.stop() }
    }

    private static var script: URL? {
        Bundle.main.url(forResource: "mediaremote-adapter", withExtension: "pl")
    }

    private static var framework: URL? {
        guard let dir = Bundle.main.privateFrameworksURL else { return nil }
        let u = dir.appendingPathComponent("MediaRemoteAdapter.framework")
        return FileManager.default.fileExists(atPath: u.path) ? u : nil
    }

    /// Set while drawing pictures of the app, which use sample music.
    private static var previewing = false

    /// False in a build without the adapter (a plain `swift build`).
    static var available: Bool { previewing || (script != nil && framework != nil) }

    func start() {
        wanted = true
        launch()
        syncSpotify()
    }

    func stop() {
        wanted = false
        process?.terminate()
        process = nil
        lifeline = nil
        spotify.stop()
        system = (nil, nil)
        fromSpotify = (nil, nil)
        showingSpotify = false
        track = nil
        artwork = nil
        artworkKey = ""
    }

    func send(_ command: Command) {
        if showingSpotify {
            let map: [Command: SpotifyReader.Command] = [.play: .play, .pause: .pause, .toggle: .toggle,
                                                          .next: .next, .previous: .previous]
            if let c = map[command] { spotify.send(c) }
            optimistic(command)
            return
        }
        guard let script = Self.script, let framework = Self.framework else { return }
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/perl")
        p.arguments = [script.path, framework.path, "send", String(command.rawValue)]
        p.standardOutput = FileHandle.nullDevice
        p.standardError = FileHandle.nullDevice
        try? p.run()
        optimistic(command)
    }

    /// Show the change at once; the player confirms it a moment later.
    private func optimistic(_ command: Command) {
        if var t = track, command == .toggle || command == .play || command == .pause {
            t.elapsed = t.position()
            t.at = Date()
            t.playing = command == .toggle ? !t.playing : command == .play
            track = t
        }
    }

    // MARK: The adapter's stream

    private func launch() {
        guard wanted, process == nil, let script = Self.script, let framework = Self.framework else { return }
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/perl")
        p.arguments = ["-e", Self.watcher, "/usr/bin/perl",
                       script.path, framework.path, "stream", "--no-diff", "--micros", "--debounce=150"]
        let life = Pipe()
        p.standardInput = life
        let pipe = Pipe()
        p.standardOutput = pipe
        p.standardError = FileHandle.nullDevice
        pipe.fileHandleForReading.readabilityHandler = { [weak self] h in
            let data = h.availableData
            if data.isEmpty { h.readabilityHandler = nil; return }
            self?.queue.async { self?.consume(data) }
        }
        p.terminationHandler = { [weak self] _ in
            DispatchQueue.main.async { self?.ended() }
        }
        do {
            try p.run()
            process = p
            lifeline = life
        } catch {
            process = nil
        }
    }

    /// Runs the adapter as its child and waits, without polling, for Nook's end of
    /// the lifeline to close; then stops the adapter. Stopping this stops it too.
    private static let watcher = """
        my $p = fork(); exit 1 unless defined $p;
        if ($p == 0) { exec { $ARGV[0] } @ARGV; exit 127 }
        $SIG{CHLD} = sub { waitpid($p, 0); exit 0 };
        $SIG{TERM} = sub { kill 'TERM', $p; exit 0 };
        while (sysread(STDIN, my $b, 512)) {}
        kill 'TERM', $p; exit 0;
        """

    private func ended() {
        process = nil
        guard wanted, restarts < 5 else { return }
        // It stopped on its own: try again in a little while, a few times at most.
        restarts += 1
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(restarts) * 3) { [weak self] in self?.launch() }
    }

    private func consume(_ data: Data) {
        buffer.append(data)
        while let nl = buffer.firstIndex(of: 0x0A) {
            let line = buffer.subdata(in: buffer.startIndex..<nl)
            buffer.removeSubrange(buffer.startIndex...nl)
            handle(line)
        }
        // A runaway line (it never should be) shouldn't grow without end.
        if buffer.count > 8_000_000 { buffer.removeAll() }
    }

    private func handle(_ line: Data) {
        guard !line.isEmpty,
              let obj = try? JSONSerialization.jsonObject(with: line) as? [String: Any],
              (obj["type"] as? String) == "data" else { return }
        let payload = obj["payload"] as? [String: Any] ?? [:]
        let next = Self.track(from: payload)

        // Decode the cover only when it changes.
        let art = payload["artworkData"] as? String ?? ""
        let key = art.isEmpty ? "" : "\(art.count):\(art.prefix(64)):\(art.suffix(64))"
        let changed = key != artworkKey
        artworkKey = key
        let image: NSImage? = changed ? Data(base64Encoded: art).flatMap { Self.cover(from: $0) } : nil
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.restarts = 0
            self.system.track = next
            if changed { self.system.art = image }
            self.resolve()
        }
    }

    static func track(from p: [String: Any]) -> Track? {
        let title = (p["title"] as? String) ?? ""
        guard !title.isEmpty else { return nil }
        func seconds(_ micros: String, _ plain: String) -> Double {
            if let m = (p[micros] as? NSNumber)?.doubleValue { return m / 1_000_000 }
            return (p[plain] as? NSNumber)?.doubleValue ?? 0
        }
        let at: Date
        if let ts = (p["timestampEpochMicros"] as? NSNumber)?.doubleValue {
            at = Date(timeIntervalSince1970: ts / 1_000_000)
        } else {
            at = Date()
        }
        return Track(title: title,
                     artist: (p["artist"] as? String) ?? "",
                     album: (p["album"] as? String) ?? "",
                     duration: seconds("durationMicros", "duration"),
                     elapsed: seconds("elapsedTimeMicros", "elapsedTime"),
                     at: at,
                     playing: (p["playing"] as? Bool) ?? false,
                     app: p["bundleIdentifier"] as? String)
    }

    /// For pictures of the app.
    func preview() {
        Self.previewing = true
        track = Track(title: "Midnight City", artist: "M83", album: "Hurry Up, We're Dreaming",
                      duration: 243, elapsed: 96, at: Date(), playing: true, app: "com.apple.Music")
        let size = NSSize(width: 160, height: 160)
        artwork = NSImage(size: size, flipped: false) { r in
            NSGradient(colors: [NSColor(calibratedRed: 0.95, green: 0.45, blue: 0.55, alpha: 1),
                                NSColor(calibratedRed: 0.35, green: 0.25, blue: 0.75, alpha: 1)])?.draw(in: r, angle: -60)
            return true
        }
    }

    /// For pictures of the app: the sample song, paused.
    func previewStop() {
        track?.playing = false
    }
}

extension NowPlaying {
    /// A cover small enough for the notch. Players hand over covers up to
    /// 3000 pixels square, which take 36 MB once drawn; the notch shows at
    /// most 92 points, so 256 pixels is plenty and takes a quarter of a MB.
    static func cover(from data: Data, maxPixels: Int = 256) -> NSImage? {
        guard let src = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
        let opts: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxPixels,
            kCGImageSourceShouldCacheImmediately: true,
        ]
        guard let cg = CGImageSourceCreateThumbnailAtIndex(src, 0, opts as CFDictionary) else { return nil }
        return NSImage(cgImage: cg, size: NSSize(width: cg.width, height: cg.height))
    }
}

/// "3:07" for a number of seconds.
func trackTime(_ s: Double) -> String {
    let t = Int(s.rounded(.down))
    return String(format: "%d:%02d", t / 60, t % 60)
}
