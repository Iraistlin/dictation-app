import AppKit
import SwiftUI

/// The front app's menus, opened from the notch: its menu names as chips,
/// the chosen menu's items below, and a search across all of them.
struct MenusTab: View {
    @ObservedObject var model: NotchModel
    @ObservedObject var menus: MenuReader
    @FocusState private var searching: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            header
            switch menus.status {
            case .noAccess:
                notice("Turn on Accessibility for Dictation to see each app's menus here.",
                       button: "Open Accessibility Settings") { Permissions.openAccessibilitySettings() }
            case .noMenus:
                notice(menus.appName.isEmpty ? "No app is in front." : "\(menus.appName) doesn't share its menus.")
            case .loading:
                ProgressView().controlSize(.small).frame(maxWidth: .infinity, maxHeight: .infinity)
            case .ready:
                if menus.query.trimmingCharacters(in: .whitespaces).isEmpty {
                    NotchChips(items: menus.menus, title: { $0.title }, selected: menus.selected) { menus.open($0) }
                    itemList
                } else {
                    results
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 6)
        .padding(.bottom, 16)
    }

    private var header: some View {
        HStack(spacing: 10) {
            if let icon = menus.appIcon {
                Image(nsImage: icon).resizable().interpolation(.high).frame(width: 22, height: 22)
            }
            Text(menus.appName)
                .font(.system(size: 15, weight: .semibold))
                .tracking(-0.3)
                .lineLimit(1)
            Spacer(minLength: 12)
            searchField
        }
    }

    private var searchField: some View {
        HStack(spacing: 6) {
            Image(systemName: "magnifyingglass").font(.system(size: 11, weight: .semibold)).foregroundColor(NotchStyle.secondary)
            TextField("Search menus", text: $menus.query)
                .textFieldStyle(.plain)
                .font(.system(size: 12, weight: .medium))
                .focused($searching)
                .onSubmit { if let first = menus.results.first(where: { $0.enabled }) { model.press(first) } }
        }
        .padding(.horizontal, 10)
        .frame(width: 210, height: 28)
        .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(NotchStyle.row))
        .focusRing(searching, radius: 8)
    }

    @ViewBuilder private var itemList: some View {
        if let level = menus.stack.last {
            VStack(alignment: .leading, spacing: 4) {
                if menus.stack.count > 1 {
                    Button { menus.back() } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left").font(.system(size: 10, weight: .bold))
                            Text(menus.stack.map(\.title).joined(separator: " › "))
                                .font(.system(size: 12, weight: .semibold))
                                .lineLimit(1)
                        }
                        .foregroundColor(NotchStyle.secondary)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 10)
                }
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 1) {
                        ForEach(level.items) { item in
                            if item.isSeparator {
                                Rectangle().fill(Color.white.opacity(0.08)).frame(height: 1).padding(.vertical, 4).padding(.horizontal, 10)
                            } else {
                                MenuRow(item: item, showPath: false, checkColumn: level.items.contains(where: \.checked)) {
                                    model.press(item)
                                }
                            }
                        }
                    }
                }
            }
            .id(menus.stack.count)
            .transition(.asymmetric(insertion: .offset(x: 16).combined(with: .opacity), removal: .opacity))
            .animation(.easeOut(duration: 0.18), value: menus.stack.count)
        } else {
            Spacer()
        }
    }

    @ViewBuilder private var results: some View {
        if menus.results.isEmpty {
            notice("Nothing in \(menus.appName)'s menus matches “\(menus.query)”.")
        } else {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 1) {
                    ForEach(menus.results) { item in
                        MenuRow(item: item, showPath: true, checkColumn: menus.results.contains(where: \.checked)) { model.press(item) }
                    }
                }
            }
        }
    }

    private func notice(_ text: String, button: String? = nil, action: (() -> Void)? = nil) -> some View {
        VStack(spacing: 12) {
            Text(text)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(NotchStyle.secondary)
                .multilineTextAlignment(.center)
            if let button = button, let action = action {
                Button(button, action: action).buttonStyle(.borderedProminent).controlSize(.regular)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

/// One menu item: its name, its shortcut on the right, a chevron for a submenu.
private struct MenuRow: View {
    let item: MenuItem
    let showPath: Bool
    /// Room for a check mark, only in a list where something is checked,
    /// so titles line up with the menu chips above.
    var checkColumn = false
    let action: () -> Void
    @State private var over = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if checkColumn {
                    Image(systemName: "checkmark")
                        .font(.system(size: 10, weight: .bold))
                        .opacity(item.checked ? 1 : 0)
                        .frame(width: 12)
                }
                VStack(alignment: .leading, spacing: 1) {
                    Text(item.title)
                        .font(.system(size: 13, weight: .medium))
                        .lineLimit(1)
                    if showPath && !item.path.isEmpty {
                        Text(item.path.joined(separator: " › "))
                            .font(.system(size: 11, weight: .medium))
                            .foregroundColor(NotchStyle.secondary)
                            .lineLimit(1)
                    }
                }
                Spacer(minLength: 12)
                if !item.shortcut.isEmpty {
                    Text(item.shortcut)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(NotchStyle.secondary)
                }
                if item.hasSubmenu {
                    Image(systemName: "chevron.right").font(.system(size: 10, weight: .bold)).foregroundColor(NotchStyle.secondary)
                }
            }
            .padding(.horizontal, 10)
            .frame(height: showPath ? 38 : 28)
            .background(RoundedRectangle(cornerRadius: 7, style: .continuous).fill(over && item.enabled ? NotchStyle.rowHover : .clear))
            .opacity(item.enabled ? 1 : 0.45)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(!item.enabled)
        .onHover { over = $0 }
    }
}
