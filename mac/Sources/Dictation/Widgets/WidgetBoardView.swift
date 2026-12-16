import AppKit
import SwiftUI
import UniformTypeIdentifiers

/// A row of widgets that scrolls sideways when there are more than fit.
/// Right-click it (or use Settings) to add, remove and reorder widgets.
struct WidgetBoardView: View {
    @ObservedObject var board: WidgetBoard
    /// Widget sizes live here; watching it redraws the row when one changes.
    @ObservedObject private var features = FeatureSettings.shared
    let host: WidgetHost
    /// Closes whatever holds the board (the notch), for widgets that open a window.
    var close: () -> Void = {}
    /// Keeps the notch open while editing.
    var keepOpen: (Bool) -> Void = { _ in }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: host.gap) {
                    ForEach(board.kinds) { kind in
                        WidgetTile(board: board, kind: kind, host: host, close: close, edit: setEditing)
                    }
                    if board.kinds.isEmpty {
                        emptyBoard
                    } else if !board.editing && !board.available.isEmpty {
                        addButton
                    }
                }
                .padding(.horizontal, 20)
                // Room for the badges that sit on each card's top corners, which the row would clip.
                .padding(.top, board.editing ? 8 : 0)
                .frame(maxHeight: .infinity, alignment: .top)
                .animation(.spring(response: 0.32, dampingFraction: 0.86), value: board.kinds)
            }
            if board.editing {
                EditStrip(board: board) { setEditing(false) }
                    .padding(.horizontal, 20)
                    .transition(.opacity.combined(with: .offset(y: 6)))
            }
        }
        .contextMenu {
            Button(board.editing ? "Done editing" : "Edit widgets…") { setEditing(!board.editing) }
        }
        .animation(.easeOut(duration: 0.2), value: board.editing)
        .onDisappear { if board.editing { setEditing(false) } }
    }

    private func setEditing(_ on: Bool) {
        board.editing = on
        keepOpen(on)
    }

    /// A quiet plus at the end of the row, so the other widgets are one click away.
    private var addButton: some View {
        Button { setEditing(true) } label: {
            Image(systemName: "plus")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(NotchStyle.secondary)
                .frame(width: 36, height: 36)
                .background(Circle().fill(NotchStyle.row))
                .contentShape(Circle())
        }
        .buttonStyle(PressGrow())
        .hoverGrow(1.15)
        .help("Add widgets: \(board.available.count) more to pick from")
        .accessibilityLabel("Add widgets")
        .frame(maxHeight: .infinity)
    }

    private var emptyBoard: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                CardLabel(icon: "square.grid.2x2", text: "Widgets")
                Spacer(minLength: 0)
                Text("Add your first widget").font(.system(size: 15, weight: .semibold)).tracking(-0.3)
                Button("Add widgets") { setEditing(true) }
                    .buttonStyle(.borderedProminent).controlSize(.small)
            }
        }
        .frame(width: 220)
    }
}

/// One widget on the board. While editing it shows a remove button and can be dragged.
private struct WidgetTile: View {
    @ObservedObject var board: WidgetBoard
    let kind: WidgetKind
    let host: WidgetHost
    let close: () -> Void
    let edit: (Bool) -> Void

    var body: some View {
        WidgetView(kind: kind, host: host, close: close)
            .frame(width: host.width(kind))
            .frame(maxHeight: .infinity)
            .allowsHitTesting(!board.editing)
            .overlay {
                if board.editing {
                    // Catches the drag while the widget's own buttons are asleep.
                    RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous)
                        .fill(Color.white.opacity(0.001))
                        .overlay(
                            RoundedRectangle(cornerRadius: NotchStyle.cardRadius, style: .continuous)
                                .strokeBorder(Color.white.opacity(0.22), style: StrokeStyle(lineWidth: 1, dash: [4, 3]))
                        )
                }
            }
            // Both badges sit on the card's corners; the row makes room above the cards while editing.
            .overlay(alignment: .topTrailing) {
                if board.editing {
                    // Small, medium, large: one click steps to the next size.
                    let size = WidgetSize.of(kind)
                    Button { WidgetSize.set(size.next, for: kind) } label: {
                        Text(size.letter)
                            .font(.system(size: 11, weight: .bold))
                            .frame(width: 22, height: 22)
                            .background(Circle().fill(Color.white.opacity(0.18)))
                    }
                    .buttonStyle(.plain)
                    .help("\(kind.title): \(size.title). Click for \(size.next.title.lowercased()).")
                    .offset(x: 6, y: -6)
                    .transition(.scale(scale: 0.5).combined(with: .opacity))
                }
            }
            .overlay(alignment: .topLeading) {
                if board.editing {
                    Button { board.remove(kind) } label: {
                        Image(systemName: "minus.circle.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(Color.white, Color.red.opacity(0.9))
                            .font(.system(size: 18))
                    }
                    .buttonStyle(.plain)
                    .help("Remove \(kind.title)")
                    .offset(x: -6, y: -6)
                    .transition(.scale(scale: 0.5).combined(with: .opacity))
                }
            }
            .scaleEffect(board.editing ? 0.97 : 1)
            .animation(.spring(response: 0.32, dampingFraction: 0.86), value: host.width(kind))
            .onDrag {
                NSItemProvider(object: kind.rawValue as NSString)
            }
            .onDrop(of: [UTType.text], delegate: TileDrop(board: board, target: kind))
            .contextMenu {
                Button("Move left") { board.move(kind, by: -1) }
                Button("Move right") { board.move(kind, by: 1) }
                Divider()
                Button("Remove \(kind.title)") { board.remove(kind) }
                Button(board.editing ? "Done editing" : "Edit widgets…") { edit(!board.editing) }
            }
    }
}

/// Dropping one widget on another moves it there.
private struct TileDrop: DropDelegate {
    let board: WidgetBoard
    let target: WidgetKind

    func performDrop(info: DropInfo) -> Bool {
        guard let item = info.itemProviders(for: [UTType.text]).first else { return false }
        _ = item.loadObject(ofClass: NSString.self) { obj, _ in
            guard let raw = obj as? NSString, let kind = WidgetKind(rawValue: raw as String) else { return }
            DispatchQueue.main.async { board.move(kind, to: target) }
        }
        return true
    }
}

/// Widgets you can add, and Done.
private struct EditStrip: View {
    @ObservedObject var board: WidgetBoard
    let done: () -> Void

    var body: some View {
        HStack(spacing: 8) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    if board.available.isEmpty {
                        Text("Every widget is on the board.")
                            .font(.system(size: 12, weight: .medium)).foregroundColor(NotchStyle.secondary)
                    }
                    ForEach(board.available) { kind in
                        Button { board.add(kind) } label: {
                            Label(kind.title, systemImage: "plus")
                                .font(.system(size: 12, weight: .medium))
                                .padding(.horizontal, 10)
                                .frame(height: 26)
                                .background(Capsule().fill(NotchStyle.row))
                        }
                        .buttonStyle(.plain)
                        .help(kind.blurb)
                    }
                }
            }
            Button("Done", action: done)
                .buttonStyle(.borderedProminent)
                .controlSize(.small)
        }
        .frame(height: 28)
    }
}
