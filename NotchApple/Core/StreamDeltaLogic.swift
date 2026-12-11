import Foundation

/// Apple Intelligence streams whole snapshots of the reply, and the chat views append each piece they are given.
/// This works out the new piece so the reply is never repeated, even when the model rewrites an earlier part.
enum StreamDeltaLogic {
    /// `sent` is everything already handed to the chat; `full` is the newest snapshot. Counts scalars, not Characters,
    /// so a combining mark that arrives later is not lost. A snapshot that isn't longer than `sent` adds nothing.
    static func piece(sent: String, full: String) -> String {
        let done = sent.unicodeScalars.count
        let all = Array(full.unicodeScalars)
        guard all.count > done else { return "" }
        var out = String.UnicodeScalarView()
        out.append(contentsOf: all[done...])
        return String(out)
    }
}
