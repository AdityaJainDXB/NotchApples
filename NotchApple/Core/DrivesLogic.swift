//
//  DrivesLogic.swift
//  Notch Apple
//
//  The Drives card on the Devices tab: which mounted volumes to offer an Eject button for, and how full each
//  one is. Only local volumes under /Volumes that macOS marks ejectable or removable are shown (USB sticks,
//  SD cards, external disks, opened disk images), never the startup disk or the hidden system volumes.
//  Network shares are left out because reading their size can hang on a slow server.
//

import Foundation

struct DriveInfo: Equatable, Identifiable {
    let path: String
    let name: String
    let totalBytes: Int64
    let freeBytes: Int64
    let isEjectable: Bool
    let isRemovable: Bool
    let isLocal: Bool

    var id: String { path }

    /// 0...1, for the bar under the name. 0 when the size is unknown.
    var usedFraction: Double {
        guard totalBytes > 0 else { return 0 }
        let used = Double(totalBytes) - Double(max(0, freeBytes))
        return min(1, max(0, used / Double(totalBytes)))
    }
}

enum DrivesLogic {
    static func visible(_ drives: [DriveInfo]) -> [DriveInfo] {
        drives
            .filter { $0.path.hasPrefix("/Volumes/") && $0.isLocal && ($0.isEjectable || $0.isRemovable) }
            .sorted {
                let order = $0.name.localizedStandardCompare($1.name)
                return order == .orderedSame ? $0.path < $1.path : order == .orderedAscending
            }
    }

    static func ejectFailedMessage(name: String) -> String {
        "Couldn't eject “\(name)”. Quit the apps or close the files using it, then try again."
    }
}
