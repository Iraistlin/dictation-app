import AppKit
import SwiftUI

/// What the floating pill shows.
final class PillModel: ObservableObject {
    enum Phase: Equatable {
        case hidden
        case listening(handsFree: Bool)
        case working
        case message(String, isError: Bool)
    }
    @Published var phase: Phase = .hidden
    @Published var level: Float = 0
    @Published var levels: [Float] = Array(repeating: 0, count: 18)
    @Published var micName = ""
    @Published var hotkeyName = "Right Option"

    func push(_ level: Float) {
        self.level = level
        levels.removeFirst()
        levels.append(level)
    }

    func resetLevels() {
        level = 0
        levels = Array(repeating: 0, count: levels.count)
    }
}

struct PillView: View {
    @ObservedObject var model: PillModel

    var body: some View {
        HStack(spacing: 10) {
            switch model.phase {
            case .hidden:
                EmptyView()
            case .listening(let handsFree):
                Circle().fill(Color.red).frame(width: 8, height: 8)
                Bars(levels: model.levels)
                VStack(alignment: .leading, spacing: 1) {
                    Text(handsFree ? "Listening, tap \(model.hotkeyName) to finish" : "Listening")
                        .font(.system(size: 12, weight: .semibold))
                    Text(model.micName)
                        .font(.system(size: 10))
                        .foregroundColor(.white.opacity(0.65))
                        .lineLimit(1)
                }
            case .working:
                ProgressView().controlSize(.small).environment(\.colorScheme, .dark)
                Text("Writing").font(.system(size: 12, weight: .semibold))
            case .message(let text, let isError):
                Image(systemName: isError ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                    .foregroundColor(isError ? .yellow : .green)
                Text(text).font(.system(size: 12, weight: .medium)).lineLimit(2)
            }
        }
        .foregroundColor(.white)
        .padding(.horizontal, 14)
        .padding(.vertical, 9)
        .background(Capsule().fill(Color.black.opacity(0.82)))
        .overlay(Capsule().stroke(Color.white.opacity(0.12), lineWidth: 1))
        .fixedSize()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private struct Bars: View {
    let levels: [Float]
    var body: some View {
        HStack(alignment: .center, spacing: 2) {
            ForEach(levels.indices, id: \.self) { i in
                RoundedRectangle(cornerRadius: 1)
                    .fill(Color.white.opacity(0.9))
                    .frame(width: 2.5, height: 3 + CGFloat(levels[i]) * 17)
            }
        }
        .frame(height: 20)
        .animation(.linear(duration: 0.05), value: levels)
    }
}

/// A small window at the bottom of the screen that never takes focus,
/// so the app you're typing into stays in front.
final class PillPanel: NSPanel {
    let model = PillModel()
    private var hideWork: DispatchWorkItem?

    init() {
        super.init(contentRect: NSRect(x: 0, y: 0, width: 420, height: 60),
                   styleMask: [.borderless, .nonactivatingPanel],
                   backing: .buffered, defer: true)
        isFloatingPanel = true
        level = .statusBar
        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        ignoresMouseEvents = true
        hidesOnDeactivate = false
        collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        contentView = NSHostingView(rootView: PillView(model: model))
    }

    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }

    func show(_ phase: PillModel.Phase, autoHideAfter seconds: Double? = nil) {
        hideWork?.cancel()
        model.phase = phase
        if phase == .hidden {
            orderOut(nil)
            return
        }
        placeOnActiveScreen()
        orderFrontRegardless()
        if let s = seconds {
            let w = DispatchWorkItem { [weak self] in self?.show(.hidden) }
            hideWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + s, execute: w)
        }
    }

    private func placeOnActiveScreen() {
        let mouse = NSEvent.mouseLocation
        let screen = NSScreen.screens.first { NSMouseInRect(mouse, $0.frame, false) } ?? NSScreen.main
        guard let vf = screen?.visibleFrame else { return }
        let size = frame.size
        setFrameOrigin(NSPoint(x: vf.midX - size.width / 2, y: vf.minY + 40))
    }
}
