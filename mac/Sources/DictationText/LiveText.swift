import Foundation

/// What the pill shows while you talk: the last few words, on one line.
public enum LiveText {
    public static func tail(_ text: String, words n: Int) -> String {
        let w = text.split(whereSeparator: { $0.isWhitespace })
        guard !w.isEmpty else { return "" }
        if w.count <= n { return w.joined(separator: " ") }
        return "\u{2026}" + w.suffix(n).joined(separator: " ")
    }
}
