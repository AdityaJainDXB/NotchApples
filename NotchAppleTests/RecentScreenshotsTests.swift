import XCTest

final class RecentScreenshotsTests: XCTestCase {
    private let home = URL(fileURLWithPath: "/Users/test", isDirectory: true)

    private func file(_ name: String, _ minutesAgo: Double, tagged: Bool = true) -> ScreenshotFile {
        ScreenshotFile(url: home.appendingPathComponent("Desktop/" + name), created: Date(timeIntervalSince1970: 1_000_000 - minutesAgo * 60), isScreenCapture: tagged)
    }

    func testFolderFallsBackToTheDesktop() {
        let desktop = home.appendingPathComponent("Desktop", isDirectory: true)
        XCTAssertEqual(RecentScreenshotsLogic.folder(location: nil, home: home, exists: { _ in true }), desktop)
        XCTAssertEqual(RecentScreenshotsLogic.folder(location: "  ", home: home, exists: { _ in true }), desktop)
        XCTAssertEqual(RecentScreenshotsLogic.folder(location: "relative/path", home: home, exists: { _ in true }), desktop)
        XCTAssertEqual(RecentScreenshotsLogic.folder(location: "/Volumes/Gone/Shots", home: home, exists: { _ in false }), desktop)
    }

    func testFolderExpandsTheTildeAndKeepsAbsolutePaths() {
        XCTAssertEqual(RecentScreenshotsLogic.folder(location: "~/Pictures/Shots", home: home, exists: { _ in true }).path, "/Users/test/Pictures/Shots")
        XCTAssertEqual(RecentScreenshotsLogic.folder(location: "~", home: home, exists: { _ in true }).path, "/Users/test")
        XCTAssertEqual(RecentScreenshotsLogic.folder(location: "/tmp/caps", home: home, exists: { _ in true }).path, "/tmp/caps")
    }

    func testOnlyTaggedImagesNewestFirstAndCapped() {
        let files = [
            file("Screenshot old.png", 50),
            file("Bildschirmfoto.png", 1),
            file("notes.txt", 0),
            file("photo.jpg", 2, tagged: false),
            file(".hidden.png", 0),
            file("Capture.HEIC", 3),
            file("Recording.mov", 0),
            file("a.png", 10), file("b.png", 11), file("c.png", 12), file("d.png", 13),
        ]
        XCTAssertEqual(RecentScreenshotsLogic.recent(files).map { $0.url.lastPathComponent },
                       ["Bildschirmfoto.png", "Capture.HEIC", "a.png", "b.png", "c.png", "d.png"])
    }

    func testTiesAreStableAndLimitIsRespected() {
        let files = [file("b.png", 5), file("a.png", 5)]
        XCTAssertEqual(RecentScreenshotsLogic.recent(files).map { $0.url.lastPathComponent }, ["a.png", "b.png"])
        XCTAssertEqual(RecentScreenshotsLogic.recent(files, limit: 1).count, 1)
        XCTAssertTrue(RecentScreenshotsLogic.recent(files, limit: -3).isEmpty)
        XCTAssertTrue(RecentScreenshotsLogic.recent([]).isEmpty)
    }
}
