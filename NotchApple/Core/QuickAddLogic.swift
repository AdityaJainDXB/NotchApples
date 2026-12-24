//
//  QuickAddLogic.swift
//  Notch Apple
//
//  Repeats for Quick Add: "every Monday", "every 2nd Tuesday", "every other week", "every 3 days". NSDataDetector
//  reads the date and time but silently drops these, so they are taken out of the text first. The Windows app has
//  the same rules in services/quickaddlogic.js and the same test cases.
//

import Foundation

enum QuickAddLogic {
    struct Repeat: Equatable {
        enum Unit: String { case day, week, month, year }
        var unit: Unit
        var interval = 1
        /// Calendar weekday numbers, 1 = Sunday. Empty means "the same day as the first one".
        var weekdays: [Int] = []
        /// With one weekday and a monthly unit: the 1st to 4th of that weekday in the month, or -1 for the last.
        var nth: Int?

        var summary: String {
            let names = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
            if let nth, let day = weekdays.first {
                let which = [1: "first", 2: "second", 3: "third", 4: "fourth", -1: "last"][nth] ?? "\(nth)th"
                return "Repeats monthly on the \(which) \(names[day - 1])"
            }
            if interval == 1 && weekdays == [2, 3, 4, 5, 6] { return "Repeats every weekday" }
            let every = interval == 1 ? "every \(unit.rawValue)" : (interval == 2 ? "every other \(unit.rawValue)" : "every \(interval) \(unit.rawValue)s")
            guard let last = weekdays.last else { return "Repeats \(every)" }
            let head = weekdays.dropLast().map { names[$0 - 1] }.joined(separator: ", ")
            let list = head.isEmpty ? names[last - 1] : "\(head) and \(names[last - 1])"
            return interval == 1 ? "Repeats every \(list)" : "Repeats every other \(list)"
        }
    }

    private static let weekday = #"(sun(?:day)?|mon(?:day)?|tue(?:s|sday)?|wed(?:nesday)?|thu(?:rsday|rs|r)?|fri(?:day)?|sat(?:urday)?)s?"#
    private static let ordinals = ["1st": 1, "first": 1, "2nd": 2, "second": 2, "3rd": 3, "third": 3, "4th": 4, "fourth": 4, "last": -1]

    /// Finds a repeat phrase and returns it with the text that is left. Only "every …" counts, so a title such as
    /// "Daily standup" keeps its name.
    static func repetition(in text: String) -> (rule: Repeat, rest: String)? {
        func match(_ pattern: String) -> [String]? {
            guard let re = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive),
                  let m = re.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)) else { return nil }
            return (0..<m.numberOfRanges).map { i in Range(m.range(at: i), in: text).map { String(text[$0]) } ?? "" }
        }
        func number(_ day: String) -> Int {
            (["sun", "mon", "tue", "wed", "thu", "fri", "sat"].firstIndex(of: String(day.lowercased().prefix(3))) ?? 0) + 1
        }
        func found(_ rule: Repeat, _ phrase: String) -> (rule: Repeat, rest: String) {
            let rest = text.replacingOccurrences(of: phrase, with: " ")
                .replacingOccurrences(of: #"\s{2,}"#, with: " ", options: .regularExpression)
                .trimmingCharacters(in: .whitespaces)
            return (rule, rest)
        }
        let which = "(1st|first|2nd|second|3rd|third|4th|fourth|last)"
        if let g = match(#"\bevery\s+"# + which + #"\s+"# + weekday + #"\b(?:\s+of\s+(?:the|each|every)\s+month)?"#) {
            return found(Repeat(unit: .month, weekdays: [number(g[2])], nth: ordinals[g[1].lowercased()]), g[0])
        }
        if let g = match(#"\bevery\s+weekday\b"#) { return found(Repeat(unit: .week, weekdays: [2, 3, 4, 5, 6]), g[0]) }
        if let g = match(#"\bevery\s+(?:(other)\s+|(\d{1,2})\s+)?(day|week|month|year)s?\b"#),
           let unit = Repeat.Unit(rawValue: g[3].lowercased()) {
            let n = g[1].isEmpty ? (Int(g[2]) ?? 1) : 2
            return found(Repeat(unit: unit, interval: max(1, n)), g[0])
        }
        // One day or a list of them: "every monday", "every mon, wed and fri".
        let list = weekday + #"\b(?:\s*(?:,\s*and\b|,|&|\band\b)\s*"# + weekday + #"\b)*"#
        if let g = match(#"\bevery\s+(other\s+)?"# + list), let re = try? NSRegularExpression(pattern: #"\b"# + weekday + #"\b"#, options: .caseInsensitive) {
            let phrase = g[0]
            let days = re.matches(in: phrase, range: NSRange(phrase.startIndex..., in: phrase))
                .compactMap { Range($0.range, in: phrase).map { number(String(phrase[$0])) } }
            // Monday first, so the summary reads in week order.
            return found(Repeat(unit: .week, interval: g[1].isEmpty ? 1 : 2, weekdays: Set(days).sorted { ($0 + 5) % 7 < ($1 + 5) % 7 }), phrase)
        }
        return nil
    }

    /// The first time the repeat happens, never before today. `date` is what the rest of the text said, or nil.
    static func first(of rule: Repeat, date: Date?, hasTime: Bool, now: Date, calendar: Calendar = .current) -> Date {
        let from = calendar.startOfDay(for: max(date ?? now, now))
        let clock = (hasTime ? date : nil).map { calendar.dateComponents([.hour, .minute], from: $0) }
        for offset in 0..<400 {
            guard let day = calendar.date(byAdding: .day, value: offset, to: from) else { continue }
            if !rule.weekdays.isEmpty && !rule.weekdays.contains(calendar.component(.weekday, from: day)) { continue }
            if let nth = rule.nth {
                let d = calendar.component(.day, from: day)
                let length = calendar.range(of: .day, in: .month, for: day)?.count ?? 31
                if nth == -1 ? d + 7 <= length : (d - 1) / 7 + 1 != nth { continue }
            }
            guard let clock else { return day }
            guard let at = calendar.date(bySettingHour: clock.hour ?? 0, minute: clock.minute ?? 0, second: 0, of: day) else { continue }
            if at >= now { return at }
        }
        return date ?? now
    }

    /// NSDataDetector takes "Dinner in 3 days" as one date and leaves no title. This is where "in 3 days" starts
    /// inside such a phrase, or nil when the whole phrase is the date.
    static func relativeStart(in phrase: String) -> String.Index? {
        guard let r = phrase.range(of: #"\bin\s+(an?|\d+)\s+(days?|weeks?|months?|years?)\b"#, options: [.regularExpression, .caseInsensitive]),
              r.lowerBound > phrase.startIndex else { return nil }
        let before = phrase[..<r.lowerBound].trimmingCharacters(in: .whitespaces).lowercased()
        return ["breakfast", "brunch", "lunch", "dinner", "supper"].contains(before) ? r.lowerBound : nil
    }
}
