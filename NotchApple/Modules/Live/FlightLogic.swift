//
//  FlightLogic.swift
//  Notch Apple
//
//  Reads a flight from FlightAware's AeroAPI (gate, times, delay) for people who add their own key. No screens and
//  no network in here, so it can be tested; NotchWindows/src/js/services/flightlogic.js mirrors it.
//

import Foundation

struct FlightInfo: Equatable {
    enum State: Equatable { case scheduled, inAir, landed, cancelled, diverted, untracked }

    var state: State
    var from = "", to = ""
    var gate: String?, terminal: String?            // at the airport that matters now: departure, then arrival
    var departs: Date?, arrives: Date?              // the latest times known
    var late = 0                                    // minutes; negative is early
    var departZone: TimeZone?, arriveZone: TimeZone?

    /// Airlines count a flight as on time until it is 15 minutes late.
    var isLate: Bool { late >= 15 }
}

enum FlightLogic {
    /// A lookup costs half a cent and FlightAware gives $5 a month, so 30 a day can never go past it.
    static let dailyLookups = 30

    private static func date(_ f: [String: Any], _ keys: String...) -> Date? {
        for k in keys { if let s = f[k] as? String, let d = ISO8601DateFormatter().date(from: s) { return d } }
        return nil
    }

    private static func departure(_ f: [String: Any]) -> Date? {
        date(f, "actual_out", "actual_off", "estimated_out", "estimated_off", "scheduled_out", "scheduled_off")
    }
    private static func arrival(_ f: [String: Any]) -> Date? {
        date(f, "actual_in", "actual_on", "estimated_in", "estimated_on", "scheduled_in", "scheduled_on")
    }
    private static func left(_ f: [String: Any]) -> Bool { date(f, "actual_out", "actual_off") != nil }
    private static func landed(_ f: [String: Any]) -> Bool { date(f, "actual_in", "actual_on") != nil }
    private static func isCancelled(_ f: [String: Any]) -> Bool { f["cancelled"] as? Bool == true }

    /// One flight number covers a flight every day. The one that matters is the one flying now, then one that landed in
    /// the last two hours, then the next to leave, then the last to land.
    static func pick(_ flights: [[String: Any]], now: Date) -> [String: Any]? {
        let dated = flights.filter { departure($0) != nil }.sorted { departure($0)! < departure($1)! }
        if let f = dated.last(where: { left($0) && !landed($0) && !isCancelled($0) && now.timeIntervalSince(departure($0)!) < 24 * 3600 }) { return f }
        if let f = dated.last(where: { landed($0) && now.timeIntervalSince(arrival($0)!) < 2 * 3600 }) { return f }
        if let f = dated.first(where: { !left($0) && now.timeIntervalSince(departure($0)!) < 3 * 3600 }) { return f }
        return dated.last(where: landed)
    }

    static func info(_ f: [String: Any]) -> FlightInfo {
        let status = (f["status"] as? String ?? "").lowercased()
        // FlightAware's "cancelled" flag can also mean it stopped following the flight, so its status has to agree.
        let state: FlightInfo.State = isCancelled(f) ? (status.contains("cancel") ? .cancelled : .untracked)
            : f["diverted"] as? Bool == true ? .diverted : landed(f) ? .landed : left(f) ? .inAir : .scheduled
        let end = state == .inAir || state == .landed ? "destination" : "origin"
        let origin = f["origin"] as? [String: Any], destination = f["destination"] as? [String: Any]
        let text = { (v: Any?) in (v as? String).flatMap { $0.isEmpty ? nil : $0 } }
        let zone = { (a: [String: Any]?) in (a?["timezone"] as? String).flatMap(TimeZone.init(identifier:)) }
        let delay = f[end == "origin" ? "departure_delay" : "arrival_delay"] as? Int ?? 0
        return FlightInfo(state: state, from: text(origin?["code_iata"]) ?? "", to: text(destination?["code_iata"]) ?? "",
                          gate: text(f["gate_\(end)"]), terminal: text(f["terminal_\(end)"]),
                          departs: departure(f), arrives: arrival(f), late: Int((Double(delay) / 60).rounded()),
                          departZone: zone(origin), arriveZone: zone(destination))
    }

    /// How long a result stays good: often near departure, less in the air, rarely otherwise.
    static func wait(_ i: FlightInfo?, now: Date) -> TimeInterval {
        guard let i else { return 6 * 3600 }
        switch i.state {
        case .inAir, .diverted: return 30 * 60
        case .landed, .cancelled, .untracked: return 6 * 3600
        case .scheduled:
            let left = i.departs?.timeIntervalSince(now) ?? .infinity
            return left < 3 * 3600 ? 15 * 60 : left < 12 * 3600 ? 3600 : 6 * 3600
        }
    }

    /// "14:55", or "Sat 14:55" when it's most of a day away.
    static func clock(_ d: Date?, _ zone: TimeZone?, now: Date) -> String? {
        guard let d else { return nil }
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_GB"); f.timeZone = zone ?? .current
        f.dateFormat = abs(d.timeIntervalSince(now)) > 20 * 3600 ? "EEE HH:mm" : "HH:mm"
        return f.string(from: d)
    }

    static func place(_ i: FlightInfo) -> String? {
        let parts = [i.terminal.map { "Terminal \($0)" }, i.gate.map { "Gate \($0)" }].compactMap { $0 }
        return parts.isEmpty ? nil : parts.joined(separator: ", ")
    }

    /// The headline ("Late 35 min") and what goes under it ("Gate B12 · leaves 14:55"). Times are the airport's own.
    static func words(_ i: FlightInfo, now: Date) -> (head: String, detail: String) {
        let line = { (parts: [String?]) in parts.compactMap { $0 }.joined(separator: " · ") }
        let out = clock(i.departs, i.departZone, now: now), back = clock(i.arrives, i.arriveZone, now: now)
        let punctual = i.isLate ? "Late \(i.late) min" : "On time"
        let route = i.from.isEmpty || i.to.isEmpty ? nil : "\(i.from) to \(i.to)"
        switch i.state {
        case .scheduled:
            return (punctual, line([place(i) ?? "Gate not announced", out.map { "leaves \($0)" }]))
        case .inAir: return ("In the air, \(punctual.lowercased())", line([back.map { "lands \($0)" }, place(i)]))
        case .landed: return ("Landed", line([back.map { "at \($0)" }, place(i)]))
        case .cancelled: return ("Cancelled", line([route, out.map { "was due to leave \($0)" }]))
        case .diverted: return ("Diverted", line([route, "check with the airline"]))
        case .untracked: return ("Not tracked", "FlightAware has stopped following it. Check with the airline")
        }
    }

    /// The few words that fit beside the notch: what's wrong if something is, otherwise the gate.
    static func short(_ i: FlightInfo) -> String {
        switch i.state {
        case .cancelled: "Cancelled"
        case .diverted: "Diverted"
        default: i.isLate ? "Late \(i.late) min" : i.gate.map { "Gate \($0)" } ?? "On time"
        }
    }

    static func problem(_ status: Int) -> String {
        switch status {
        case 401, 403: "FlightAware didn't accept the key"
        case 429: "FlightAware's limit is reached. It will try again later"
        default: "Couldn't check with FlightAware"
        }
    }
}
