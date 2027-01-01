//
//  NewYearLogic.swift
//  Notch Apple
//
//  When the New Year animation plays (the Windows twin is NotchWindows/src/js/services/newyear.js, same rules, same tests):
//  live at midnight if Notch Apple is running, otherwise the first time it starts or the Mac wakes from 1 to 7 January. Once a year.
//

import Foundation

enum NewYearLogic {
    /// Seconds from the start of the animation to its burst, which is the moment the year changes.
    static let boom: TimeInterval = 5.4
    static let length: TimeInterval = 15

    /// The year to celebrate now, or nil: 1 to 7 January, unless that year was already celebrated.
    static func due(now: Date, celebrated: Int, calendar: Calendar) -> Int? {
        let c = calendar.dateComponents([.year, .month, .day], from: now)
        guard let year = c.year, c.month == 1, let day = c.day, day <= 7, celebrated < year else { return nil }
        return year
    }

    /// The next midnight of 1 January and the year it starts.
    static func nextMidnight(after now: Date, calendar: Calendar) -> (at: Date, year: Int)? {
        let year = calendar.component(.year, from: now) + 1
        return calendar.date(from: DateComponents(year: year, month: 1, day: 1)).map { ($0, year) }
    }
}
