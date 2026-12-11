import XCTest

final class NotesSyncTests: XCTestCase {
    private var dir: URL!
    override func setUp() {
        dir = FileManager.default.temporaryDirectory.appendingPathComponent("notes-sync-\(UUID().uuidString)", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    }
    override func tearDown() { try? FileManager.default.removeItem(at: dir) }

    private func file(_ name: String, _ text: String, age: TimeInterval) -> URL {
        let u = dir.appendingPathComponent(name)
        try? text.data(using: .utf8)!.write(to: u)
        try? FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSinceNow: -age)], ofItemAtPath: u.path)
        return u
    }

    func testNewerLocalIsPushedAndThenNothingMoves() {
        let l = file("l.json", "new", age: 10), c = file("c.json", "old", age: 100)
        XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .pushed)
        XCTAssertEqual(try? String(contentsOf: c, encoding: .utf8), "new")
        // The old behaviour dated the copy "now", so the next beat copied it straight back, and so on forever.
        for _ in 0..<5 { XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .none) }
        XCTAssertEqual(try? String(contentsOf: l, encoding: .utf8), "new")
    }

    func testNewerCloudIsPulledAndThenNothingMoves() {
        let l = file("l.json", "old", age: 100), c = file("c.json", "new", age: 10)
        XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .pulled)
        XCTAssertEqual(try? String(contentsOf: l, encoding: .utf8), "new")
        for _ in 0..<5 { XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .none) }
    }

    func testMissingCloudFileGetsTheLocalOneAndMissingLocalGetsTheCloudOne() {
        let l = file("l.json", "mine", age: 10)
        let c = dir.appendingPathComponent("c.json")
        XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .pushed)
        let l2 = dir.appendingPathComponent("l2.json")
        XCTAssertEqual(NotesSyncLogic.sync(local: l2, cloud: c), .pulled)
        XCTAssertEqual(try? String(contentsOf: l2, encoding: .utf8), "mine")
    }

    func testIdenticalTextIsNotRewritten() {
        let l = file("l.json", "same", age: 10), c = file("c.json", "same", age: 100)
        XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .none)
    }

    func testAnEditAfterASyncStillWins() {
        let l = file("l.json", "v1", age: 100), c = file("c.json", "v1", age: 100)
        XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .none)
        try? "v2".data(using: .utf8)!.write(to: l)            // a real edit: dated now
        XCTAssertEqual(NotesSyncLogic.sync(local: l, cloud: c), .pushed)
        XCTAssertEqual(try? String(contentsOf: c, encoding: .utf8), "v2")
    }
}
