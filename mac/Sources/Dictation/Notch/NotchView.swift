import AppKit
import SwiftUI

/// The notch: a black shape that hides behind the camera, grows ears beside it
/// while dictating, and opens downward into tabs.
struct NotchRoot: View {
    @ObservedObject var model: NotchModel
    @ObservedObject var pill: PillModel

    init(model: NotchModel) {
        self.model = model
        self.pill = model.pill
    }

    private var flare: CGFloat { model.isOpen ? 14 : 6 }
    private var radius: CGFloat {
        if model.isOpen { return 26 }
        if model.showsPeek { return 18 }
        if model.showsEars { return 12 }
        return model.geometry.hasNotch ? 10 : model.geometry.notch.height / 2
    }

    var body: some View {
        let s = model.size
        ZStack(alignment: .top) {
            Color.black
            Group {
                if model.isOpen {
                    OpenNotch(model: model)
                        .transition(.asymmetric(
                            insertion: .opacity.combined(with: .offset(y: -10)).animation(.easeOut(duration: 0.22).delay(0.06)),
                            removal: .opacity.animation(.easeIn(duration: 0.1))))
                } else {
                    ClosedNotch(model: model, pill: pill)
                        .transition(.opacity.animation(.easeOut(duration: 0.18)))
                }
            }
            .padding(.horizontal, flare)
            .compositingGroup()
        }
        .frame(width: s.width + 2 * flare, height: s.height)
        .clipShape(NotchShape(top: flare, bottom: radius))
        .contentShape(NotchShape(top: flare, bottom: radius))
        .onTapGesture { if !model.isOpen { model.open() } }
        .shadow(color: .black.opacity(model.isOpen ? 0.4 : 0), radius: 24, y: 12)
        .animation(.spring(response: 0.36, dampingFraction: 0.82), value: s)
        .animation(.spring(response: 0.36, dampingFraction: 0.82), value: model.isOpen)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .foregroundColor(.white)
        .environment(\.colorScheme, .dark)
    }
}

// MARK: Closed: ears beside the camera

private struct ClosedNotch: View {
    @ObservedObject var model: NotchModel
    @ObservedObject var pill: PillModel

