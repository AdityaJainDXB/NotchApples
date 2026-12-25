//
//  ModuleLayoutTests.swift
//  Notch Apple tests
//
//  Where the reorganised features go, and what the choices allow.
//

import XCTest

final class ModuleLayoutTests: XCTestCase {
    func testEveryNonNecessityIsManagedAndHasNoHomeOption() {
        for m in ["focus", "audio", "snippets", "shortcuts", "timer", "plugins", "voiceNotes", "screenTime", "smartHome"] {
            XCTAssertTrue(ModuleLayoutLogic.isManaged(m), m)
            XCTAssertEqual(ModuleLayoutLogic.allowed(m), [.nonNecessities, .disabled], m)         // never its own tab
        }
    }

    func testHomeFeaturesOfferFourChoicesAndNeverAnOwnTab() {
        for m in ["clipboard", "nowPlaying", "notes", "devices", "alerts", "todo", "claudeUsage"] {
            XCTAssertEqual(ModuleLayoutLogic.allowed(m).count, 4, m)
            XCTAssertFalse(ModuleLayoutLogic.allowed(m).contains(.standalone), m)
            XCTAssertTrue(ModuleLayoutLogic.allowed(m).contains(.homeHidden), m)
        }
    }

    func testDefaults() {
        XCTAssertEqual(ModuleLayoutLogic.defaultChoice("clipboard", wasOn: true), .nonNecessities)
        XCTAssertEqual(ModuleLayoutLogic.defaultChoice("clipboard", wasOn: false), .disabled)
        XCTAssertEqual(ModuleLayoutLogic.defaultChoice("timer", wasOn: true), .nonNecessities)
        XCTAssertEqual(ModuleLayoutLogic.defaultChoice("timer", wasOn: false), .disabled)
        XCTAssertEqual(ModuleLayoutLogic.defaultChoice("devices", wasOn: false), .homeExpanded)
        XCTAssertEqual(ModuleLayoutLogic.defaultChoice("claudeUsage", wasOn: false), .disabled)
    }

    func testAFullHomeTakesNothingNewButKeepsWhatIsThere() {
        XCTAssertEqual(ModuleLayoutLogic.offered("clipboard", isOnHome: false, homeCount: 3), [.nonNecessities, .disabled])
        XCTAssertEqual(ModuleLayoutLogic.offered("clipboard", isOnHome: false, homeCount: 2).count, 4)
        XCTAssertEqual(ModuleLayoutLogic.offered("clipboard", isOnHome: true, homeCount: 5).count, 4)
    }

    func testReorderingNeverWritesATabTwice() {
        // "timer" is on but lives inside Non-Necessities, so it is not a tab. The old code gave its slot to the
        // queue too, ran out early and saved "nonNecessities" twice.
        let full = ["today", "timer", "claude", "nonNecessities", "todo"]
        let shown: Set<String> = ["today", "claude", "nonNecessities", "todo"]
        let order = ModuleLayoutLogic.applyTabOrder(full: full, isShown: { shown.contains($0) },
                                                    shownOrder: ["todo", "today", "claude", "nonNecessities"])
        XCTAssertEqual(order, ["todo", "timer", "today", "claude", "nonNecessities"])
        XCTAssertEqual(Set(order).count, order.count)
    }

    func testASavedOrderWithDuplicatesKeepsTheFirst() {
        XCTAssertEqual(ModuleLayoutLogic.unique(["today", "nonNecessities", "todo", "nonNecessities"]), ["today", "nonNecessities", "todo"])
    }

    func testTheSavedChoiceWinsWhileTheModuleIsOn() {
        XCTAssertEqual(ModuleLayoutLogic.effective("timer", saved: .nonNecessities, isOn: true), .nonNecessities)
        // A saved "own tab" from an older version is no longer allowed: it goes to the group it belongs to.
        XCTAssertEqual(ModuleLayoutLogic.effective("timer", saved: .standalone, isOn: true), .nonNecessities)
        XCTAssertEqual(ModuleLayoutLogic.effective("clipboard", saved: .standalone, isOn: true), .nonNecessities)
        XCTAssertEqual(ModuleLayoutLogic.effective("clipboard", saved: .homeExpanded, isOn: true), .homeExpanded)
    }

    func testSwitchedOffAlwaysMeansDisabled() {
        XCTAssertEqual(ModuleLayoutLogic.effective("timer", saved: .standalone, isOn: false), .disabled)
    }

    func testSwitchingAnOldToggleOnPutsItInItsDefaultPlace() {
        XCTAssertEqual(ModuleLayoutLogic.effective("timer", saved: .disabled, isOn: true), .nonNecessities)
        XCTAssertEqual(ModuleLayoutLogic.effective("notes", saved: nil, isOn: true), .nonNecessities)
    }

