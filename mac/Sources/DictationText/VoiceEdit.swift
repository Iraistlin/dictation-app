import Foundation

/// Voice edits on selected text: with text selected in another app, saying
/// "make this friendlier" rewrites the selection instead of typing the words.
///
/// Selecting a word and dictating its replacement is also normal dictation, so
/// only clear edit requests count: a verb that only edits ("rewrite",
/// "translate", "shorten"), an editing verb aimed at the text ("make it",
/// "turn this into", "fix that"), or a short "more formal" / "less wordy".
public enum VoiceEdit {
    /// Verbs that are edit requests on their own.
    static let editVerbs: Set<String> = [
        "rewrite", "reword", "rephrase", "paraphrase", "translate", "shorten", "summarize", "summarise",
        "expand", "lengthen", "simplify", "proofread", "condense", "polish", "tidy", "soften",
    ]
    /// Verbs that edit only when aimed at the text ("make it ...", "fix this").
    static let aimedVerbs: Set<String> = [
        "make", "turn", "change", "fix", "put", "convert", "format", "clean", "correct", "write",
        "remove", "delete", "add", "use", "split", "redo", "edit", "improve", "tighten", "trim",
    ]
    static let textWords: Set<String> = ["it", "this", "that", "these", "those", "them", "everything", "all"]
    static let openers: [[String]] = [
        ["um"], ["uh"], ["okay"], ["ok"], ["so"], ["hey"], ["please"], ["can", "you"], ["could", "you"],
        ["would", "you"], ["will", "you"], ["i", "want", "you", "to"], ["go", "ahead", "and"], ["now"],
    ]

    /// True when `spoken` (what was said, after cleanup) is a request to edit
    /// the selected text rather than words to type over it.
    public static func isRequest(_ spoken: String) -> Bool {
        var w = words(spoken)
        guard !w.isEmpty, w.count <= 25 else { return false }
        var trimmed = true
        while trimmed {
            trimmed = false
            for o in openers where w.count > o.count && Array(w.prefix(o.count)) == o {
                w.removeFirst(o.count)
                trimmed = true
            }
        }
        guard let first = w.first else { return false }
        if editVerbs.contains(first) { return true }
        if (first == "more" || first == "less") && w.count >= 2 && w.count <= 4 { return true }
        if aimedVerbs.contains(first) {
            // "clean up this", "make the tone ...", "fix the grammar", "add a line to it".
            var rest = Array(w.dropFirst())
            if rest.first == "up" { rest.removeFirst() }
            if let r = rest.first, textWords.contains(r) { return true }
            if rest.count >= 2, rest[0] == "the",
               ["text", "selection", "tone", "grammar", "spelling", "wording", "paragraph", "sentence",
                "email", "message", "list", "formatting", "punctuation"].contains(rest[1]) { return true }
            let joined = " " + rest.joined(separator: " ") + " "
            let aimed = textWords.contains { t in
                ["to", "from", "in", "into", "of"].contains { joined.contains(" \($0) \(t) ") }
            }
            if aimed { return true }
        }
        return false
    }

    /// Tokens room for the edited text: enough for a longer version of the selection.
    public static func tokenBudget(for selection: String) -> Int {
        min(1500, max(200, selection.count / 2 + 150))
    }

    static func words(_ s: String) -> [String] {
        s.lowercased()
            .replacingOccurrences(of: "\u{2019}", with: "'")
            .split(whereSeparator: { !($0.isLetter || $0.isNumber || $0 == "'") })
            .map(String.init)
    }
}
