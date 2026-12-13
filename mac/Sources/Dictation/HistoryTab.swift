import AVFoundation
import DictationText
import SwiftUI

struct HistoryTab: View {
    @EnvironmentObject var history: History
    @State private var copied: UUID?
    @State private var query = ""
    @State private var confirmClear = false

    private static let time: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .none
        f.timeStyle = .short
        return f
    }()

    private static let day: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "EEEE, MMM d"
        return f
    }()

    private var filtered: [HistoryEntry] { history.search(query) }

    /// Entries grouped by day, newest first.
    private var groups: [(String, [HistoryEntry])] {
        let cal = Calendar.current
        var out: [(String, [HistoryEntry])] = []
        for e in filtered {
            let label = cal.isDateInToday(e.date) ? "Today"
                : cal.isDateInYesterday(e.date) ? "Yesterday" : Self.day.string(from: e.date)
            if out.last?.0 == label { out[out.count - 1].1.append(e) } else { out.append((label, [e])) }
        }
        return out
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PageHeader("History", "Everything you've dictated, kept on this Mac only.") {
                if !history.entries.isEmpty {
                    Button("Clear History…") { confirmClear = true }
                }
            }

            if !history.entries.isEmpty {
                StatsRow(stats: history.stats)
                    .padding(.horizontal, 28)
                    .padding(.bottom, 12)
            }

            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass").foregroundColor(.secondary)
                TextField("Search", text: $query).textFieldStyle(.plain)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(RoundedRectangle(cornerRadius: 8).fill(Color.primary.opacity(0.06)))
            .padding(.horizontal, 28)
            .padding(.bottom, 10)

            if filtered.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: history.entries.isEmpty ? "waveform" : "magnifyingglass")
                        .font(.system(size: 28)).foregroundColor(.secondary)
                    Text(history.entries.isEmpty ? "Your dictations will show up here." : "No matches")
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8, pinnedViews: []) {
                        ForEach(groups, id: \.0) { group in
                            Text(group.0)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(.secondary)
                                .padding(.top, 10)
                                .padding(.leading, 4)
                            ForEach(group.1) { e in
                                HistoryRow(entry: e, copied: copied == e.id,
                                           time: Self.time.string(from: e.date),
                                           onCopy: {
                                               Inserter.setClipboard(e.text, transient: false)
                                               copied = e.id
                                           },
                                           onDelete: { history.remove(e.id) })
                            }
                        }
                    }
                    .padding(.horizontal, 28)
                    .padding(.bottom, 20)
                }
            }
        }
        .confirmationDialog("Delete all \(history.entries.count) dictations?", isPresented: $confirmClear) {
            Button("Delete All", role: .destructive) { history.clear() }
        } message: {
            Text("This can't be undone.")
        }
    }
}

private struct HistoryRow: View {
    let entry: HistoryEntry
    let copied: Bool
    let time: String
    let onCopy: () -> Void
    let onDelete: () -> Void
    @State private var hover = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(entry.text)
                .font(.system(size: 13.5))
                .lineSpacing(2)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
            HStack(spacing: 6) {
                Text(meta).font(.caption).foregroundColor(.secondary)
                Spacer()
                Button(action: onCopy) {
                    Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
                }
                .buttonStyle(.borderless)
                .font(.caption)
                Button(action: onDelete) { Image(systemName: "trash") }
                    .buttonStyle(.borderless)
                    .help("Delete")
            }
            .opacity(hover || copied ? 1 : 0.55)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(nsColor: .textBackgroundColor))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color(nsColor: .separatorColor), lineWidth: 0.5)
        )
        .onHover { hover = $0 }
    }

    private var meta: String {
        let words = entry.text.split(whereSeparator: { $0.isWhitespace }).count
        var parts = [time]
        if let app = entry.appName { parts.append(app) }
        parts.append(words == 1 ? "1 word" : "\(words) words")
        return parts.joined(separator: " · ")
    }
}

/// Four numbers about your dictation, over the whole history.
private struct StatsRow: View {
    let stats: HistoryTools.Stats

    var body: some View {
        HStack(spacing: 10) {
            tile("\(stats.words)", "words dictated")
            tile(stats.minutesSaved >= 60 ? String(format: "%.1f h", Double(stats.minutesSaved) / 60) : "\(stats.minutesSaved) min",
                 "saved vs typing")
            tile(stats.wordsPerMinute > 0 ? "\(stats.wordsPerMinute)" : "–", "words a minute")
            tile("\(stats.streakDays)", stats.streakDays == 1 ? "day in a row" : "days in a row")
        }
    }

    private func tile(_ value: String, _ label: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value).font(.system(size: 20, weight: .semibold).monospacedDigit())
            Text(label).font(.caption).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
        .background(RoundedRectangle(cornerRadius: 10).fill(Color.primary.opacity(0.05)))
    }
}
