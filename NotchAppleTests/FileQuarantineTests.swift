import XCTest

final class FileQuarantineTests: XCTestCase {
    func testMarkSetsTheDownloadFlag() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("quarantine-\(UUID().uuidString).txt")
        try Data("x".utf8).write(to: url)
        defer { try? FileManager.default.removeItem(at: url) }
        XCTAssertFalse(FileQuarantine.isMarked(url))
        XCTAssertTrue(FileQuarantine.mark(url))
        XCTAssertTrue(FileQuarantine.isMarked(url))
    }

    func testValueIsAQuarantineRecord() {
        let v = FileQuarantine.value(now: Date(timeIntervalSince1970: 255), agent: "Notch Apple")
        XCTAssertEqual(v, "0083;ff;Notch Apple;")
    }

    func testMarkingAMissingFileFails() {
        XCTAssertFalse(FileQuarantine.mark(URL(fileURLWithPath: "/nonexistent/\(UUID().uuidString)")))
    }
}
