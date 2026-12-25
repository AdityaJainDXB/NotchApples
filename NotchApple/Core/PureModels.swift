//
//  PureModels.swift
//  Notch Apple
//
//  Plain data and parsing used by profiles, app rules and the plugin SDK,
//  kept free of UI so the tests can check them.
//

import Foundation

struct HomeWidget: Codable, Identifiable, Equatable {
    enum Kind: String, Codable, CaseIterable, Identifiable {
        case clock, weather, battery, nextEvent, nowPlaying, timer, todos, markets, plugin
        var id: String { rawValue }
        var title: String {
            switch self {
            case .clock: "Clock"
            case .weather: "Weather"
            case .battery: "Battery"
            case .nextEvent: "Next event"
            case .nowPlaying: "Now Playing"
            case .timer: "Timer"
            case .todos: "To-do"
            case .markets: "Markets"
            case .plugin: "Plugin"
            }
        }
        var symbol: String {
            switch self {
            case .clock: "clock"
            case .weather: "cloud.sun"
            case .battery: "battery.75percent"
            case .nextEvent: "calendar"
            case .nowPlaying: "music.note"
            case .timer: "timer"
            case .todos: "checklist"
            case .markets: "chart.line.uptrend.xyaxis"
            case .plugin: "puzzlepiece.extension"
            }
        }
    }
    enum Size: Int, Codable, CaseIterable { case small = 1, medium = 2, large = 4
        var title: String { self == .small ? "Small" : self == .medium ? "Medium" : "Large" }
    }

    var id = UUID()
    var kind: Kind
    var size: Size
    /// For plugin widgets: the plugin's file name.
    var plugin: String? = nil

    /// Three kinds at most, so Home can be read at a glance.
    static let maxKinds = 3

    /// Whether another widget of this kind fits. A second one of a kind that is already there is fine.
    static func fits(_ kind: Kind, with kinds: [Kind]) -> Bool {
        let used = Set(kinds)
        return used.contains(kind) || used.count < maxKinds
    }

    /// A profile's kinds laid out to fill whole rows: one across, two side by side, or two with one below.
    /// The ids follow the position, so SwiftUI keeps the cards between redraws.
    static func arrange(_ kinds: [Kind]) -> [HomeWidget] {
        let shown = kinds.prefix(maxKinds)
        return shown.enumerated().map { i, kind in
            HomeWidget(id: UUID(uuid: (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, UInt8(i))), kind: kind,
                       size: shown.count == 2 || (shown.count == 3 && i < 2) ? .medium : .large)
        }
    }
}

struct Profile: Codable, Identifiable, Equatable {
    var id = UUID()
    var name: String
    var hiddenTabs: Set<String> = []
    var theme: String? = nil
    /// Bundle IDs that switch to this profile when in front.
    var apps: [String] = []
    /// Minutes since midnight; both nil = no time rule.
    var from: Int? = nil
    var to: Int? = nil
    var days: Set<Int> = Set(1...7)
    /// What Home shows while this profile is on; nil = your own layout. Optional so older profiles still load.
    var widgets: [HomeWidget.Kind]? = nil

    func matchesTime(_ now: Date = .now) -> Bool {
        guard let from, let to else { return false }
        let cal = Calendar.current
        guard days.contains(cal.component(.weekday, from: now)) else { return false }
        let m = cal.component(.hour, from: now) * 60 + cal.component(.minute, from: now)
        return from <= to ? (m >= from && m < to) : (m >= from || m < to)   // overnight ranges
    }
}

struct AppRule: Codable, Identifiable, Equatable {
    enum Action: String, Codable, CaseIterable { case hideNotch, openTab
        var title: String { self == .hideNotch ? "Hide the notch" : "Use a tab" }
    }
    var id = UUID()
    var bundleID: String
    var appName: String
    var action: Action = .hideNotch
    var tab: String? = nil
}

enum PluginSDK {
    /// `text=42% symbol="hammer.fill"` → ["text": "42%", "symbol": "hammer.fill"]
    static func keyValues(_ s: String) -> [String: String] {
        var out: [String: String] = [:]
        let re = try? NSRegularExpression(pattern: #"(\w+)=(?:"([^"]*)"|(\S+))"#)
        for m in re?.matches(in: s, range: NSRange(s.startIndex..., in: s)) ?? [] {
            guard let k = Range(m.range(at: 1), in: s) else { continue }
            let v = Range(m.range(at: 2), in: s) ?? Range(m.range(at: 3), in: s)
            out[String(s[k])] = v.map { String(s[$0]) } ?? ""
        }
        return out
    }

}

// MARK: - Versions (update flow)

enum VersionMath {
    /// The dotted number inside a tag: "v1.14.3" and "1.14.3" both give "1.14.3"; "win-v2.0" gives "2.0".
    static func number(from tag: String) -> String? {
        guard let range = tag.range(of: "[0-9]+(\\.[0-9]+)*", options: .regularExpression) else { return nil }
        return String(tag[range])
    }

