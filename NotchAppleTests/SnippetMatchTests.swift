//
//  SnippetMatchTests.swift
//  Snippet search and abbreviation clashes.
//

import XCTest

final class SnippetMatchTests: XCTestCase {
    func testCursor() {
        let placed = SnippetCursor.place("Hi {cursor},\nThanks") { $0 }
        XCTAssertEqual(placed.text, "Hi ,\nThanks")
        XCTAssertEqual(placed.back, 8)
        XCTAssertEqual(SnippetCursor.place("plain") { $0 }.back, 0)
    }

    func testSecretWarning() {
        XCTAssertNotNil(SnippetSafety.warning("password: hunter2"))
        XCTAssertNotNil(SnippetSafety.warning("card 4111 1111 1111 1111"))
        XCTAssertNil(SnippetSafety.warning("order 4111 1111 1111 1112"))
        XCTAssertNotNil(SnippetSafety.warning("sk-proj4abcdefghijklmnop"))
        XCTAssertNil(SnippetSafety.warning("see skills-for-the-new-year"))
        XCTAssertNil(SnippetSafety.warning("Call me on +971 50 123 4567"))
    }

    func testSearch() {
        XCTAssertEqual(SnippetMatch.rank("sig", title: "Signature", text: "Kind regards"), 0)
        XCTAssertEqual(SnippetMatch.rank("regards", title: "Signature", text: "Kind regards"), 1)
        XCTAssertEqual(SnippetMatch.rank("sgn", title: "Signature", text: "Kind regards"), 2)
        XCTAssertNil(SnippetMatch.rank("zzz", title: "Signature", text: "Kind regards"))
        // Letters scattered through the body are not a match, or nearly everything would be.
        XCTAssertNil(SnippetMatch.rank("kgs", title: "Signature", text: "Kind regards"))
    }

    func testLongestAbbreviationWins() {
        XCTAssertEqual(SnippetMatch.abbreviation(endingIn: "hello ;mysig", among: ["sig", ";mysig"]), ";mysig")
        XCTAssertEqual(SnippetMatch.abbreviation(endingIn: "hello sig", among: ["sig", ";mysig"]), "sig")
        XCTAssertNil(SnippetMatch.abbreviation(endingIn: "hello", among: ["sig"]))
    }

    func testClashes() {
        XCTAssertEqual(SnippetMatch.clash("sig", with: ["sig"]), .same("sig"))
        XCTAssertEqual(SnippetMatch.clash("mysig", with: ["my"]), .blockedBy("my"))
        XCTAssertEqual(SnippetMatch.clash("my", with: ["mysig"]), .blocks("mysig"))
        // A shared ending is fine: the longer one wins when it is typed in full.
        XCTAssertNil(SnippetMatch.clash("mysig", with: ["sig"]))
    }
}
