import XCTest
#if canImport(NotchApple)
@testable import NotchApple
#endif

final class NewYearTests: XCTestCase {
    private var calendar: Calendar { var c = Calendar(identifier: .gregorian); c.timeZone = TimeZone(identifier: "Asia/Dubai")!; return c }
    private func date(_ y: Int, _ m: Int, _ d: Int, _ h: Int = 12) -> Date { calendar.date(from: DateComponents(year: y, month: m, day: d, hour: h))! }

    func testPlaysOnceInTheFirstWeek() {
        XCTAssertEqual(NewYearLogic.due(now: date(2027, 1, 1, 0), celebrated: 0, calendar: calendar), 2027)
        XCTAssertEqual(NewYearLogic.due(now: date(2027, 1, 7, 23), celebrated: 2026, calendar: calendar), 2027)
        XCTAssertNil(NewYearLogic.due(now: date(2027, 1, 1), celebrated: 2027, calendar: calendar))
        XCTAssertNil(NewYearLogic.due(now: date(2027, 1, 8, 0), celebrated: 0, calendar: calendar))
        XCTAssertNil(NewYearLogic.due(now: date(2026, 12, 31, 23), celebrated: 0, calendar: calendar))
    }

    func testMidnightIsTheUsersOwnMidnight() {
        let next = NewYearLogic.nextMidnight(after: date(2026, 12, 31, 23), calendar: calendar)
        XCTAssertEqual(next?.year, 2027)
        XCTAssertEqual(next.map { $0.at.timeIntervalSince(date(2026, 12, 31, 23)) }, 3600)
        XCTAssertEqual(NewYearLogic.nextMidnight(after: date(2027, 1, 1, 0), calendar: calendar)?.year, 2028)
    }
}
