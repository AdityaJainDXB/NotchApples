import Foundation

/// Marks a file that came from another person (a nearby Messenger peer, a Friends chat) with macOS's download flag,
/// so Finder's "downloaded from the internet" check and Gatekeeper still run when it is opened.
enum FileQuarantine {
    static let attribute = "com.apple.quarantine"

    /// 0083 = downloaded, user approval needed. The rest is a hex time, the sending app and a file id.
    static func value(now: Date = Date(), agent: String = "Notch Apple") -> String {
        "0083;" + String(UInt32(now.timeIntervalSince1970), radix: 16) + ";" + agent + ";"
    }

    /// Returns false if the flag could not be written. Callers still hand over the file: the flag is an extra safety check.
    @discardableResult
    static func mark(_ url: URL) -> Bool {
        let text = value()
        return text.withCString { setxattr(url.path, attribute, $0, strlen($0), 0, 0) } == 0
    }

    static func isMarked(_ url: URL) -> Bool { getxattr(url.path, attribute, nil, 0, 0, 0) >= 0 }
}
