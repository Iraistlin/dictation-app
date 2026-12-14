import AVFoundation
import DictationText
import SwiftUI

/// Shows only what's still missing: the model, the mic permission, Accessibility.
struct SetupCard: View {
    @EnvironmentObject var settings: AppSettings
    @EnvironmentObject var model: ModelStore
    @State private var mic = Permissions.micStatus
    @State private var trusted = Inserter.hasAccessibility
    @State private var timeLeft = TimeLeft()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    /// For pictures of the app: leaves the card out.
    static var hideForPreview = false

    /// In the notch, where room is short: only the steps still to do, closer together.
    var compact = false

    var allSet: Bool { Self.hideForPreview || (model.state == .ready && mic == .authorized && trusted) }

    private var doneCount: Int { [model.state == .ready, mic == .authorized, trusted].filter { $0 }.count }

    var body: some View {
        Group {
            if !allSet {
                VStack(alignment: .leading, spacing: compact ? 8 : 12) {
                    HStack {
                        Text("Finish setting up").font(.headline)
                        Spacer()
                        Text("\(doneCount) of 3 done").font(.caption).foregroundColor(.secondary)
                    }
                    if !(compact && model.state == .ready) {
                    StepRow(done: model.state == .ready,
                            title: "Download the speech model",
                            detail: modelDetail,
                            progress: downloadFraction) {
                        switch model.state {
                        case .downloading: Button("Cancel") { model.cancel() }
                        case .ready: EmptyView()
                        default: Button("Download") { model.download() }.keyboardShortcut(.defaultAction)
                        }
                    }
                    }
                    if !(compact && mic == .authorized) {
                    Divider()
                    StepRow(done: mic == .authorized,
                            title: "Allow the microphone",
                            detail: "So it can hear you. Recordings stay on this Mac.") {
                        if mic == .notDetermined {
                            Button("Allow") { Permissions.requestMic { _ in mic = Permissions.micStatus } }
                        } else if mic != .authorized {
                            Button("Open Settings") { Permissions.openMicSettings() }
                        }
                    }
                    }
                    if !(compact && trusted) {
                    Divider()
                    StepRow(done: trusted,
                            title: "Turn on Accessibility for Nook",
                            detail: "So it can see the \(settings.hotkey.shortLabel) key and paste into other apps.") {
                        if !trusted { Button("Open Settings") { Permissions.openAccessibilitySettings() } }
                    }
                    }
                }
                .padding(compact ? 12 : 16)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color.accentColor.opacity(0.08))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous).strokeBorder(Color.accentColor.opacity(0.25), lineWidth: 0.5)
                )
                .padding(.horizontal, DS.page)
                .padding(.top, compact ? 8 : 20)
            }
        }
        .onReceive(timer) { _ in
            mic = Permissions.micStatus
            trusted = Inserter.hasAccessibility
            if allSet && !settings.setupDone && !Self.hideForPreview { settings.setupDone = true }
        }
    }

    private var downloadFraction: Double? {
        if case .downloading(let done, let total) = model.state, total > 0 { return Double(done) / Double(total) }
        return nil
    }

    private var modelDetail: String {
        switch model.state {
        case .missing: return "Cohere Transcribe 2 Nano, about 500 MB. Once, then it works offline and your voice stays on this Mac."
        case .downloading(let done, let total):
            let d = ByteCountFormatter.string(fromByteCount: done, countStyle: .file)
            if total > 0 {
                let t = ByteCountFormatter.string(fromByteCount: total, countStyle: .file)
                return "Downloading \(d) of \(t)" + timeLeft.text(done: done, total: total)
            }
            return "Downloading \(d)"
        case .ready: return "Ready"
        case .failed(let why): return why
        }
    }
}

private struct StepRow<Trailing: View>: View {
    let done: Bool
    let title: String
    let detail: String
    var progress: Double? = nil
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: done ? "checkmark.circle.fill" : "circle")
                .foregroundColor(done ? .green : .secondary)
                .font(.system(size: 18))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).fontWeight(.medium).strikethrough(done, color: .secondary)
                    .foregroundColor(done ? .secondary : .primary)
                Text(detail).font(.caption).foregroundColor(.secondary)
                if let p = progress {
                    ProgressView(value: p).progressViewStyle(.linear).frame(maxWidth: 260)
                }
            }
            Spacer()
            trailing()
        }
    }
}
