//
//  SnippetMatchTests.swift
//  Snippet search and abbreviation clashes.
//

import XCTest

final class SnippetMatchTests: XCTestCase {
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