    /// Compares dotted versions numerically ("1.10.0" > "1.9.2").
    static func isNewer(_ a: String, than b: String) -> Bool {
        let x = a.split(separator: ".").map { Int($0) ?? 0 }, y = b.split(separator: ".").map { Int($0) ?? 0 }
        for i in 0..<max(x.count, y.count) {
            let l = i < x.count ? x[i] : 0, r = i < y.count ? y[i] : 0
            if l != r { return l > r }
        }
        return false
    }

    /// Whether a release should be offered: newer than what's installed, not skipped,
    /// and a pre-release only for people on the beta channel.
    static func shouldOffer(version: String, installed: String, skipped: String?, prerelease: Bool, beta: Bool) -> Bool {
        if prerelease && !beta { return false }
        guard isNewer(version, than: installed) else { return false }
        return version != skipped
    }
}

// MARK: - Widgets

/// Every tab in the notch is a widget: one protocol, one entitlement gate, one lifecycle.
/// `WidgetLifecycle` decides which widget is live; widgets start their work in `activate()`
/// (e.g. polling prices or scores) and stop it in `deactivate()`, so a hidden tab costs nothing.
@MainActor
protocol NotchWidget: AnyObject {
    var widgetID: String { get }
    /// The paid feature this widget needs, or nil when it's free.
    var requiredFeature: Feature? { get }
    func activate()
    func deactivate()
}

@MainActor
final class WidgetLifecycle {
    private(set) var active: NotchWidget?
    private let canUse: (Feature) -> Bool

    init(canUse: @escaping (Feature) -> Bool) { self.canUse = canUse }

    /// Shows `widget` (nil when the notch closes). Returns false if it's locked, in which
    /// case nothing is activated and the upsell is shown instead.
    @discardableResult
    func show(_ widget: NotchWidget?) -> Bool {
        if let widget, widget === active { return true }
        active?.deactivate()
        active = nil
        guard let widget else { return true }
        if let f = widget.requiredFeature, !canUse(f) { return false }
        widget.activate()
        active = widget
        return true
    }
}

// MARK: - What may appear beside the closed notch (privacy)

/// The kinds of things that can appear beside the closed notch, so each can be switched off. (The kind is read from what the
/// activity looks like, in one place, rather than tagged at every one of the places that make them.)
enum ActivityKind: String, CaseIterable {
    case calendar, timers, music, battery, volume, messages, other

    var title: String {
        switch self {
        case .calendar: "Calendar: next event and “Join”"
        case .timers: "Timers, alarms and Keep Awake"
        case .music: "Music"
        case .battery: "Battery and charging"
        case .volume: "Volume and brightness"
        case .messages: "Messages and notifications"
        case .other: "Everything else (rain, downloads, devices, Claude…)"
        }
    }

    static func of(symbol: String?, dotOnly: Bool, musicBars: Bool, hasArtwork: Bool, hasGauge: Bool) -> ActivityKind {
        if hasGauge { return .volume }
        if musicBars || hasArtwork || symbol == "music.note" { return .music }
        if dotOnly || symbol == "bubble.left.fill" { return .messages }
        guard let s = symbol else { return .other }
        if s.hasPrefix("battery") { return .battery }
        if s == "calendar" || s == "video.fill" { return .calendar }
        if ["timer", "stopwatch", "bell.fill", "hourglass", "cup.and.saucer.fill", "laptopcomputer"].contains(s) { return .timers }
        return .other
    }

    /// The kinds switched off, from the stored comma-separated list.
    static func hidden(from stored: String) -> Set<ActivityKind> {
        Set(stored.split(separator: ",").compactMap { ActivityKind(rawValue: String($0)) })
    }
    static func stored(_ hidden: Set<ActivityKind>) -> String { hidden.map(\.rawValue).sorted().joined(separator: ",") }
}

enum Money {
    /// Exchanges quote some shares in pence or cents ("GBp"), which the system would print as whole pounds.
    private static let hundredths = ["GBp": "GBP", "GBX": "GBP", "ZAc": "ZAR", "ILA": "ILS"]

    static func text(_ price: Double, _ currency: String) -> String {
        let amount = hundredths[currency] == nil ? price : price / 100
        let format = FloatingPointFormatStyle<Double>.Currency(code: hundredths[currency] ?? currency)
        if amount > 0, amount < 0.01 { return amount.formatted(format.precision(.significantDigits(1...3))) }
        return amount.formatted(format.precision(.fractionLength(amount >= 1 ? 2 : 4)))
    }
}

/// The small line under a price: when it is from, and whether to trust it.
enum PriceAge {
    static func label(asOf: Date, now: Date, failed: Bool, calendar: Calendar = .current) -> (text: String, stale: Bool) {
        let time = asOf.formatted(date: .omitted, time: .shortened)
        let when = calendar.isDate(asOf, inSameDayAs: now) ? time : "\(asOf.formatted(.dateTime.weekday(.abbreviated))) \(time)"
        return failed ? ("Couldn't update, from \(when)", true) : ("As of \(when)", false)
    }
}
