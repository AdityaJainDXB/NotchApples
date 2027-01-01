//
//  UnreadableFile.swift
//  Notch Apple
//
//  A saved list that cannot be read (damaged, or written by a newer version) would be replaced by the next save.
//  This puts a copy next to it first, so nothing is lost for good. One copy a day.
//

import Foundation

enum UnreadableFile {
    static func keepCopy(of url: URL) {
        let fm = FileManager.default
        guard fm.fileExists(atPath: url.path) else { return }
        let copy = url.deletingPathExtension().appendingPathExtension("unreadable-\(Int(Date().timeIntervalSince1970 / 86_400)).json")
        if !fm.fileExists(atPath: copy.path) { try? fm.copyItem(at: url, to: copy) }
        try? fm.setAttributes([.posixPermissions: 0o600], ofItemAtPath: copy.path)
    }
}
