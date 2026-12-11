import XCTest

final class UpdateSwapTests: XCTestCase {
    private var root: URL!
    override func setUp() {
        root = FileManager.default.temporaryDirectory.appendingPathComponent("swap-\(UUID().uuidString)", isDirectory: true)
        try? FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    }
    override func tearDown() {
        // Put write permission back on anything a test locked, then remove the scratch folder.
        _ = run("/bin/chmod", ["-R", "u+rwx", root.path])
        try? FileManager.default.removeItem(at: root)
    }

    @discardableResult private func run(_ tool: String, _ args: [String]) -> Int32 {
        let p = Process(); p.executableURL = URL(fileURLWithPath: tool); p.arguments = args
        try? p.run(); p.waitUntilExit(); return p.terminationStatus
    }
    private func app(_ name: String, marker: String) throws -> URL {
        let dir = root.appendingPathComponent(name, isDirectory: true)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        try marker.write(to: dir.appendingPathComponent("marker"), atomically: true, encoding: .utf8)
        return dir
    }
    private func marker(_ url: URL) -> String? { try? String(contentsOf: url.appendingPathComponent("marker"), encoding: .utf8) }

    /// Runs the real script. The opener is `true` and the notifier too, so nothing launches or pops up.
    private func swap(target: URL, staged: URL, backup: URL, opener: String = "/usr/bin/true") -> Int32 {
        let args = ["-c", UpdateSwapLogic.script, "sh", target.path, staged.path, backup.path, "999999", opener, "/usr/bin/true"]
        return run("/bin/sh", args)
    }

    func testSuccessfulSwapInstallsTheNewAppAndParksTheOldOne() throws {
        let target = try app("Installed.app", marker: "old"), staged = try app("Staged.app", marker: "new")
        let backup = root.appendingPathComponent("previous.app")
        XCTAssertEqual(swap(target: target, staged: staged, backup: backup), 0)
        XCTAssertEqual(marker(target), "new")
        XCTAssertEqual(marker(backup), "old")
        XCTAssertFalse(FileManager.default.fileExists(atPath: target.appendingPathComponent("Staged.app").path), "the new app must not be nested inside the old one")
    }

    func testFailedMoveOfTheNewAppRestoresTheOldOne() throws {
        let target = try app("Installed.app", marker: "old")
        let missing = root.appendingPathComponent("Staged-gone.app")   // the staged copy was cleaned away
        let backup = root.appendingPathComponent("previous.app")
        XCTAssertNotEqual(swap(target: target, staged: missing, backup: backup), 0)
        XCTAssertEqual(marker(target), "old", "the previous app is put back")
        XCTAssertFalse(FileManager.default.fileExists(atPath: backup.path))
    }

    func testTheFailureMessageIsSentToTheNotifier() throws {
        let target = try app("Installed.app", marker: "old")
        let log = root.appendingPathComponent("notified.txt"), stub = root.appendingPathComponent("osa.sh")
        try "#!/bin/sh\necho \"$@\" >> \"\(log.path)\"\n".write(to: stub, atomically: true, encoding: .utf8)
        try FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: stub.path)
        let args = ["-c", UpdateSwapLogic.script, "sh", target.path, root.appendingPathComponent("gone.app").path,
                    root.appendingPathComponent("previous.app").path, "999999", "/usr/bin/true", stub.path]
        XCTAssertNotEqual(run("/bin/sh", args), 0)
        let said = (try? String(contentsOf: log, encoding: .utf8)) ?? ""
        XCTAssertTrue(said.contains("could not be installed"), "the notifier gets the message: \(said)")
    }

    func testOldAppThatCannotBeMovedAsideIsLeftAloneAndNothingIsNested() throws {
        let target = try app("Installed.app", marker: "old"), staged = try app("Staged.app", marker: "new")
        // The backup folder is a path whose parent does not exist, so moving the old app aside fails.
        let backup = root.appendingPathComponent("no-such-folder/previous.app")
        XCTAssertNotEqual(swap(target: target, staged: staged, backup: backup), 0)
        XCTAssertEqual(marker(target), "old")
        XCTAssertFalse(FileManager.default.fileExists(atPath: target.appendingPathComponent("Staged.app").path), "no nesting")
        XCTAssertEqual(marker(staged), "new")
    }
}
