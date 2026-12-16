import SwiftUI

/// Today's focus: total time, each work part with what you did, and the
/// question after a work part ends (type it, or click the mic and say it).
struct FocusLogWidget: View {
    @ObservedObject var log = FocusLog.shared
    @ObservedObject var rounds = FocusRounds.shared
    @EnvironmentObject var dictator: Dictator
    @EnvironmentObject var notch: NotchSettings
    @State private var text = ""
    @FocusState private var typing: Bool

    var body: some View {
        NotchCard {
            VStack(alignment: .leading, spacing: 8) {
                WidgetHeader(icon: "brain.head.profile", text: "Focus log") {
                    Text(Self.duration(log.todayMinutes))
                        .font(.system(size: 12, weight: .semibold).monospacedDigit())
                        .foregroundColor(NotchStyle.secondary)
                }
                if log.pending != nil { question } else { list }
            }
        }
    }

    private var question: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("What did you get done?").font(.system(size: 14, weight: .semibold)).tracking(-0.2)
            HStack(spacing: 6) {
                TextField("One line", text: $text)
                    .textFieldStyle(.plain)
                    .font(.system(size: 13))
                    .padding(.horizontal, 8)
                    .frame(height: 28)
                    .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(NotchStyle.row))
                    .focused($typing)
                    .onSubmit { save() }
                    .onChange(of: typing) { on in
                        if on {
                            NookField.focus("focuslog") { said in text = NookField.join(text, said) }
                        } else {
                            NookField.blur("focuslog")
                        }
                    }
                    .onDisappear { NookField.blur("focuslog") }
                Button {
                    dictator.toggleIntoWindow { said in text = text.isEmpty ? said : text + " " + said }
                } label: {
                    Image(systemName: dictator.phase.isRecording ? "stop.fill" : "mic.fill")
                        .font(.system(size: 12, weight: .semibold))
                        .frame(width: 28, height: 28)
                        .background(Circle().fill(dictator.phase.isRecording ? Color.red.opacity(0.8) : NotchStyle.row))
                }
                .buttonStyle(.plain)
                .help("Say it instead")
            }
            HStack {
                Button("Skip") { log.skip(); text = "" }
                    .buttonStyle(.plain).font(.system(size: 12, weight: .semibold)).foregroundColor(NotchStyle.secondary)
                Spacer()
                Button("Save") { save() }
                    .buttonStyle(.borderedProminent).controlSize(.small).tint(notch.accent.color)
            }
        }
        .onAppear { typing = true }
    }

    private var list: some View {
        VStack(alignment: .leading, spacing: 4) {
            if rounds.inSession {
                Text("Round \(rounds.round) of \(max(1, Features.settings.focusRounds))")
                    .font(.system(size: 12, weight: .semibold)).foregroundColor(notch.accent.color)
            }
            if log.today.isEmpty {
                Spacer(minLength: 0)
                Text("No focus yet today").font(.system(size: 14, weight: .semibold))
                Text("Start one from the Timer widget.").font(.system(size: 12)).foregroundColor(NotchStyle.secondary)
                Spacer(minLength: 0)
            } else {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 4) {
                        ForEach(log.today.reversed()) { e in
                            HStack(alignment: .firstTextBaseline, spacing: 6) {
                                Text(DateFormatter.localizedString(from: e.end, dateStyle: .none, timeStyle: .short))
                                    .font(.system(size: 11, weight: .semibold).monospacedDigit())
                                    .foregroundColor(NotchStyle.secondary)
                                Text(e.text ?? "\(e.minutes) min").font(.system(size: 12)).lineLimit(1)
                            }
                        }
                    }
                }
            }
        }
    }

    private func save() {
        log.answer(text)
        text = ""
    }

    static func duration(_ minutes: Int) -> String {
        minutes < 60 ? "\(minutes) min" : "\(minutes / 60) h \(minutes % 60) min"
    }
}
