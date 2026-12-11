import XCTest

final class DrivesTests: XCTestCase {
    private func drive(_ path: String, _ name: String, total: Int64 = 100, free: Int64 = 40,
                       ejectable: Bool = true, removable: Bool = false, local: Bool = true) -> DriveInfo {
        DriveInfo(path: path, name: name, totalBytes: total, freeBytes: free, isEjectable: ejectable, isRemovable: removable, isLocal: local)
    }

    func testOnlyEjectableLocalVolumesUnderVolumesAreShown() {
        let all = [
            drive("/", "Macintosh HD", ejectable: false),
            drive("/System/Volumes/Data", "Data", ejectable: false),
            drive("/Volumes/Backup", "Backup", ejectable: false, removable: false),
            drive("/Volumes/NAS", "NAS", local: false),
            drive("/Volumes/SD Card", "SD Card", ejectable: false, removable: true),
            drive("/Volumes/Installer", "Installer"),
        ]
        XCTAssertEqual(DrivesLogic.visible(all).map(\.name), ["Installer", "SD Card"])
    }

    func testTheStartupDiskIsNeverShownEvenIfMarkedEjectable() {
        XCTAssertTrue(DrivesLogic.visible([drive("/", "Macintosh HD", ejectable: true, removable: true)]).isEmpty)
    }

    func testSortedByNameNaturallyThenByPath() {
        let list = DrivesLogic.visible([
            drive("/Volumes/Disk 10", "Disk 10"),
            drive("/Volumes/Disk 2", "Disk 2"),
            drive("/Volumes/USB 1", "USB"),
            drive("/Volumes/USB", "USB"),
            drive("/Volumes/alpha", "alpha"),
        ])
        XCTAssertEqual(list.map(\.path), ["/Volumes/alpha", "/Volumes/Disk 2", "/Volumes/Disk 10", "/Volumes/USB", "/Volumes/USB 1"])
    }

    func testUsedFraction() {
        XCTAssertEqual(drive("/Volumes/A", "A", total: 200, free: 50).usedFraction, 0.75, accuracy: 0.0001)
        XCTAssertEqual(drive("/Volumes/A", "A", total: 0, free: 0).usedFraction, 0)
        XCTAssertEqual(drive("/Volumes/A", "A", total: 100, free: 150).usedFraction, 0)
        XCTAssertEqual(drive("/Volumes/A", "A", total: 100, free: -5).usedFraction, 1)
        XCTAssertEqual(drive("/Volumes/A", "A", total: Int64.max, free: 0).usedFraction, 1)
    }

    func testEjectFailureNamesTheDriveAndSaysWhatToDo() {
        let text = DrivesLogic.ejectFailedMessage(name: "SD Card")
        XCTAssertTrue(text.contains("“SD Card”"))
        XCTAssertTrue(text.contains("try again"))
    }
}