    func testNativeHomeCardsStayEvenIfTheirOwnSwitchWasNeverOn() {
        XCTAssertEqual(ModuleLayoutLogic.effective("devices", saved: .homeExpanded, isOn: false), .homeExpanded)
        XCTAssertEqual(ModuleLayoutLogic.effective("devices", saved: nil, isOn: false), .homeExpanded)
        XCTAssertEqual(ModuleLayoutLogic.effective("devices", saved: .disabled, isOn: false), .disabled)
        // Claude usage is opt-in.
        XCTAssertEqual(ModuleLayoutLogic.effective("claudeUsage", saved: .homeExpanded, isOn: false), .disabled)
    }

    func testAChoiceTheModuleCannotHaveFallsBack() {
        // Timer has no Home widget.
        XCTAssertEqual(ModuleLayoutLogic.effective("timer", saved: .homeExpanded, isOn: true), .nonNecessities)
    }

    func testOtherModulesAreUnaffected() {
        XCTAssertEqual(ModuleLayoutLogic.effective("claude", saved: nil, isOn: true), .standalone)
        XCTAssertEqual(ModuleLayoutLogic.effective("claude", saved: nil, isOn: false), .disabled)
    }

    func testOnlyStandaloneShowsATab() {
        for c in LayoutChoice.allCases { XCTAssertEqual(ModuleLayoutLogic.showsAsTab(c), c == .standalone) }
        XCTAssertTrue(ModuleLayoutLogic.nonNecessitiesTabNeeded(["timer": .nonNecessities, "notes": .homeHidden]))
        XCTAssertFalse(ModuleLayoutLogic.nonNecessitiesTabNeeded(["timer": .standalone]))
    }

    func testHomeStyleDefaultsToWidgetsAndFallsBackWhenEmpty() {
        typealias L = ModuleLayoutLogic
        XCTAssertEqual(L.effectiveStyle(saved: nil, onHomeCount: 5), .widgets)
        XCTAssertEqual(L.effectiveStyle(saved: nil, onHomeCount: 0), .classic, "an empty widget Home falls back")
        XCTAssertEqual(L.effectiveStyle(saved: .classic, onHomeCount: 5), .classic)
        XCTAssertEqual(L.effectiveStyle(saved: .widgets, onHomeCount: 3), .widgets)
        XCTAssertEqual(L.effectiveStyle(saved: .widgets, onHomeCount: 0), .classic)
        XCTAssertEqual(L.effectiveStyle(saved: nil, fallback: .widgets, onHomeCount: 4), .widgets)
        XCTAssertEqual(L.effectiveStyle(saved: .classic, fallback: .widgets, onHomeCount: 4), .classic)
    }

    func testHomeOrderKeepsSavedOrderThenDefaults() {
        let names = ["devices", "alerts", "todo", "claudeUsage"]
        XCTAssertEqual(ModuleLayoutLogic.ordered(names, by: []), names)
        XCTAssertEqual(ModuleLayoutLogic.ordered(names, by: ["todo", "devices"]), ["todo", "devices", "alerts", "claudeUsage"])
        // Unknown names in the saved order are ignored.
        XCTAssertEqual(ModuleLayoutLogic.ordered(names, by: ["gone", "alerts"]), ["alerts", "devices", "todo", "claudeUsage"])
    }

    func testMovingWithinHomeStopsAtTheEnds() {
        let cur = ["a", "b", "c"]
        XCTAssertEqual(ModuleLayoutLogic.moved("b", by: -1, in: cur), ["b", "a", "c"])
        XCTAssertEqual(ModuleLayoutLogic.moved("c", by: 1, in: cur), cur)
        XCTAssertEqual(ModuleLayoutLogic.moved("a", by: -1, in: cur), cur)
        XCTAssertEqual(ModuleLayoutLogic.moved("zzz", by: 1, in: cur), cur)
    }

    func testPackRowsPairsSmallCardsAndIsolatesLargeAndClosed() {
        typealias S = ModuleLayoutLogic.WidgetSize
        let rows = ModuleLayoutLogic.packRows([("a", S.small, false), ("b", S.medium, false), ("c", S.large, false),
                                               ("d", S.small, false), ("e", S.small, true), ("f", S.small, false)])
        XCTAssertEqual(rows, [["a", "b"], ["c"], ["d"], ["e"], ["f"]])
    }

    func testDefaultSizes() {
        XCTAssertEqual(ModuleLayoutLogic.defaultSize("todo"), .large)
        XCTAssertEqual(ModuleLayoutLogic.defaultSize("devices"), .small)
        XCTAssertEqual(ModuleLayoutLogic.defaultSize("notes"), .medium)
    }

    func testTopBarSwitching() {
        var hidden: [String] = []
        hidden = ModuleLayoutLogic.topBar(setting: "pin", shown: false, hidden: hidden)
        XCTAssertEqual(hidden, ["pin"])
        XCTAssertFalse(ModuleLayoutLogic.topBarShown("pin", hidden: hidden))
        XCTAssertEqual(ModuleLayoutLogic.topBar(setting: "pin", shown: false, hidden: hidden), ["pin"])
        XCTAssertEqual(ModuleLayoutLogic.topBar(setting: "pin", shown: true, hidden: hidden), [])
        XCTAssertEqual(ModuleLayoutLogic.topBar(setting: "power", shown: false, hidden: []), [])
    }
}
