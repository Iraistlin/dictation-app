import AppKit
import Security

/// Installs new test builds from the repo's GitHub Releases with one click.
///
/// It asks GitHub which release is newest, picks the highest build that has a
/// Nook-mac-N.zip, and offers it when N is above this build. Before swapping it
/// in, the download has to carry this app's bundle id and pass this app's own
/// code-signing requirement (same identifier, same signing certificate), so a
/// zip from anywhere else is refused. The old copy goes to the Trash, the new
/// one takes its place, and the app reopens. Nothing about the user is sent:
/// it is one request for the release list, plus the download itself.
final class Updater: ObservableObject {
    static let shared = Updater()

    struct Build: Equatable {
        let number: Int
        let zip: URL
        let bytes: Int64
    }

    enum State: Equatable {
        case idle
        case checking
        case upToDate
        case available(Build)
        case installing
        case failed(String)
    }

    @Published private(set) var state: State = .idle
    @Published var automatic: Bool {
        didSet {
            UserDefaults.standard.set(automatic, forKey: Self.automaticKey)
            schedule()
        }
    }

    /// True while dictating, so the offer waits instead of popping up mid-sentence.
    var isBusy: () -> Bool = { false }

    static let releasesURL = URL(string: "https://api.github.com/repos/Iraistlin/dictation-app/releases?per_page=30")!
    private static let automaticKey = "checkForUpdatesAutomatically"
    private static let skippedKey = "skippedUpdateBuild"
    private var timer: Timer?

    static var currentBuild: Int {
        Int(Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "") ?? 0
    }

    private init() {
        automatic = UserDefaults.standard.object(forKey: Self.automaticKey) as? Bool ?? true
    }

    /// Checks a minute after launch, then every six hours, when automatic checks are on.
    func start() {
        // For the build's checks only: open the notch, then offer a pretend update while it's open,
        // the way the prompt ended up hidden behind the open notch.
        if ProcessInfo.processInfo.environment["NOOK_OFFER_TEST"] != nil {
            DispatchQueue.main.asyncAfter(deadline: .now() + 4) { NotchActions.openHome?() }
            DispatchQueue.main.asyncAfter(deadline: .now() + 7) { [weak self] in
                guard let zip = URL(string: "https://github.com/Iraistlin/dictation-app/releases/download/test/Nook-mac-0.zip")
                else { return }
                self?.offer(Build(number: Self.currentBuild + 1, zip: zip, bytes: 24_000_000), evenIfOpen: true)
            }
            return
        }
        // For the build's checks only: restart into this same copy, the way an update does.
        if ProcessInfo.processInfo.environment["NOOK_RELAUNCH_TEST"] != nil {
            DispatchQueue.main.asyncAfter(deadline: .now() + 6) { Relaunch.to(Bundle.main.bundleURL) }
            return
        }
        guard ProcessInfo.processInfo.environment["CI"] == nil else { return }
        schedule()
        if automatic {
            DispatchQueue.main.asyncAfter(deadline: .now() + 60) { [weak self] in self?.check(userAsked: false) }
        }
    }

    private func schedule() {
        timer?.invalidate()
        timer = nil
        guard automatic else { return }
        let t = Timer(timeInterval: 6 * 3600, repeats: true) { [weak self] _ in self?.check(userAsked: false) }
        t.tolerance = 600
        RunLoop.main.add(t, forMode: .common)
        timer = t
    }

    // MARK: Checking

