import os

/// The app's log, readable in Console.app (filter by subsystem app.dictation.mac)
/// or with `log stream --predicate 'subsystem == "app.dictation.mac"'`.
/// Never log what someone dictated, copied or typed; file names and errors only.
enum Log {
    private static let subsystem = "app.dictation.mac"
    static let dictation = Logger(subsystem: subsystem, category: "dictation")
    static let models = Logger(subsystem: subsystem, category: "models")
    static let notch = Logger(subsystem: subsystem, category: "notch")
    static let dock = Logger(subsystem: subsystem, category: "dock")
    static let storage = Logger(subsystem: subsystem, category: "storage")
    static let updates = Logger(subsystem: subsystem, category: "updates")
}
