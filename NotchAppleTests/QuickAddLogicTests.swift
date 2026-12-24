//
//  QuickAddLogicTests.swift
//  Repeats for Quick Add. The same cases as NotchWindows/tests/quickadd.test.mjs.
//

import XCTest

final class QuickAddLogicTests: XCTestCase {
    private let calendar: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "Asia/Dubai")!
        return c
    }()
    private func at(_ y: Int, _ m: Int, _ d: Int, _ h: Int = 0) -> Date {
        calendar.date(from: DateComponents(year: y, month: m, day: d, hour: h))!
    }
    private func rule(_ text: String) -> QuickAddLogic.Repeat { QuickAddLogic.repetition(in: text)!.rule }

    func testOnlyEveryCounts() {
        XCTAssertNil(QuickAddLogic.repetition(in: "Daily standup tomorrow")?.rest)
        XCTAssertNil(QuickAddLogic.repetition(in: "Lunch with everyone friday")?.rest)
        XCTAssertEqual(QuickAddLogic.repetition(in: "Gym every monday 7am")?.rest, "Gym 7am")
        XCTAssertEqual(QuickAddLogic.repetition(in: "Call every 2nd tuesday 4pm")?.rest, "Call 4pm")
    }

    func testRules() {
        XCTAssertEqual(rule("Call every 2nd tuesday").summary, "Repeats monthly on the second Tuesday")
        XCTAssertEqual(rule("Rent review every last friday of the month").summary, "Repeats monthly on the last Friday")
        XCTAssertEqual(rule("Bins every other thursday").summary, "Repeats every other Thursday")
        XCTAssertEqual(rule("Standup every weekday").summary, "Repeats every weekday")
        XCTAssertEqual(rule("Water plants every 3 days").summary, "Repeats every 3 days")
        XCTAssertEqual(rule("Review every other week").summary, "Repeats every other week")
    }

    func testSeveralDays() {
        XCTAssertEqual(QuickAddLogic.repetition(in: "Gym every monday and wednesday 7am")?.rest, "Gym 7am")
        XCTAssertEqual(rule("Gym every wed, mon & fri").summary, "Repeats every Monday, Wednesday and Friday")
        XCTAssertEqual(rule("x every tue and thu").weekdays, [3, 5])
        XCTAssertEqual(QuickAddLogic.repetition(in: "Roast every sunday, sunscreen after")?.rest, "Roast , sunscreen after")
    }

    func testFirstTimeKeepsTheNamedZone() {
        var newYork = calendar
        newYork.timeZone = TimeZone(identifier: "America/New_York")!
        let now = at(2026, 12, 22, 11)
        // "every monday 3pm EST": the detector hands over 3pm New York today.
        let detected = newYork.date(from: DateComponents(year: 2026, month: 12, day: 22, hour: 15))!
        let first = QuickAddLogic.first(of: rule("every monday"), date: detected, hasTime: true, now: now, calendar: newYork)
        XCTAssertEqual(first, newYork.date(from: DateComponents(year: 2026, month: 12, day: 28, hour: 15))!)
    }

    func testFirstTime() {
        let now = at(2026, 12, 22, 11)   // a Tuesday
        func first(_ text: String, _ date: Date?, _ hasTime: Bool) -> Date {
            QuickAddLogic.first(of: rule(text), date: date, hasTime: hasTime, now: now, calendar: calendar)
        }
        XCTAssertEqual(first("every monday", at(2026, 12, 22, 7), true), at(2026, 12, 28, 7))
        XCTAssertEqual(first("every day", at(2026, 12, 22, 9), true), at(2026, 12, 23, 9))
        XCTAssertEqual(first("every day", at(2026, 12, 22, 16), true), at(2026, 12, 22, 16))
        XCTAssertEqual(first("every 2nd tuesday", nil, false), at(2027, 1, 12))
        XCTAssertEqual(first("every last friday", nil, false), at(2026, 12, 25))
        XCTAssertEqual(first("every month", at(2027, 1, 1), false), at(2027, 1, 1))
    }

    func testDinnerInThreeDaysKeepsItsTitle() {
        let phrase = "Dinner in 3 days"
        XCTAssertEqual(QuickAddLogic.relativeStart(in: phrase).map { String(phrase[$0...]) }, "in 3 days")
        XCTAssertNil(QuickAddLogic.relativeStart(in: "in 2 weeks").map { String($0.utf16Offset(in: "in 2 weeks")) })
    }
}
