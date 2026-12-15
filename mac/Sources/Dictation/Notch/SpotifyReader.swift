import AppKit

/// Spotify, read straight from the app, so the notch can show it even when a
/// browser tab has taken over the Mac's Now Playing.
///
/// Spotify announces every play, pause, skip and seek to the whole Mac, so
/// nothing is polled and nothing runs while nothing changes. Asking Spotify
/// for the song it's on (when Nook starts or Spotify opens), for its cover
/// link, and sending it play, pause and skip go through `osascript`, which
/// macOS asks about once (Automation). The cover itself comes from Spotify's
/// own image server, the same place the Spotify app gets it.
final class SpotifyReader {
    static let bundleID = "com.spotify.client"
    private static let changed = Notification.Name("com.spotify.client.PlaybackStateChanged")

    /// Called on the main thread with Spotify's song (nil when it's closed or
    /// stopped) and its cover (nil until it arrives).
    var onChange: ((NowPlaying.Track?, NSImage?) -> Void)?

    private var observers: [NSObjectProtocol] = []
    private var track: NowPlaying.Track?
    private var cover: NSImage?
    private var coverFor = ""
    private var trackID = ""
    private let session = URLSession(configuration: .ephemeral)

    var running: Bool { !NSRunningApplication.runningApplications(withBundleIdentifier: Self.bundleID).isEmpty }

    func start() {
        guard observers.isEmpty else { return }
        observers.append(DistributedNotificationCenter.default().addObserver(
            forName: Self.changed, object: nil, queue: .main) { [weak self] n in
                self?.received(n.userInfo ?? [:])
            })
        let ws = NSWorkspace.shared.notificationCenter
        let opened = NSWorkspace.didLaunchApplicationNotification
        observers.append(ws.addObserver(forName: opened, object: nil, queue: .main) { [weak self] n in
            guard Self.isSpotify(n) else { return }
            // Give it a moment to load the last song before asking.
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) { self?.ask() }
        })
        let quit = NSWorkspace.didTerminateApplicationNotification
        observers.append(ws.addObserver(forName: quit, object: nil, queue: .main) { [weak self] n in
            guard Self.isSpotify(n) else { return }
            self?.clear()
        })
        ask()
    }

    func stop() {
        observers.forEach {
            DistributedNotificationCenter.default().removeObserver($0)
            NSWorkspace.shared.notificationCenter.removeObserver($0)
        }
        observers.removeAll()
        clear()
    }

    enum Command: String {
        case toggle = "playpause", play, pause, next = "next track", previous = "previous track"
    }

    func send(_ command: Command) {
        guard running else { return }
        Self.osascript("tell application id \"\(Self.bundleID)\" to \(command.rawValue)") { _ in }
    }

    // MARK: Reading

    private static func isSpotify(_ n: Notification) -> Bool {
        (n.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication)?.bundleIdentifier == bundleID
    }

    private func clear() {
        track = nil
        cover = nil
        coverFor = ""
        trackID = ""
        onChange?(nil, nil)
    }

    /// Spotify's own announcement: everything but the cover.
    private func received(_ info: [AnyHashable: Any]) {
        let state = info["Player State"] as? String ?? ""
        guard state != "Stopped", let name = info["Name"] as? String, !name.isEmpty else { clear(); return }
        let id = info["Track ID"] as? String ?? name
        let next = NowPlaying.Track(
            title: name,
            artist: info["Artist"] as? String ?? "",
            album: info["Album"] as? String ?? "",
            duration: ((info["Duration"] as? NSNumber)?.doubleValue ?? 0) / 1000,
            elapsed: (info["Playback Position"] as? NSNumber)?.doubleValue ?? 0,
            at: Date(),
            playing: state == "Playing",
            app: Self.bundleID)
        update(next, id: id, coverURL: nil)
    }

    /// Asks Spotify for the song it's on, with its cover link. Never opens Spotify.
    private func ask() {
        guard running else { clear(); return }
        let script = """
        tell application id "\(Self.bundleID)"
            if player state is stopped then return ""
            set t to current track
            set s to "paused"
            if player state is playing then set s to "playing"
            set a to (name of t) & tab & (artist of t) & tab & (album of t) & tab & ((duration of t) as text)
            return a & tab & ((player position) as text) & tab & s & tab & (artwork url of t) & tab & (id of t)
        end tell
        """
        Self.osascript(script) { [weak self] out in
            guard let self = self else { return }
            let f = out.components(separatedBy: "\t")
            guard f.count >= 8, !f[0].isEmpty else { return }
            func num(_ s: String) -> Double { Double(s.replacingOccurrences(of: ",", with: ".")) ?? 0 }
            let next = NowPlaying.Track(title: f[0], artist: f[1], album: f[2],
                                        duration: num(f[3]) / 1000, elapsed: num(f[4]), at: Date(),
                                        playing: f[5] == "playing", app: Self.bundleID)
            self.update(next, id: f[7], coverURL: f[6])
        }
    }

    private func update(_ next: NowPlaying.Track, id: String, coverURL: String?) {
        let newSong = id != trackID
        trackID = id
        track = next
        if newSong && coverFor != id { cover = nil }
        onChange?(track, cover)
        guard coverFor != id else { return }
        if let link = coverURL {
            fetchCover(link, for: id)
        } else if newSong {
            // The announcement has no cover link; ask Spotify for it once per song.
            ask()
        }
    }

    private func fetchCover(_ link: String, for id: String) {
        // Only Spotify's own image server, over https.
        guard let url = URL(string: link), url.scheme == "https",
              let host = url.host, host == "i.scdn.co" || host.hasSuffix(".scdn.co") || host.hasSuffix(".spotifycdn.com")
        else { return }
        coverFor = id
        session.dataTask(with: url) { [weak self] data, _, _ in
            let image = data.flatMap { NowPlaying.cover(from: $0) }
            DispatchQueue.main.async {
                guard let self = self, self.trackID == id, let image = image else { return }
                self.cover = image
                self.onChange?(self.track, image)
            }
        }.resume()
    }

    /// Runs a short AppleScript in its own process, so a permission prompt or a
    /// slow reply never holds up the notch. `done` gets its output on the main thread.
    private static func osascript(_ source: String, done: @escaping (String) -> Void) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
        p.arguments = ["-e", source]
        let pipe = Pipe()
        p.standardOutput = pipe
        p.standardError = FileHandle.nullDevice
        p.terminationHandler = { _ in
            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            let text = String(data: data, encoding: .utf8)?.trimmingCharacters(in: .newlines) ?? ""
            DispatchQueue.main.async { done(text) }
        }
        do { try p.run() } catch { DispatchQueue.main.async { done("") } }
    }
}
