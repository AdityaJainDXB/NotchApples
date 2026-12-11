//
//  NotesSyncLogic.swift
//  Notch Apple
//
//  One file of the iCloud notes and to-do sync: whichever copy was changed last wins. The copy gets the source's
//  modification date, so the next check sees two equal copies and does nothing. (Before, every copy was dated "now",
//  so the two sides took turns copying each other every check, forever, and a stale copy could beat a newer edit.)
//

import Foundation

enum NotesSyncLogic {
    enum Direction: Equatable { case none, pulled, pushed }

    /// Tolerance for iCloud rounding the dates.
    static let slack: TimeInterval = 2

    static func sync(local: URL, cloud: URL, fm: FileManager = .default) -> Direction {
        let lm = modified(local, fm), cm = modified(cloud, fm)
        if cm > lm.addingTimeInterval(slack) { return copy(cloud, to: local, date: cm, fm) ? .pulled : .none }
        if lm > cm.addingTimeInterval(slack) { return copy(local, to: cloud, date: lm, fm) ? .pushed : .none }
        return .none
    }

    private static func modified(_ url: URL, _ fm: FileManager) -> Date {
        (try? fm.attributesOfItem(atPath: url.path)[.modificationDate] as? Date) ?? .distantPast
    }

    private static func copy(_ from: URL, to: URL, date: Date, _ fm: FileManager) -> Bool {
        guard let data = try? Data(contentsOf: from) else { return false }
        if let existing = try? Data(contentsOf: to), existing == data {          // same text: only the dates differ
            try? fm.setAttributes([.modificationDate: date], ofItemAtPath: to.path)
            return false
        }
        do {
            try data.write(to: to, options: .atomic)
            try fm.setAttributes([.modificationDate: date], ofItemAtPath: to.path)
            return true
        } catch { return false }
    }
}
