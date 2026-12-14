import Foundation

/// `Dictation --update-check <app>`: the build's test of the updater.
enum UpdateCheck {
    static func run(app: URL) -> Int32 {
        var failed = false
        do {
            try Updater.check(app, build: nil)
            print("update signature check: passed for \(app.lastPathComponent)")
        } catch {
            print("update signature check: FAILED: \(error.localizedDescription)")
            failed = true
        }
        let done = DispatchSemaphore(value: 0)
        Updater.newest { result in
            switch result {
            case .success(let build):
                if let build = build {
                    print("newest release on GitHub: build \(build.number), \(Updater.size(build.bytes))")
                } else {
                    print("newest release on GitHub: no Nook build yet")
                }
            case .failure(let error):
                // GitHub's rate limit on shared build machines isn't the app's fault.
                print("newest release on GitHub: couldn't read it (\(error.localizedDescription))")
            }
            done.signal()
        }
        _ = done.wait(timeout: .now() + 30)
        return failed ? 1 : 0
    }
}
