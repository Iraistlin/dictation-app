import AppKit
import SwiftUI
import UniformTypeIdentifiers

/// Tray: files you keep handy (drag in, drag out, AirDrop), and what you copied.
struct TrayTab: View {
    @EnvironmentObject var notch: NotchSettings

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            FilesCard(tray: FileTray.shared)
            ClipboardOrSend()
                .frame(width: 292)
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}

// MARK: Files

struct FilesCard: View {
    @ObservedObject var tray: FileTray
    @ObservedObject var drop = DropSend.shared
    @EnvironmentObject var notch: NotchSettings
    @State private var targeted = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                if drop.dragging {
                    CardLabel(icon: "tray.and.arrow.down", text: "Drop here to keep it")
                } else {
                    CardLabel(icon: "doc.on.doc", text: tray.items.isEmpty ? "Files" : "Files · \(tray.items.count)")
                }
                Spacer()
                if !tray.items.isEmpty {
                    ControlButton(icon: "airplayaudio", size: 12, label: "Send all with AirDrop") {
                        tray.airDrop(tray.items.compactMap(tray.url))
                    }
                    ControlButton(icon: "xmark.circle", size: 12, label: "Clear the tray") { tray.clear() }
                }
            }
            if tray.items.isEmpty {
                dropHint
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(alignment: .top, spacing: 8) {
                        ForEach(tray.items) { item in
                            if let u = tray.url(item) { FileTile(url: u, tray: tray, item: item) }
                        }
                    }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(CardFill())
        .overlay(
            RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous)
                .strokeBorder(notch.accentColor.opacity(targeted ? 0.9 : 0), lineWidth: 1.5)
        )
        .onDrop(of: [UTType.fileURL], isTargeted: $targeted) { providers in
            for p in providers {
                _ = p.loadObject(ofClass: URL.self) { url, _ in
                    guard let u = url else { return }
                    DispatchQueue.main.async { tray.add([u]) }
                }
            }
            return true
        }
        .animation(.easeOut(duration: 0.15), value: targeted)
    }

    private var dropHint: some View {
        VStack(spacing: 8) {
            Image(systemName: "tray.and.arrow.down")
                .font(.nook(size: 24, weight: .medium))
                .foregroundColor(targeted ? notch.accentColor : NotchStyle.secondary)
            Text("Drop files here to keep them handy")
                .font(.nook(size: 14, weight: .semibold))
            Text("Drag one onto the closed notch and it opens here, with AirDrop, Messages and Mail beside it. Drag them out when you need them.")
                .font(.nook(size: 12))
                .foregroundColor(NotchStyle.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .strokeBorder(Color.white.opacity(0.14), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
        )
    }
}

/// One file: its icon and name. Drag it out, double-click to open, right-click for more.
private struct FileTile: View {
    let url: URL
    @ObservedObject var tray: FileTray
    let item: FileTray.Item
    @State private var hover = false

    var body: some View {
        VStack(spacing: 4) {
            Image(nsImage: NSWorkspace.shared.icon(forFile: url.path))
                .resizable()
                .interpolation(.high)
                .frame(width: 44, height: 44)
            Text(url.lastPathComponent)
                .font(.nook(size: 12, weight: .medium))
                .lineLimit(1)
                .truncationMode(.middle)
                .frame(width: 84)
        }
        .padding(8)
        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(hover ? NotchStyle.rowHover : .clear))
        .contentShape(Rectangle())
        .onHover { hover = $0 }
        .onDrag { NSItemProvider(contentsOf: url) ?? NSItemProvider() }
        .onTapGesture(count: 2) { NSWorkspace.shared.open(url) }
        .help(url.path)
        .contextMenu {
            Button("Open") { NSWorkspace.shared.open(url) }
            Button("Show in Finder") { NSWorkspace.shared.activateFileViewerSelecting([url]) }
            Button("Send with AirDrop") { tray.airDrop([url]) }
            Button("Send with Messages") { DropSend.shared.send([url], .messages) }
            Button("Send with Mail") { DropSend.shared.send([url], .mail) }
            Divider()
            Button("Remove from Tray") { tray.remove(item) }
        }
    }
}

// MARK: Clipboard

struct ClipboardCard: View {
    @ObservedObject var history: ClipboardHistory
    @EnvironmentObject var notch: NotchSettings
    @State private var copied: UUID?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                CardLabel(icon: "list.clipboard", text: "Clipboard")
                Spacer()
                if copied != nil {
                    Text("Copied").font(.nook(size: 12, weight: .semibold)).foregroundColor(NotchStyle.green)
                        .transition(.opacity)
                }
            }
            if !notch.clipboardOn {
                Spacer(minLength: 0)
                Text("History is off").font(.nook(size: 14, weight: .semibold))
                Button("Turn On") { notch.clipboardOn = true }.buttonStyle(.borderedProminent).controlSize(.small)
                Spacer(minLength: 0)
            } else if history.clips.isEmpty {
                Spacer(minLength: 0)
                Text("Nothing copied yet").font(.nook(size: 14, weight: .semibold))
                Text("Text you copy shows here. Click it to copy it again.")
                    .font(.nook(size: 12)).foregroundColor(NotchStyle.secondary)
                Spacer(minLength: 0)
            } else {
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(spacing: 2) {
                        ForEach(history.clips) { clip in row(clip) }
                    }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(CardFill())
        .animation(.easeOut(duration: 0.15), value: copied)
    }

    private func row(_ clip: ClipboardHistory.Clip) -> some View {
        ClipRow(clip: clip, copied: copied == clip.id) {
            history.copy(clip)
            copied = clip.id
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { if copied == clip.id { copied = nil } }
        } remove: {
            history.remove(clip)
        }
    }
}

private struct ClipRow: View {
    let clip: ClipboardHistory.Clip
    let copied: Bool
    let copy: () -> Void
    let remove: () -> Void
    @State private var hover = false

    var body: some View {
        Button(action: copy) {
            HStack(spacing: 8) {
                Text(clip.text.replacingOccurrences(of: "\n", with: " "))
                    .font(.nook(size: 12, weight: .medium))
                    .lineLimit(1)
                    .truncationMode(.tail)
                Spacer(minLength: 4)
                if hover {
                    Image(systemName: copied ? "checkmark" : "doc.on.doc")
                        .font(.nook(size: 11, weight: .semibold))
                        .foregroundColor(NotchStyle.secondary)
                }
            }
            .padding(.horizontal, 8)
            .frame(height: 28)
            .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(hover ? NotchStyle.rowHover : .clear))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { hover = $0 }
        .help(String(clip.text.prefix(400)))
        .contextMenu {
            Button("Copy", action: copy)
            Button("Delete", role: .destructive, action: remove)
        }
    }
}
