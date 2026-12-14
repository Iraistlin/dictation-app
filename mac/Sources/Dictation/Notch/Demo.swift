import Foundation

/// For the build machine only: lets the real app stand in for a MacBook, so each build
/// can be recorded and clicked through. Never set on anyone's Mac.
///
/// `NOOK_DEMO=1` draws a camera-sized notch on a screen without one and fills Home with
/// sample music, a meeting and a battery, without starting the readers.
/// `NOOK_CLASSIC_MOTION=1` uses the motion from before build 58, for a side-by-side video.
enum Demo {
    private static let env = ProcessInfo.processInfo.environment
    static let on = env["NOOK_DEMO"] == "1"
    static let classicMotion = env["NOOK_CLASSIC_MOTION"] == "1"

    static func fillIn() {
        guard on else { return }
        NowPlaying.shared.preview()
        NextMeeting.shared.preview()
        BatteryMonitor.shared.preview(BatteryState(percent: 76, charging: false, onPower: false, minutesLeft: 312))
        FileTray.shared.preview()
        ClipboardHistory.shared.preview()
        NookNotes.shared.preview()
        SystemControls.shared.preview()
        // The status icons show in the open notch only with the menu bar hidden; draw them that way
        // without touching the build machine's real setting.
        if env["NOOK_DEMO_STATUS"] == "1" { NotchSettings.shared.previewMenuBarHidden(true) }
    }
}
