//
//  LogicTests.swift
//  Notch Apple tests
//
//  Pure logic, compiled straight into the test bundle (no app host, so running
//  the tests never opens a second notch): readable math, answer parsing, input
//  suggestions, provider error messages and mode instructions.
//
//  Run: xcodebuild test -project NotchApple.xcodeproj -scheme NotchAppleTests
//

import XCTest

final class MathTextTests: XCTestCase {
    func testFractionsPowersRoots() {
        XCTAssertEqual(MathText.readable(#"\frac{1}{2}"#), "1⁄2")
        XCTAssertEqual(MathText.readable("x^2 + y^{10}"), "x² + y¹⁰")
        XCTAssertEqual(MathText.readable(#"\sqrt{x}"#), "√x")
        XCTAssertEqual(MathText.readable(#"\sqrt{x+1}"#), "√(x+1)")
        XCTAssertEqual(MathText.readable(#"a_{n+1}"#), "aₙ₊₁")
        XCTAssertEqual(MathText.readable(#"\frac{x+1}{2}"#), "(x+1)⁄2")
    }

    func testSymbols() {
        XCTAssertEqual(MathText.readable(#"\alpha \le \pi \times 2"#), "α ≤ π × 2")
        XCTAssertEqual(MathText.readable(#"x \neq 3"#), "x ≠ 3")
        XCTAssertEqual(MathText.readable(#"\text{area} = \pi r^2"#), "area = π r²")
    }

    func testInlineMathButNotMoney() {
        XCTAssertEqual(MathText.inline("So $x^2 = 4$ here"), "So x² = 4 here")
        XCTAssertEqual(MathText.inline("It costs $5 and $10 today"), "It costs $5 and $10 today")
        XCTAssertEqual(MathText.inline(#"Then \(a+b\)"#), "Then a+b")
        XCTAssertEqual(MathText.inline("so $$x^2 = 4$$ has two"), "so x² = 4 has two")
    }

    func testBlocks() {
        let md = """
        # Steps
        First line with $x$.

        $$\\frac{a}{b}$$

        ```swift
        let x = 1
        ```

        | A | B |
        |---|---|
        | 1 | 2 |
        """
        let blocks = RichBlocks.parse(md)
        XCTAssertEqual(blocks.count, 5)
        XCTAssertEqual(blocks[0], .heading("Steps", 1))
        XCTAssertEqual(blocks[1], .text("First line with x."))
        XCTAssertEqual(blocks[2], .math("a⁄b"))
        XCTAssertEqual(blocks[3], .code("let x = 1", "swift"))
        XCTAssertEqual(blocks[4], .table([["A", "B"], ["1", "2"]]))
    }

    func testMultilineDisplayMath() {
        XCTAssertEqual(RichBlocks.parse("\\[\nx = 2\n\\]"), [.math("x = 2")])
    }

    func testPlainCopy() {
        XCTAssertEqual(MathText.plain("Answer: $x = \\frac{1}{2}$"), "Answer: x = 1⁄2")
    }
}

final class ClassifierTests: XCTestCase {
    func testMath() {
        let r = InputClassifier.classify(text: "Solve for x: 2x + 3 = 11")
        XCTAssertEqual(r.label, "Looks like math")
        XCTAssertEqual(r.suggested.first, .solve)
    }

    func testCode() {
        let r = InputClassifier.classify(text: """
        func load() {
            let x = 1;
            return x
        }
        """)
        XCTAssertEqual(r.suggested.first, .code)
    }

    func testError() {
        let r = InputClassifier.classify(text: "Traceback (most recent call last): TypeError: cannot read property 'x' of undefined")
        XCTAssertEqual(r.label, "Looks like an error message")
    }

    func testLongText() {
        let text = Array(repeating: "The quick brown fox jumps over the lazy dog near the river bank.", count: 8).joined(separator: " ")
        XCTAssertEqual(InputClassifier.classify(text: text).suggested.first, .summarize)
    }

    func testChart() {
        let r = InputClassifier.classify(text: "Revenue 2022 2023 2024 120 140 175 0 50 100 150 200 Q1 Q2 Q3 Q4")
        XCTAssertEqual(r.label, "Looks like a chart or table")
        XCTAssertEqual(r.suggested.first, .explain)
    }

    func testEmptyIsNeverCertain() {
        let r = InputClassifier.classify(text: "")
        XCTAssertNil(r.label)
        XCTAssertTrue(r.suggested.contains(.explain))
    }
}

final class ModeAndErrorTests: XCTestCase {
    func testInstructions() {
        XCTAssertTrue(AIMode.solve.instruction(extra: "").contains("step by step"))
        XCTAssertTrue(AIMode.hint.instruction(extra: "").contains("Don't reveal"))
        XCTAssertEqual(AIMode.ask.instruction(extra: "Why?"), "Why?")
        XCTAssertTrue(AIMode.summarize.instruction(extra: "in French").hasSuffix("Also: in French"))
    }

    func testErrorMapping() {
        func text(_ f: AIFailure) -> String { f.errorDescription ?? "" }
        XCTAssertTrue(text(AIFailure.from(status: 401, message: "bad key", provider: .gemini, model: "m")).contains("didn't accept your API key"))
        XCTAssertTrue(text(AIFailure.from(status: 429, message: "slow down", provider: .groq, model: "m")).contains("rate-limiting"))
        XCTAssertTrue(text(AIFailure.from(status: 404, message: "no", provider: .openAI, model: "gpt-x")).contains("gpt-x isn't available"))
        XCTAssertTrue(text(AIFailure.from(status: 400, message: "This model does not support image input", provider: .groq, model: "llama")).contains("can't read images"))
        XCTAssertTrue(text(AIFailure.from(status: 503, message: "overloaded", provider: .gemini, model: "m")).contains("having problems"))
        XCTAssertTrue(AIFailure.from(URLError(.notConnectedToInternet)) is AIFailure)
    }

    func testVisionGuess() {
        XCTAssertTrue(AIProvider.gemini.likelySupportsVision("gemini-2.5-flash"))
        XCTAssertFalse(AIProvider.deepSeek.likelySupportsVision("deepseek-chat"))
        XCTAssertTrue(AIProvider.ollama.likelySupportsVision("gemma3:4b"))
        XCTAssertFalse(AIProvider.ollama.likelySupportsVision("llama3.2"))
    }
}

final class AIExtrasTests: XCTestCase {
    func testSlashCommands() {
        guard case .mode(let m, let text, _)? = SlashCommand.parse("/summarize The quick brown fox") else { return XCTFail() }
        XCTAssertEqual(m, .summarize); XCTAssertEqual(text, "The quick brown fox")
        guard case .mode(.translate, let t2, let note)? = SlashCommand.parse("/translate fr: good morning") else { return XCTFail() }
        XCTAssertEqual(t2, "good morning"); XCTAssertEqual(note, "into fr")
        guard case .mode(.rewrite, _, let fixNote)? = SlashCommand.parse("/fix i has a apple") else { return XCTFail() }
        XCTAssertTrue(fixNote.contains("grammar"))
        guard case .web(let q)? = SlashCommand.parse("/web who won the race") else { return XCTFail() }
        XCTAssertEqual(q, "who won the race")
        guard case .help? = SlashCommand.parse("/help") else { return XCTFail() }
        guard case .mode(.summarize, let empty, _)? = SlashCommand.parse("/tldr") else { return XCTFail() }
        XCTAssertEqual(empty, "")
        XCTAssertNil(SlashCommand.parse("what is 1/2"))
        XCTAssertNil(SlashCommand.parse("/unknowncommand hi"))
    }

    func testWebResultsParsing() {
        let html = """
        <div class="result results_links"><div class="links_main links_deep result__body">
        <h2 class="result__title"><a rel="nofollow" class="result__a" href="//duckduckgo.com/l/?uddg=https%3A%2F%2Fexample.com%2Fpage&amp;rut=abc">Example &amp; Co</a></h2>
        <a class="result__snippet" href="x">A <b>short</b> snippet.</a></div></div>
        <div class="result"><div class="result__body"><a class="result__a" href="https://second.org/">Second</a>
        <a class="result__snippet" href="y">Two</a></div></div>
        """
        let r = WebSearch.parse(html, limit: 5)
        XCTAssertEqual(r.count, 2)
        XCTAssertEqual(r[0].url, "https://example.com/page")
        XCTAssertEqual(r[0].title, "Example & Co")
        XCTAssertEqual(r[0].snippet, "A short snippet.")
        XCTAssertTrue(WebSearch.prompt("q", r).contains("[2] Second — https://second.org/"))
        XCTAssertTrue(WebSearch.sourcesMarkdown(r).contains("1. [Example & Co](https://example.com/page)"))
    }

    func testAutomationSchedule() {
        var a = Automation()
        a.hour = 8; a.minute = 0; a.weekdays = Set(1...7)
        let cal = Calendar.current
        let nineAM = cal.date(bySettingHour: 9, minute: 0, second: 0, of: .now)!
        XCTAssertTrue(a.isDue(now: nineAM))
        a.lastRun = cal.date(bySettingHour: 8, minute: 1, second: 0, of: .now)!
        XCTAssertFalse(a.isDue(now: nineAM), "already ran today")
        a.lastRun = nil
        let twoPM = cal.date(bySettingHour: 14, minute: 30, second: 0, of: .now)!
        XCTAssertFalse(a.isDue(now: twoPM), "missed by more than 6 hours")
        a.weekdays = []
        XCTAssertFalse(a.isDue(now: nineAM))
        a.weekdays = Set(1...7); a.enabled = false
        XCTAssertFalse(a.isDue(now: nineAM))
    }
}

final class ConverterTests: XCTestCase {
    func testParse() {
        XCTAssertEqual(Converter.parse("5 km to mi"), Converter.Query(amount: 5, from: "km", to: "mi"))
        XCTAssertEqual(Converter.parse("72 F in C"), Converter.Query(amount: 72, from: "f", to: "c"))
        XCTAssertEqual(Converter.parse("12 in to cm"), Converter.Query(amount: 12, from: "in", to: "cm"))
        XCTAssertEqual(Converter.parse("100 usd = eur"), Converter.Query(amount: 100, from: "usd", to: "eur"))
        XCTAssertNil(Converter.parse("2 + 2"))
        XCTAssertNil(Converter.parse("km to mi"))
    }

    func testUnits() {
        XCTAssertEqual(Converter.convertUnits(.init(amount: 1, from: "mi", to: "km"))!, 1.609344, accuracy: 0.0001)
        XCTAssertEqual(Converter.convertUnits(.init(amount: 212, from: "f", to: "c"))!, 100, accuracy: 0.001)
        XCTAssertEqual(Converter.convertUnits(.init(amount: 1, from: "kg", to: "lb"))!, 2.20462, accuracy: 0.001)
        XCTAssertNil(Converter.convertUnits(.init(amount: 1, from: "km", to: "kg")), "length to mass makes no sense")
    }

    func testCurrency() {
        let rates = ["USD": 1, "EUR": 0.5, "GBP": 0.25]
        XCTAssertEqual(Converter.convertCurrency(.init(amount: 10, from: "usd", to: "eur"), rates: rates)!, 5, accuracy: 0.0001)
        XCTAssertEqual(Converter.convertCurrency(.init(amount: 10, from: "€", to: "£"), rates: rates)!, 5, accuracy: 0.0001)
        XCTAssertNil(Converter.convertCurrency(.init(amount: 1, from: "usd", to: "xyz"), rates: rates))
    }
}

final class CustomizationTests: XCTestCase {
    func testProfileTimes() {
        let cal = Calendar.current
        var p = Profile(name: "Work", from: 9 * 60, to: 17 * 60)
        XCTAssertTrue(p.matchesTime(cal.date(bySettingHour: 10, minute: 0, second: 0, of: .now)!))
        XCTAssertFalse(p.matchesTime(cal.date(bySettingHour: 18, minute: 0, second: 0, of: .now)!))
        p.from = 22 * 60; p.to = 6 * 60   // overnight
        XCTAssertTrue(p.matchesTime(cal.date(bySettingHour: 23, minute: 30, second: 0, of: .now)!))
        XCTAssertTrue(p.matchesTime(cal.date(bySettingHour: 2, minute: 0, second: 0, of: .now)!))
        XCTAssertFalse(p.matchesTime(cal.date(bySettingHour: 12, minute: 0, second: 0, of: .now)!))
        p.days = []
        XCTAssertFalse(p.matchesTime(cal.date(bySettingHour: 23, minute: 30, second: 0, of: .now)!))
        XCTAssertFalse(Profile(name: "No time").matchesTime())
    }

    func testPluginActivityLine() {
        let kv = PluginSDK.keyValues(#" text=42% symbol=hammer.fill title="My build" progress=0.4"#)
        XCTAssertEqual(kv["text"], "42%")
        XCTAssertEqual(kv["symbol"], "hammer.fill")
        XCTAssertEqual(kv["title"], "My build")
        XCTAssertEqual(kv["progress"], "0.4")
    }
}

final class ActivityKindTests: XCTestCase {
    func testKindsAreRecognised() {
        func k(_ s: String?, dot: Bool = false, bars: Bool = false, art: Bool = false, gauge: Bool = false) -> ActivityKind {
            ActivityKind.of(symbol: s, dotOnly: dot, musicBars: bars, hasArtwork: art, hasGauge: gauge)
        }
        XCTAssertEqual(k("calendar"), .calendar)
        XCTAssertEqual(k("video.fill"), .calendar)
        XCTAssertEqual(k("speaker.wave.2", gauge: true), .volume)
        XCTAssertEqual(k("music.note", bars: true), .music)
        XCTAssertEqual(k(nil, dot: true), .messages)
        XCTAssertEqual(k("battery.100percent.bolt"), .battery)
        XCTAssertEqual(k("timer"), .timers)
        XCTAssertEqual(k("cloud.rain.fill"), .other)
    }
    func testHiddenListRoundTrips() {
        let hidden: Set<ActivityKind> = [.music, .battery, .other]
        XCTAssertEqual(ActivityKind.hidden(from: ActivityKind.stored(hidden)), hidden)
        XCTAssertTrue(ActivityKind.hidden(from: "").isEmpty)
        XCTAssertEqual(ActivityKind.hidden(from: "nonsense,music"), [.music])
    }
}

final class UpdateFlowTests: XCTestCase {
    func testVersions() {
        XCTAssertEqual(VersionMath.number(from: "v1.22.0"), "1.22.0")
        XCTAssertEqual(VersionMath.number(from: "win-v2.0"), "2.0")
        XCTAssertNil(VersionMath.number(from: "latest"))
        XCTAssertTrue(VersionMath.isNewer("1.10.0", than: "1.9.9"))
        XCTAssertTrue(VersionMath.isNewer("1.22.1", than: "1.22"))
        XCTAssertFalse(VersionMath.isNewer("1.22.0", than: "1.22.0"))
        XCTAssertFalse(VersionMath.isNewer("1.2", than: "1.10"))
    }

    func testWhatGetsOffered() {
        XCTAssertTrue(VersionMath.shouldOffer(version: "1.23.0", installed: "1.22.0", skipped: nil, prerelease: false, beta: false))
        XCTAssertFalse(VersionMath.shouldOffer(version: "1.22.0", installed: "1.22.0", skipped: nil, prerelease: false, beta: false), "never says you're out of date on the same version")
        XCTAssertFalse(VersionMath.shouldOffer(version: "1.21.0", installed: "1.22.0", skipped: nil, prerelease: false, beta: false), "never offers a downgrade")
        XCTAssertFalse(VersionMath.shouldOffer(version: "1.23.0", installed: "1.22.0", skipped: "1.23.0", prerelease: false, beta: false), "respects Skip")
        XCTAssertFalse(VersionMath.shouldOffer(version: "1.24.0", installed: "1.22.0", skipped: nil, prerelease: true, beta: false), "betas only on the beta channel")
        XCTAssertTrue(VersionMath.shouldOffer(version: "1.24.0", installed: "1.22.0", skipped: nil, prerelease: true, beta: true))
    }
}

@MainActor
final class WidgetLifecycleTests: XCTestCase {
    final class FakeWidget: NotchWidget {
        let widgetID: String
        let requiredFeature: Feature?
        var log: [String] = []
        init(_ id: String, _ f: Feature? = nil) { widgetID = id; requiredFeature = f }
        func activate() { log.append("on") }
        func deactivate() { log.append("off") }
    }

    func testSwitchingTabsStartsAndStopsWork() {
        let life = WidgetLifecycle { $0.isAllowed(at: .free) }
        let a = FakeWidget("today"), b = FakeWidget("sports")
        XCTAssertTrue(life.show(a))
        XCTAssertTrue(life.show(a))      // same tab again: no restart
        XCTAssertTrue(life.show(b))
        life.show(nil)                   // notch closed
        XCTAssertEqual(a.log, ["on", "off"])
        XCTAssertEqual(b.log, ["on", "off"])
        XCTAssertNil(life.active)
    }

    func testLockedWidgetNeverRuns() {
        let free = WidgetLifecycle { $0.isAllowed(at: .free) }
        let markets = FakeWidget("markets", .markets)
        XCTAssertFalse(free.show(markets))
        XCTAssertEqual(markets.log, [])
        let pro = WidgetLifecycle { $0.isAllowed(at: .pro) }
        XCTAssertTrue(pro.show(markets))
        XCTAssertEqual(markets.log, ["on"])
        let ultimateOnly = FakeWidget("api", .liveActivityAPI)
        XCTAssertFalse(pro.show(ultimateOnly))
        XCTAssertEqual(markets.log, ["on", "off"], "the previous widget still stops")
    }
}

final class CompanionProtocolTests: XCTestCase {
    func testSealOpenAndTamper() throws {
        let key = Companion.key(token: Companion.newToken())
        let msg = Companion.Message(type: .push, text: "hello", url: nil)
        let frame = try Companion.seal(msg, from: "dev1", key: key)
        XCTAssertEqual(Companion.frameLength(frame), frame.count)
        let env = try XCTUnwrap(Companion.envelope(from: frame))
        XCTAssertEqual(env.d, "dev1")
        XCTAssertEqual(Companion.open(env, key: key), msg)
        // Another key (someone else on the Wi-Fi) can't read it.
        XCTAssertNil(Companion.open(env, key: Companion.key(token: Companion.newToken())))
        // A changed byte is rejected.
        var bad = env
        var bytes = Array(Data(base64Encoded: env.b)!)
        bytes[bytes.count / 2] ^= 0xFF
        bad.b = Data(bytes).base64EncodedString()
        XCTAssertNil(Companion.open(bad, key: key))
    }

    func testPairingCodeKeys() {
        XCTAssertEqual(Companion.newCode().count, Companion.codeLength)
        let a = Companion.pairingKey(code: "ABCD-EFGH-JKMN"), b = Companion.pairingKey(code: "ABCD-EFGH-JKMP")
        let frame = try! Companion.seal(.init(type: .pair, name: "iPhone"), from: "pair", key: a)
        let env = Companion.envelope(from: frame)!
        XCTAssertNotNil(Companion.open(env, key: a))
        XCTAssertNil(Companion.open(env, key: b), "a wrong code never pairs")
    }

    func testCitationsBecomeSmallLinks() {
        let r = [WebSearch.Result(title: "A", url: "https://a.com/x_(y)", snippet: ""), WebSearch.Result(title: "B", url: "https://b.com", snippet: "")]
        XCTAssertEqual(WebSearch.linkCitations("Yes [1]. No[2].", r), "Yes[¹](https://a.com/x_%28y%29). No[²](https://b.com).")
        XCTAssertEqual(WebSearch.linkCitations("Both [1, 2]", r), "Both[¹](https://a.com/x_%28y%29) [²](https://b.com)")
        for same in ["Nothing cited", "Out of range [7]", "Use `list[1]` here", "A [1](https://c.com) link"] { XCTAssertEqual(WebSearch.linkCitations(same, r), same) }
    }

    func testMoney() {
        XCTAssertEqual(Money.text(7234.5, "GBp"), Money.text(72.345, "GBP"))      // pence, not pounds
        XCTAssertTrue(Money.text(0.0000071, "USD").contains("0000071"))
        XCTAssertTrue(Money.text(344.8, "USD").contains("80"))
    }

    func testPriceAge() {
        let now = Date(timeIntervalSince1970: 1_766_000_000)
        XCTAssertTrue(PriceAge.label(asOf: now, now: now, failed: false).text.hasPrefix("As of "))
        XCTAssertTrue(PriceAge.label(asOf: now, now: now, failed: true).stale)
        XCTAssertNotEqual(PriceAge.label(asOf: now.addingTimeInterval(-3 * 86_400), now: now, failed: false).text, PriceAge.label(asOf: now, now: now, failed: false).text)
    }

    // MARK: Home widgets

    func testHomeTakesThreeKindsOfWidget() {
        XCTAssertTrue(HomeWidget.fits(.todos, with: [.clock, .weather]))
        XCTAssertFalse(HomeWidget.fits(.todos, with: [.clock, .weather, .battery]))
        XCTAssertTrue(HomeWidget.fits(.clock, with: [.clock, .weather, .battery]), "a second clock is not a fourth kind")
    }

    func testProfileWidgetsFillTheirRows() {
        XCTAssertEqual(HomeWidget.arrange([.clock]).map(\.size), [.large])
        XCTAssertEqual(HomeWidget.arrange([.clock, .timer]).map(\.size), [.medium, .medium])
        XCTAssertEqual(HomeWidget.arrange([.clock, .timer, .todos]).map(\.size), [.medium, .medium, .large])
        XCTAssertEqual(HomeWidget.arrange([.clock, .timer, .todos, .markets]).count, 3)
        XCTAssertEqual(HomeWidget.arrange([.clock, .timer]).map(\.id), HomeWidget.arrange([.clock, .timer]).map(\.id))
    }

    /// Profiles and layouts saved by 2.2.93 must still load, or they would be replaced by the defaults.
    func testSavedProfilesAndLayoutsStillLoad() throws {
        let profile = #"[{"id":"6F9619FF-8B86-D011-B42D-00C04FC964FF","name":"Work","hiddenTabs":["games"],"apps":["com.apple.dt.Xcode"],"days":[2,3]}]"#
        let loaded = try JSONDecoder().decode([Profile].self, from: Data(profile.utf8))
        XCTAssertEqual(loaded.first?.apps, ["com.apple.dt.Xcode"])
        XCTAssertNil(loaded.first?.widgets)
        let kinds = ["clock", "weather", "battery", "nextEvent", "nowPlaying", "timer", "todos", "markets", "plugin"]
        let layout = "[" + kinds.map { #"{"id":"\#(UUID().uuidString)","kind":"\#($0)","size":1}"# }.joined(separator: ",") + "]"
        XCTAssertEqual(try JSONDecoder().decode([HomeWidget].self, from: Data(layout.utf8)).count, kinds.count)
    }
}
