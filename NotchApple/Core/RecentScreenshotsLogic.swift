//
//  RecentScreenshotsLogic.swift
//  Notch Apple
//
//  The "Recent screenshots" row on the Shelf: which folder macOS saves screenshots to, and which files in it
//  are screenshots. A file counts only when macOS tagged it as a screen capture (the
//  com.apple.metadata:kMDItemIsScreenCapture attribute), so the row works in every language, where the
//  "Screenshot …" file name is translated. Nothing is copied, stored or sent anywhere.
//

import Foundation

struct ScreenshotFile: Equatable, Identifiable {
    let url: URL
    let created: Date
    let isScreenCapture: Bool

    var id: String { url.path }
}

enum RecentScreenshotsLogic {
    static let limit = 6
    static let imageExtensions: Set<String> = ["png", "jpg", "jpeg", "heic", "tiff", "tif", "gif", "pdf"]
    static let screenCaptureAttribute = "com.apple.metadata:kMDItemIsScreenCapture"

    /// The folder from `defaults read com.apple.screencapture location`, or the Desktop when that is unset or gone.
    static func folder(location: String?, home: URL, exists: (URL) -> Bool) -> URL {
        let desktop = home.appendingPathComponent("Desktop", isDirectory: true)
        guard var path = location?.trimmingCharacters(in: .whitespacesAndNewlines), !path.isEmpty else { return desktop }
        if path == "~" { path = home.path } else if path.hasPrefix("~/") { path = home.path + path.dropFirst() }
        guard path.hasPrefix("/") else { return desktop }
        let url = URL(fileURLWithPath: path, isDirectory: true)
        return exists(url) ? url : desktop
    }

    /// The newest screenshots first, at most `limit`.
    static func recent(_ files: [ScreenshotFile], limit: Int = limit) -> [ScreenshotFile] {
        Array(files
            .filter { $0.isScreenCapture && !$0.url.lastPathComponent.hasPrefix(".") && imageExtensions.contains($0.url.pathExtension.lowercased()) }
            .sorted { $0.created == $1.created ? $0.url.path < $1.url.path : $0.created > $1.created }
            .prefix(max(0, limit)))
    }
}
