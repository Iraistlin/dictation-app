// A stand-in music app for CI, which has no Spotify or Music library.
// It plays silence and tells macOS a new song (with a 600 px cover) is
// playing every second, flipping play and pause in between, so Nook's
// music reader sees a steady stream of media events.
// Usage: fakeplayer EVENTS
import AppKit
import AVFoundation
import MediaPlayer

let count = CommandLine.arguments.count > 1 ? Int(CommandLine.arguments[1]) ?? 100 : 100

let engine = AVAudioEngine()
let source = AVAudioSourceNode { _, _, _, _ in noErr } // silence
engine.attach(source)
engine.connect(source, to: engine.mainMixerNode, format: nil)
try? engine.start()

let center = MPRemoteCommandCenter.shared()
center.playCommand.addTarget { _ in .success }
center.pauseCommand.addTarget { _ in .success }
center.togglePlayPauseCommand.addTarget { _ in .success }
center.nextTrackCommand.addTarget { _ in .success }

func cover(_ n: Int) -> NSImage {
    let size = NSSize(width: 600, height: 600)
    return NSImage(size: size, flipped: false) { r in
        let hue = CGFloat(n % 36) / 36
        NSGradient(colors: [NSColor(hue: hue, saturation: 0.7, brightness: 0.9, alpha: 1),
                            NSColor(hue: 1 - hue, saturation: 0.6, brightness: 0.4, alpha: 1)])?.draw(in: r, angle: -60)
        return true
    }
}

let info = MPNowPlayingInfoCenter.default()
for i in 0..<count {
    let art = cover(i)
    info.nowPlayingInfo = [
        MPMediaItemPropertyTitle: "Test song \(i)",
        MPMediaItemPropertyArtist: "Nook CI",
        MPMediaItemPropertyAlbumTitle: "Memory check",
        MPMediaItemPropertyPlaybackDuration: 200.0,
        MPNowPlayingInfoPropertyElapsedPlaybackTime: Double(i % 200),
        MPNowPlayingInfoPropertyPlaybackRate: i % 2 == 0 ? 1.0 : 0.0,
        MPMediaItemPropertyArtwork: MPMediaItemArtwork(boundsSize: art.size) { _ in art },
    ]
    info.playbackState = i % 2 == 0 ? .playing : .paused
    RunLoop.current.run(until: Date().addingTimeInterval(1))
    if i % 50 == 0 { print("fakeplayer: event \(i)") }
}
print("fakeplayer: done, \(count) events")
