import Foundation

/// Names of files that older Dictation builds or downloads leave behind:
/// release zips, and copies of the app's models (whole or half downloaded).
/// The app itself is matched by bundle id, not here.
public enum StrayFiles {
    public enum Kind: Equatable {
        case releaseZip
        case model
    }

    private static let modelWords = ["cohere", "transcribe", "dictation-text", "minicpm"]
    private static let modelEndings = [".gguf", ".gguf.download", ".gguf.part", ".gguf.crdownload"]

    /// What a file in Downloads is, if it's one of ours.
    public static func kind(of name: String) -> Kind? {
        let lower = name.lowercased()
        if isReleaseZip(lower) { return .releaseZip }
        if modelEndings.contains(where: { lower.hasSuffix($0) }), modelWords.contains(where: { lower.contains($0) }) {
            return .model
        }
        return nil
    }

    /// Nook-mac-31.zip (Dictation-mac-31.zip before the rename), screens-mac-31.zip, and the browser's
    /// "Dictation-mac-31 (1).zip" for a second download.
    private static func isReleaseZip(_ lower: String) -> Bool {
        guard lower.hasSuffix(".zip") else { return false }
        for prefix in ["nook-mac-", "dictation-mac-", "screens-mac-"] where lower.hasPrefix(prefix) {
            var rest = lower.dropFirst(prefix.count).dropLast(4)
            let digits = rest.prefix { $0.isNumber }
            guard !digits.isEmpty else { return false }
            rest = rest.dropFirst(digits.count)
            if rest.isEmpty { return true }
            guard rest.hasPrefix(" ("), rest.hasSuffix(")") else { return false }
            let inner = rest.dropFirst(2).dropLast()
            return !inner.isEmpty && inner.allSatisfy { $0.isNumber }
        }
        return false
    }
}
