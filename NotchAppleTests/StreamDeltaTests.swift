import XCTest

final class StreamDeltaTests: XCTestCase {
    func testGrowingSnapshotsYieldOnlyTheNewText() {
        var sent = ""
        var out = ""
        for snap in ["Hel", "Hello", "Hello wor", "Hello world"] {
            let p = StreamDeltaLogic.piece(sent: sent, full: snap)
            out += p; sent += p
        }
        XCTAssertEqual(out, "Hello world")
    }

    func testARewrittenSnapshotIsNeverRepeatedInFull() {
        var sent = "The answer is 4"
        var out = sent
        // The model revises the start: the old code appended the whole new snapshot, repeating the reply.
        let p = StreamDeltaLogic.piece(sent: sent, full: "Answer: 42, as asked")
        out += p; sent += p
        XCTAssertFalse(out.contains("Answer: 42, as asked"))
        XCTAssertEqual(StreamDeltaLogic.piece(sent: sent, full: "short"), "")
    }

    func testACombiningMarkThatArrivesLaterIsKept() {
        let first = "e"                 // e
        let second = "e\u{0301}"        // e + combining acute accent
        XCTAssertEqual(StreamDeltaLogic.piece(sent: first, full: second), "\u{0301}")
    }
}