    func check(userAsked: Bool) {
        if state == .checking || state == .installing { return }
        state = .checking
        Self.newest { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                switch result {
                case .failure(let error):
                    self.state = userAsked ? .failed(Self.plain(error)) : .idle
                case .success(let build):
                    guard let build = build, build.number > Self.currentBuild else {
                        self.state = .upToDate
                        return
                    }
                    self.state = .available(build)
                    if !userAsked { self.offer(build) }
                }
            }
        }
    }

    /// The highest build in the release list that has a Nook zip.
    static func newest(_ done: @escaping (Result<Build?, Error>) -> Void) {
        var request = URLRequest(url: releasesURL, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 20)
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error { return done(.failure(error)) }
            guard (response as? HTTPURLResponse)?.statusCode == 200, let data = data,
                  let releases = try? JSONSerialization.jsonObject(with: data) as? [[String: Any]] else {
                return done(.failure(UpdateError.badReply))
            }
            done(.success(pick(from: releases)))
        }.resume()
    }

    static func pick(from releases: [[String: Any]]) -> Build? {
        var best: Build?
        for release in releases where (release["draft"] as? Bool) != true {
            for asset in release["assets"] as? [[String: Any]] ?? [] {
                guard let name = asset["name"] as? String, name.hasPrefix("Nook-mac-"), name.hasSuffix(".zip"),
                      let number = Int(name.dropFirst("Nook-mac-".count).dropLast(4)),
                      let link = asset["browser_download_url"] as? String,
                      let url = URL(string: link), url.scheme == "https", url.host == "github.com",
                      url.path.hasPrefix("/Iraistlin/dictation-app/releases/download/") else { continue }
                let bytes = (asset["size"] as? NSNumber)?.int64Value ?? 0
                if number > (best?.number ?? 0) { best = Build(number: number, zip: url, bytes: bytes) }
            }
        }
        return best
    }

    // MARK: Offering

    /// Waits while dictating or while the notch is open, so it never pops up over what you're doing.
    private func offer(_ build: Build, evenIfOpen: Bool = false) {
        guard UserDefaults.standard.integer(forKey: Self.skippedKey) != build.number else { return }
        if isBusy() || (!evenIfOpen && NotchActions.isOpen?() == true) {
            DispatchQueue.main.asyncAfter(deadline: .now() + 30) { [weak self] in self?.offer(build) }
            return
        }
        let alert = NSAlert()
        alert.messageText = "Nook build \(build.number) is ready"
        alert.informativeText = "It's a \(Self.size(build.bytes)) download. Nook restarts to finish, "
            + "and your words, snippets and permissions stay as they are."
        alert.addButton(withTitle: "Install and Restart")
        alert.addButton(withTitle: "Later")
        alert.buttons.last?.keyEquivalent = "\u{1b}"  // Escape means Later
        if Prompt.run(alert) == .alertFirstButtonReturn {
            install(build)
        } else {
            // Don't ask again for this build; Settings still offers it.
            UserDefaults.standard.set(build.number, forKey: Self.skippedKey)
        }
    }

    // MARK: Installing

    func install(_ build: Build) {
        if state == .installing { return }
        state = .installing
        let here = Mover.realBundleURL
        URLSession.shared.downloadTask(with: build.zip) { [weak self] file, response, error in
            // Unzipping, checking and swapping the files all happen here, off the main thread,
            // so the notch and the rest of Nook never freeze while it installs.
            let result: Result<URL, Error> = Result {
                if let error = error { throw error }
                guard let file = file, (response as? HTTPURLResponse)?.statusCode == 200 else { throw UpdateError.badReply }
                let newApp = try Self.unpackAndCheck(zip: file, build: build.number)
                return try Self.swap(newApp, into: here)
            }
            DispatchQueue.main.async {
                guard let self = self else { return }
                switch result {
                case .failure(let error):
                    self.state = .failed(Self.plain(error))
                case .success(let installed):
                    Relaunch.to(installed)
                }
            }
        }.resume()
    }

    /// Unzips the download and returns the app inside, once it has passed the checks.
    static func unpackAndCheck(zip: URL, build: Int) throws -> URL {
        let fm = FileManager.default
        let dir = fm.temporaryDirectory.appendingPathComponent("nook-update-\(UUID().uuidString)", isDirectory: true)
        try fm.createDirectory(at: dir, withIntermediateDirectories: true)
        let ditto = Process()
        ditto.executableURL = URL(fileURLWithPath: "/usr/bin/ditto")
        ditto.arguments = ["-x", "-k", zip.path, dir.path]
        try ditto.run()
        ditto.waitUntilExit()
        guard ditto.terminationStatus == 0 else { throw UpdateError.unzip }
        let names = try fm.contentsOfDirectory(atPath: dir.path).filter { $0.hasSuffix(".app") }
        guard names.count == 1 else { throw UpdateError.notOurs("it held \(names.count) apps") }
        let app = dir.appendingPathComponent(names[0])
        try check(app, build: build)
        return app
    }

    /// The new app must be this app (same bundle id), the build it claims to
    /// be, and signed the same way as the copy that is running.
    static func check(_ app: URL, build: Int?) throws {
        guard let bundle = Bundle(url: app) else { throw UpdateError.notOurs("its app couldn't be read") }
        guard bundle.bundleIdentifier == Bundle.main.bundleIdentifier else {
            throw UpdateError.notOurs("its app id is \(bundle.bundleIdentifier ?? "missing"), "
                + "this copy's is \(Bundle.main.bundleIdentifier ?? "missing")")
        }
        let version = bundle.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? ""
        if let build = build, Int(version) != build {
            throw UpdateError.notOurs("it says build \(version.isEmpty ? "nothing" : version), not \(build)")
        }
        var me: SecCode?
        var meStatic: SecStaticCode?
        var requirement: SecRequirement?
        var newCode: SecStaticCode?
        guard SecCodeCopySelf([], &me) == errSecSuccess, let me = me,
              SecCodeCopyStaticCode(me, [], &meStatic) == errSecSuccess, let meStatic = meStatic,
              SecCodeCopyDesignatedRequirement(meStatic, [], &requirement) == errSecSuccess, let requirement = requirement,
              SecStaticCodeCreateWithPath(app as CFURL, [], &newCode) == errSecSuccess, let newCode = newCode else {
            throw UpdateError.signature
        }
        let flags = SecCSFlags(rawValue: kSecCSCheckAllArchitectures | kSecCSCheckNestedCode | kSecCSStrictValidate)
        guard SecStaticCodeCheckValidity(newCode, flags, requirement) == errSecSuccess else {
            throw UpdateError.signature
        }
    }

    /// Puts the new app where the running one is, as Nook.app, and sends the old one to the Trash.
    static func swap(_ newApp: URL, into here: URL) throws -> URL {
        let fm = FileManager.default
        let folder = here.deletingLastPathComponent()
        guard fm.isWritableFile(atPath: folder.path) else { throw UpdateError.readOnly }
        let target = folder.appendingPathComponent("Nook.app")
        let staging = folder.appendingPathComponent(".Nook.app.updating")
        try? fm.removeItem(at: staging)
        try fm.copyItem(at: newApp, to: staging)
        if fm.fileExists(atPath: here.path) { try fm.trashItem(at: here, resultingItemURL: nil) }
        if here.standardizedFileURL != target.standardizedFileURL, fm.fileExists(atPath: target.path) {
            try fm.trashItem(at: target, resultingItemURL: nil)
        }
        try fm.moveItem(at: staging, to: target)
        Mover.clearQuarantine(target)
        try? fm.removeItem(at: newApp.deletingLastPathComponent())
        return target
    }

    // MARK: Words

    enum UpdateError: LocalizedError {
        case badReply, unzip, notOurs(String), signature, readOnly

        var errorDescription: String? {
            switch self {
            case .badReply: return "GitHub didn't answer as expected. Try again in a minute."
            case .unzip: return "The download couldn't be unzipped."
            case .notOurs(let why): return "The download isn't a Nook build (\(why)), so it wasn't installed."
            case .signature: return "The download isn't signed like this copy of Nook, so it wasn't installed."
            case .readOnly: return "Nook can't replace itself where it is. Move it into Applications first."
            }
        }
    }

    static func plain(_ error: Error) -> String {
        if (error as NSError).domain == NSURLErrorDomain { return "No connection to GitHub right now." }
        return error.localizedDescription
    }

    static func size(_ bytes: Int64) -> String {
        bytes > 0 ? ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file) : "small"
    }
}
