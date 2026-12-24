//
//  SnippetVariables.swift
//  Notch Apple
//
//  Placeholders in snippets: {date}, {time}, {datetime}, {weekday}, {year}, {clipboard} and {uuid} become today's
//  values when the snippet is pasted or expanded. Anything else in braces is left exactly as typed. The Windows app has
//  the same rule in services/snippetvars.js and the same test cases.
//

import AppKit
import Foundation

enum SnippetVariables {
    /// Replaces each {name} with `values[name]` (names are matched in lower case); unknown ones stay as they were.
    static func expand(_ text: String, values: [String: String]) -> String {
        guard text.contains("{"), let re = try? NSRegularExpression(pattern: #"\{([A-Za-z]+)\}"#) else { return text }
        var out = "", last = text.startIndex
        for m in re.matches(in: text, range: NSRange(text.startIndex..., in: text)) {
            guard let whole = Range(m.range, in: text), let name = Range(m.range(at: 1), in: text) else { continue }
            out += text[last..<whole.lowerBound]
            out += values[text[name].lowercased()] ?? String(text[whole])
            last = whole.upperBound
        }
        return out + text[last...]
    }

    /// The values for right now. {clipboard} is read only if the snippet uses it.
    @MainActor
    static func values(for text: String, now: Date = Date()) -> [String: String] {
        var v = [
            "date": now.formatted(date: .abbreviated, time: .omitted),
            "time": now.formatted(date: .omitted, time: .shortened),
            "datetime": now.formatted(date: .abbreviated, time: .shortened),
            "weekday": now.formatted(.dateTime.weekday(.wide)),
            "year": now.formatted(.dateTime.year()),
            "uuid": UUID().uuidString.lowercased(),
        ]
        if text.lowercased().contains("{clipboard}") { v["clipboard"] = NSPasteboard.general.string(forType: .string) ?? "" }
        return v
    }

    @MainActor
    static func render(_ text: String) -> String { expand(text, values: values(for: text)) }
}

/// Finding snippets, and keeping abbreviations from getting in each other's way. Windows has the same search.
/// `{cursor}` marks where the typing cursor should end up after a paste.
enum SnippetCursor {
    /// The text without its `{cursor}` marks, and how many characters to step left to reach the first one. Each part is
    /// filled in on its own, so a `{cursor}` that came from the clipboard is left as it is.
    static func place(_ template: String, render: (String) -> String) -> (text: String, back: Int) {
        guard let mark = template.range(of: "{cursor}", options: .caseInsensitive) else { return (render(template), 0) }
        let before = render(String(template[..<mark.lowerBound]))
        let after = render(String(template[mark.upperBound...]).replacingOccurrences(of: "{cursor}", with: "", options: .caseInsensitive))
        return (before + after, after.count)
    }
}

/// Warns before a secret is saved as a snippet: snippets are kept unencrypted.
enum SnippetSafety {
    static func warning(_ text: String) -> String? {
        let secrets = ["-----BEGIN [A-Z ]*PRIVATE KEY-----", #"\b(sk[-_](?=[-_A-Za-z]*[0-9])|ghp_|github_pat_|AKIA)[-_A-Za-z0-9]{16,}"#,
                       #"(?i)\b(password|passwd|pin)\s*[:=]\s*\S+"#]
        if secrets.contains(where: { text.range(of: $0, options: .regularExpression) != nil }) || hasCardNumber(text) {
            return "This looks like a password, key or card number. Snippets are saved unencrypted."
        }
        return nil
    }

    /// 13 to 19 digits, spaced or dashed, that pass the Luhn check.
    private static func hasCardNumber(_ text: String) -> Bool {
        var rest = text[...]
        while let r = rest.range(of: #"\d(?:[ -]?\d){12,18}"#, options: .regularExpression) {
            let digits = rest[r].compactMap(\.wholeNumberValue)
            let sum = digits.reversed().enumerated().reduce(0) { $0 + ($1.offset % 2 == 1 ? ($1.element * 2) / 10 + ($1.element * 2) % 10 : $1.element) }
            if sum % 10 == 0 { return true }
            rest = rest[r.upperBound...]
        }
        return false
    }
}

enum SnippetMatch {
    /// How well a snippet matches, lower is better, nil for not at all. Skipped letters count in the name only.
    static func rank(_ query: String, title: String, text: String) -> Int? {
        let q = query.lowercased()
        if q.isEmpty || title.lowercased().contains(q) { return 0 }
        if text.lowercased().contains(q) { return 1 }
        var rest = Substring(title.lowercased())
        for c in q where c != " " {
            guard let i = rest.firstIndex(of: c) else { return nil }
            rest = rest[rest.index(after: i)...]
        }
        return 2
    }

    /// The abbreviation just typed. The longest wins, so ";mysig" is not mistaken for "sig".
    static func abbreviation(endingIn typed: String, among all: [String]) -> String? {
        all.filter { !$0.isEmpty && typed.hasSuffix($0) }.max { $0.count < $1.count }
    }

    enum Clash: Equatable {
        case same(String)
        /// This one is finished first while typing, so the new one never fires.
        case blockedBy(String)
        /// The new one is finished first, so this one never fires.
        case blocks(String)
    }

    static func clash(_ new: String, with others: [String]) -> Clash? {
        guard !new.isEmpty else { return nil }
        for other in others where !other.isEmpty {
            if other == new { return .same(other) }
            if new.dropLast().contains(other) { return .blockedBy(other) }
            if other.dropLast().contains(new) { return .blocks(other) }
        }
        return nil
    }
}
