//
//  FlightLogicTests.swift
//  NotchAppleTests
//
//  Flight status from a FlightAware key. Same cases as NotchWindows/tests/flightlogic.test.mjs.
//

import XCTest

final class FlightLogicTests: XCTestCase {
    private let now = ISO8601DateFormatter().date(from: "2026-12-25T10:00:00Z")!

    private func flight(_ day: Int, _ more: [String: Any] = [:]) -> [String: Any] {
        let base: [String: Any] = [
            "scheduled_out": "2026-12-\(day)T10:30:00Z", "scheduled_in": "2026-12-\(day)T17:45:00Z", "cancelled": false, "diverted": false,
            "status": "Scheduled", "departure_delay": 0, "arrival_delay": 0,
            "origin": ["code_iata": "DXB", "timezone": "Asia/Dubai"], "destination": ["code_iata": "LHR", "timezone": "Europe/London"],
        ]
        return base.merging(more) { $1 }
    }
    private func flown(_ day: Int, _ out: String, _ back: String? = nil, _ more: [String: Any] = [:]) -> [String: Any] {
        var f = flight(day, more)
        f["actual_out"] = "2026-12-\(day)T\(out):00Z"
        f["actual_in"] = back.map { "2026-12-\(day)T\($0):00Z" }
        return f
    }
    private func say(_ f: [String: Any]) -> String { let w = FlightLogic.words(FlightLogic.info(f), now: now); return "\(w.head) | \(w.detail)" }
    private func picked(_ flights: [[String: Any]]) -> String? {
        FlightLogic.pick(flights, now: now).map { "\($0["scheduled_out"] as! String) \($0["actual_out"] as? String ?? "-")" }
    }

    func testPicksTheFlightThatMattersToday() {
        let yesterday = flown(24, "10:30", "17:40")
        XCTAssertEqual(picked([flight(26), flight(25), yesterday]), "2026-12-25T10:30:00Z -")
        XCTAssertEqual(picked([flight(26), flown(25, "07:00"), yesterday]), "2026-12-25T10:30:00Z 2026-12-25T07:00:00Z")
        XCTAssertEqual(picked([flight(26), flown(25, "02:00", "09:10"), yesterday]), "2026-12-25T10:30:00Z 2026-12-25T02:00:00Z")
        XCTAssertEqual(picked([flight(26), flown(25, "01:00", "07:00")]), "2026-12-26T10:30:00Z -")
        XCTAssertEqual(picked([yesterday]), "2026-12-24T10:30:00Z 2026-12-24T10:30:00Z")
        XCTAssertNil(picked([]))
        XCTAssertEqual(picked([flight(26), flown(22, "10:30")]), "2026-12-26T10:30:00Z -")
    }

    func testDepartureWords() {
        XCTAssertEqual(say(flight(25, ["gate_origin": "B12", "terminal_origin": "3"])), "On time | Terminal 3, Gate B12 · leaves 14:30")
        XCTAssertEqual(say(flight(25, ["departure_delay": 2100, "estimated_out": "2026-12-25T11:05:00Z", "gate_origin": "B12"])), "Late 35 min | Gate B12 · leaves 15:05")
        XCTAssertEqual(say(flight(25, ["departure_delay": 840])), "On time | Gate not announced · leaves 14:30")
        XCTAssertEqual(say(flight(27)), "On time | Gate not announced · leaves Sun 14:30")
        XCTAssertEqual(say(["scheduled_off": "2026-12-25T12:00:00Z", "origin": ["timezone": "UTC"], "destination": NSNull(), "departure_delay": NSNull()]),
                       "On time | Gate not announced · leaves 12:00")
    }

    func testArrivalWords() {
        XCTAssertEqual(say(flown(25, "07:00", nil, ["arrival_delay": 1200, "estimated_in": "2026-12-25T18:05:00Z", "gate_origin": "B12", "gate_destination": "C61"])),
                       "In the air, late 20 min | lands 18:05 · Gate C61")
        XCTAssertEqual(say(flown(25, "02:00", "09:10", ["terminal_destination": "5"])), "Landed | at 09:10 · Terminal 5")
    }

    func testCancelledOnlyWhenTheStatusSaysSo() {
        XCTAssertEqual(say(flight(25, ["cancelled": true, "status": "Cancelled"])), "Cancelled | DXB to LHR · was due to leave 14:30")
        XCTAssertEqual(FlightLogic.info(flight(25, ["cancelled": true, "status": "Result Unknown"])).state, .untracked)
        XCTAssertEqual(FlightLogic.info(flight(25, ["diverted": true])).state, .diverted)
    }

    func testShortWords() {
        let short = { (f: [String: Any]) in FlightLogic.short(FlightLogic.info(f)) }
        XCTAssertEqual(short(flight(25, ["gate_origin": "B12"])), "Gate B12")
        XCTAssertEqual(short(flight(25, ["gate_origin": "B12", "departure_delay": 1800])), "Late 30 min")
        XCTAssertEqual(short(flight(25, ["cancelled": true, "status": "Cancelled"])), "Cancelled")
        XCTAssertEqual(short(flight(25)), "On time")
    }

    func testHowOftenItLooks() {
        let minutes = { (f: [String: Any]?) in Int(FlightLogic.wait(f.map(FlightLogic.info), now: self.now) / 60) }
        XCTAssertEqual(minutes(flight(25)), 15)
        XCTAssertEqual(minutes(flight(26)), 360)
        XCTAssertEqual(minutes(flight(25, ["scheduled_out": "2026-12-25T18:00:00Z"])), 60)
        XCTAssertEqual(minutes(flown(25, "07:00")), 30)
        XCTAssertEqual(minutes(flown(25, "02:00", "09:10")), 360)
        XCTAssertEqual(minutes(nil), 360)
        XCTAssertTrue(Double(FlightLogic.dailyLookups) * 31 * 0.005 < 5)
    }
}
