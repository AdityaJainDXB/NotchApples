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