    var body: some View {
        let n = model.geometry.notch
        VStack(spacing: 0) {
            if model.showsEars {
                HStack(spacing: 0) {
                    // Both ears hold their content against the outer edge, so every state starts in the same place.
                    leftEar.padding(.leading, 14).frame(width: NotchModel.ear, alignment: .leading)
                    Color.clear.frame(width: n.width)
                    rightEar.padding(.trailing, 14).frame(width: NotchModel.ear, alignment: .trailing)
                }
                .frame(height: n.height)
                .transition(.opacity)
            }
            if model.showsPeek {
                peek
                    .frame(height: NotchModel.peekLine)
                    .padding(.horizontal, 16)
                    .transition(.opacity.combined(with: .offset(y: -6)))
            }
        }
        .animation(.easeOut(duration: 0.18), value: model.showsPeek)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    @ViewBuilder private var leftEar: some View {
        if model.flash == .done {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(NotchStyle.green)
                .transition(.scale(scale: 0.6).combined(with: .opacity))
        } else {
            switch model.activity {
            case .listening:
                HStack(spacing: 6) {
                    PulsingDot()
                    TimelineView(.periodic(from: pill.startedAt, by: 1)) { ctx in
                        Text(PillView.clock(ctx.date.timeIntervalSince(pill.startedAt)))
                            .font(.system(size: 12, weight: .semibold).monospacedDigit())
                    }
                }
            case .working:
                ThinkingDots()
            case .message(_, let isError):
                Image(systemName: isError ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(isError ? NotchStyle.amber : NotchStyle.green)
            case .hidden:
                ClockLabel()
            }
        }
    }

    @ViewBuilder private var rightEar: some View {
        if model.flash == .done {
            Text("Pasted").font(.system(size: 12, weight: .semibold))
        } else {
            switch model.activity {
            case .listening:
                Waveform(levels: Array(pill.levels.suffix(13)), pushedAt: pill.pushedAt, interval: pill.interval)
            case .working:
                Text("Writing").font(.system(size: 12, weight: .semibold))
            case .message:
                EmptyView()
            case .hidden:
                BatteryLabel()
            }
        }
    }

    @ViewBuilder private var peek: some View {
        switch model.activity {
        case .message(let text, _):
            Text(text)
                .font(.system(size: 12, weight: .medium))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        case .listening(let handsFree):
            HStack(spacing: 8) {
                if pill.liveText.isEmpty {
                    Text(pill.micName.isEmpty ? "Listening" : "Listening on \(pill.micName)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(NotchStyle.secondary)
                        .lineLimit(1)
                } else {
                    Text(pill.liveText)
                        .font(.system(size: 12, weight: .medium))
                        .lineLimit(1)
                        .truncationMode(.head)
                }
                if handsFree {
                    KeyCap(label: PillView.keySymbol(pill.hotkeyName), dark: true)
                    Text("to finish").font(.system(size: 11, weight: .medium)).foregroundColor(NotchStyle.secondary)
                }
            }
        default:
            EmptyView()
        }
    }
}

/// The time, for when the menu bar is hidden.
private struct ClockLabel: View {
    var body: some View {
        TimelineView(.everyMinute) { ctx in
            Text(ctx.date, format: .dateTime.hour().minute())
                .font(.system(size: 12, weight: .semibold).monospacedDigit())
        }
    }
}

/// Battery level, checked once a minute while it's on show.
private struct BatteryLabel: View {
    var body: some View {
        TimelineView(.periodic(from: Date(), by: 60)) { _ in
            if let b = BatteryState.read() {
                HStack(spacing: 4) {
                    Text("\(b.percent)%").font(.system(size: 11, weight: .semibold).monospacedDigit())
                    Image(systemName: b.symbol)
                        .font(.system(size: 13))
                        .foregroundColor(b.percent <= 15 && !b.onPower ? NotchStyle.amber : .white)
                }
            }
        }
    }
}

// MARK: Open: tabs

private struct OpenNotch: View {
    @ObservedObject var model: NotchModel
    @EnvironmentObject var notchSettings: NotchSettings
    @Namespace private var tabSpace

    var body: some View {
        let n = model.geometry.notch
        VStack(spacing: 0) {
            // The strip beside the camera: tabs on the left, time and battery on the right.
            HStack(spacing: 0) {
                tabBar
                Spacer(minLength: n.width + 24)
                if notchSettings.menuBarHidden {
                    HStack(spacing: 12) { ClockLabel(); BatteryLabel() }
                }
            }
            .padding(.horizontal, 20)
            .frame(height: max(n.height, 30))

            Group {
                switch model.tab {
                case .menus: MenusTab(model: model, menus: model.menus)
                case .dictation: NotchDictationTab()
                case .settings: NotchSettingsTab()
                }
            }
            .id(model.tab)
            .transition(.asymmetric(insertion: .opacity.combined(with: .offset(y: 6)), removal: .opacity))
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .animation(.easeOut(duration: 0.2), value: model.tab)
    }

    private var tabBar: some View {
        HStack(spacing: 4) {
            ForEach(NotchModel.Tab.allCases) { t in
                let on = model.tab == t
                Button { model.select(t) } label: {
                    HStack(spacing: 6) {
                        Image(systemName: t.icon).font(.system(size: 12, weight: .semibold))
                        if on { Text(t.rawValue).font(.system(size: 12, weight: .semibold)).lineLimit(1).fixedSize() }
                    }
                    .padding(.horizontal, 10)
                    .frame(height: 24)
                    .foregroundColor(on ? .white : NotchStyle.secondary)
                    .background {
                        if on {
                            Capsule().fill(Color.white.opacity(0.14)).matchedGeometryEffect(id: "tab", in: tabSpace)
                        }
                    }
                    .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .help(t.rawValue)
                .hoverGrow(1.06)
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: model.tab)
    }
}

/// Colors used only inside the notch, where the background is always black.
enum NotchStyle {
    /// Secondary text on black: still easy to read (rule 13), never a faint grey.
    static let secondary = Color.white.opacity(0.62)
    static let row = Color.white.opacity(0.06)
    static let rowHover = Color.white.opacity(0.1)
    static let green = Color(red: 0.45, green: 0.85, blue: 0.6)
    static let amber = Color(red: 1, green: 0.78, blue: 0.35)
}

/// Small chips in a row that wraps, for sub-pages and menu names.
struct NotchChips<Item: Hashable>: View {
    let items: [Item]
    let title: (Item) -> String
    let selected: Item?
    let pick: (Item) -> Void

    var body: some View {
        FlowLayout(spacing: 6, lineSpacing: 6) {
            ForEach(items, id: \.self) { item in
                let on = item == selected
                Button { pick(item) } label: {
                    Text(title(item))
                        .font(.system(size: 12, weight: on ? .semibold : .medium))
                        .lineLimit(1)
                        .fixedSize()
                        .padding(.horizontal, 10)
                        .frame(height: 24)
                        .foregroundColor(on ? .black : .white)
                        .background(Capsule().fill(on ? Color.white : NotchStyle.row))
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .hoverGrow(1.05)
            }
        }
        .animation(.easeOut(duration: 0.15), value: selected)
    }
}
