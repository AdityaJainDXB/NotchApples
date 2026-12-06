//
//  FriendsLogic.swift
//  Notch Apple
//
//  Messenger → Friends, the part with no screen and no network: friend codes, keys, sealing, the friendship rules and the
//  data model. The wire format is docs/FRIENDS_PROTOCOL.md; NotchWindows/src/js/services/friendscrypto.js does the same in
//  JavaScript, and both check server/room-relay/test/friends-vectors.json. Only Foundation and CryptoKit are used, so the
//  unit tests can compile this file on its own.
//

import CryptoKit
import Foundation

enum Friends {
    static let codeAlphabet = Array("0123456789ABCDEFGHJKMNPQRSTVWXYZ")
    static let codeLength = 10

    // MARK: Codes

    static func newCode() -> String {
        var rng = SystemRandomNumberGenerator()
        // 32 divides 2^64, so every character is equally likely.
        return String((0..<codeLength).map { _ in codeAlphabet[Int(rng.next() % 32)] })
    }

    /// What someone typed, as the canonical code, or nil. Case, spaces and dashes don't matter; O reads as 0, I and L as 1.
    static func normalizedCode(_ typed: String) -> String? {
        let mapped = typed.uppercased().compactMap { c -> Character? in
            switch c {
            case "-", " ", "\t", "\n", "\u{2013}", "\u{2014}": return nil
            case "O": return "0"
            case "I", "L": return "1"
            default: return c
            }
        }
        guard mapped.count == codeLength, mapped.allSatisfy({ codeAlphabet.contains($0) }) else { return nil }
        return String(mapped)
    }

    /// "ABCDE-FGHJK", for showing and for reading aloud.
    /// Group chats live in the same message table as friends, under a key no mailbox can have (mailboxes are hex).
    static func groupKey(_ id: String) -> String { "g:\(id)" }
    static func isGroupKey(_ key: String) -> Bool { key.hasPrefix("g:") }
    /// Ids come from other people, so only plain ones are accepted (they also become part of a file name's hash).
    static func isPlainID(_ id: String) -> Bool {
        !id.isEmpty && id.count <= 64 && id.unicodeScalars.allSatisfy { ($0.value >= 48 && $0.value <= 57) || ($0.value >= 65 && $0.value <= 90) || ($0.value >= 97 && $0.value <= 122) || $0 == "-" }
    }
    /// Files: 8 KB chunks (a sealed message is limited to about 16 KB by the relay), at most 250 of them.
    static let chunkSize = 8000
    static let maxChunks = 250          // 2 MB; the relay mailbox holds 4.5 MB (server/room-relay/src/friends.js)
    static let maxFileBytes = chunkSize * maxChunks
    static var maxFileText: String { "\(maxFileBytes / 1_000_000) MB" }
    static let maxGroupMembers = 20
    static let maxGroups = 30

    static func displayCode(_ code: String) -> String { "\(code.prefix(5))-\(code.dropFirst(5))" }

    /// The server's address for a code (32 hex characters); the server never sees the code itself.
    static func box(for code: String) -> String {
        hex(Data(SHA256.hash(data: Data("notchapple-friends-v1|box|\(code)".utf8)).prefix(16)))
    }

    // MARK: Small helpers

    static func hex(_ data: Data) -> String { data.map { String(format: "%02x", $0) }.joined() }
    static func b64u(_ data: Data) -> String {
        data.base64EncodedString().replacingOccurrences(of: "+", with: "-").replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: "=", with: "")
    }
    static func unb64u(_ string: String) -> Data? {
        var s = string.replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        while s.count % 4 != 0 { s += "=" }
        return Data(base64Encoded: s)
    }
    static func sha256Hex(_ data: Data) -> String { hex(Data(SHA256.hash(data: data))) }

    /// A fresh send token (32 random bytes, base64url) and the hash the server stores for it.
    static func newToken() -> (token: String, hash: String) {
        let token = b64u(Data(SymmetricKey(size: .bits256).withUnsafeBytes { Array($0) }))
        return (token, tokenHash(token))
    }
    static func tokenHash(_ token: String) -> String { sha256Hex(unb64u(token) ?? Data()) }

    // MARK: QR / link form

    /// notchapple://friend?c=CODE&k=<fingerprint>: the fingerprint lets the app check the keys the server returns.
    static func link(code: String, fingerprint: Data) -> String { "notchapple://friend?c=\(code)&k=\(b64u(fingerprint))" }

    /// A typed code, or a link made by `link`, as (code, fingerprint?).
    static func parse(_ text: String) -> (code: String, fingerprint: Data?)? {
        let t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if let comps = URLComponents(string: t), comps.scheme == "notchapple", comps.host == "friend",
           let c = comps.queryItems?.first(where: { $0.name == "c" })?.value, let code = normalizedCode(c) {
            let fp = comps.queryItems?.first(where: { $0.name == "k" })?.value.flatMap(unb64u)
            return (code, fp)
        }
        return normalizedCode(t).map { ($0, nil) }
    }
}

// MARK: - Identity

/// This install's keys and code. The private parts are 32-byte seeds.
struct FriendIdentity: Codable, Equatable {
    var code: String
    var signSeed: Data
    var dhSeed: Data

    static func generate() -> FriendIdentity {
        FriendIdentity(code: Friends.newCode(),
                       signSeed: Curve25519.Signing.PrivateKey().rawRepresentation,
                       dhSeed: Curve25519.KeyAgreement.PrivateKey().rawRepresentation)
    }

    // A damaged stored seed (not 32 bytes) used to crash the app. It now maps to a fixed key derived from the
    // damaged bytes (the same key on every read), not a new random key each time.
    private static func fixedSeed(_ d: Data, _ tag: String) -> Data { Data(SHA256.hash(data: Data(tag.utf8) + d)) }
    var signKey: Curve25519.Signing.PrivateKey {
        (try? Curve25519.Signing.PrivateKey(rawRepresentation: signSeed))
            ?? (try! Curve25519.Signing.PrivateKey(rawRepresentation: Self.fixedSeed(signSeed, "sign")))
    }
    var dhKey: Curve25519.KeyAgreement.PrivateKey {
        (try? Curve25519.KeyAgreement.PrivateKey(rawRepresentation: dhSeed))
            ?? (try! Curve25519.KeyAgreement.PrivateKey(rawRepresentation: Self.fixedSeed(dhSeed, "dh")))
    }
    var signPublic: Data { signKey.publicKey.rawRepresentation }
    var dhPublic: Data { dhKey.publicKey.rawRepresentation }
    var box: String { Friends.box(for: code) }
    var fingerprint: Data { FriendCrypto.fingerprint(sign: signPublic, dh: dhPublic) }
    var link: String { Friends.link(code: code, fingerprint: fingerprint) }
}

// MARK: - Crypto

enum FriendCrypto {
    static func fingerprint(sign: Data, dh: Data) -> Data { Data(SHA256.hash(data: sign + dh).prefix(16)) }

    /// The 60 digits two friends compare out loud (the same on both sides).
    static func safetyNumber(signA: Data, dhA: Data, signB: Data, dhB: Data) -> String {
        let a = signA + dhA, b = signB + dhB
        let (first, second) = Friends.hex(a) < Friends.hex(b) ? (a, b) : (b, a)
        let h1 = Data(SHA256.hash(data: first + second))
        let bytes = h1 + Data(SHA256.hash(data: h1))
        return (0..<12).map { i in
            let n = bytes[(i * 4)..<(i * 4 + 4)].reduce(UInt32(0)) { $0 << 8 | UInt32($1) }
            return String(format: "%05d", n % 100000)
        }.joined(separator: " ")
    }

    // MARK: Signing and the server's check

    static func sign(_ text: String, with id: FriendIdentity) -> String {
        Friends.b64u((try? id.signKey.signature(for: Data(text.utf8))) ?? Data())
    }
    static func verify(sign: Data, text: String, signature: String) -> Bool {
        guard let key = try? Curve25519.Signing.PublicKey(rawRepresentation: sign), let sig = Friends.unb64u(signature) else { return false }
        return key.isValidSignature(sig, for: Data(text.utf8))
    }
    static func authMessage(method: String, path: String, ts: String, body: String) -> String {
        "nf1\n\(method)\n\(path)\n\(ts)\n\(Friends.sha256Hex(Data(body.utf8)))"
    }
    /// The `x-nf-auth` header: "<ts>.<signature>".
    static func authHeader(_ id: FriendIdentity, method: String, path: String, ts: Int64, body: String = "") -> String {
        "\(ts).\(sign(authMessage(method: method, path: path, ts: String(ts), body: body), with: id))"
    }

    // MARK: Sealing

    private struct Inner: Codable { var b: String; var s: String }
    enum SealError: Error { case badKey }

    private static func sealKey(shared: SharedSecret, recipientBox: String, ephPublic: Data) -> SymmetricKey {
        shared.hkdfDerivedSymmetricKey(using: SHA256.self, salt: Data("notchapple-friends-v1".utf8),
                                       sharedInfo: Data("seal|\(recipientBox)|\(Friends.b64u(ephPublic))".utf8), outputByteCount: 32)
    }

    /// Seals `bodyText` (the body already serialised as JSON) to a recipient, signed by `id`.
    /// `ephSeed` and `nonce` are only for the test vectors.
    static func seal(bodyText: String, kind: String, from id: FriendIdentity, toBox: String, toDH: Data,
                     ephSeed: Data? = nil, nonce: Data? = nil) throws -> String {
        let eph = try ephSeed.map { try Curve25519.KeyAgreement.PrivateKey(rawRepresentation: $0) } ?? Curve25519.KeyAgreement.PrivateKey()
        guard let peer = try? Curve25519.KeyAgreement.PublicKey(rawRepresentation: toDH) else { throw SealError.badKey }
        let key = sealKey(shared: try eph.sharedSecretFromKeyAgreement(with: peer), recipientBox: toBox, ephPublic: eph.publicKey.rawRepresentation)
        let signature = sign("nf1-inner\n\(toBox)\n\(kind)\n\(bodyText)", with: id)
        let inner = try JSONEncoder().encode(Inner(b: bodyText, s: signature))
        let n = try nonce.map { try AES.GCM.Nonce(data: $0) } ?? AES.GCM.Nonce()
        let box = try AES.GCM.seal(inner, using: key, nonce: n, authenticating: Data("\(toBox)|\(kind)".utf8))
        return Friends.b64u(eph.publicKey.rawRepresentation + Data(n) + box.ciphertext + box.tag)
    }

    struct Opened: Equatable { var text: String; var signature: String }

    /// Opens a blob addressed to me, or nil. The caller then checks `isFrom` against the sender's key.
    static func open(blob: String, kind: String, myBox: String, dhSeed: Data) -> Opened? {
        guard let raw = Friends.unb64u(blob), raw.count >= 32 + 12 + 16,
              let mine = try? Curve25519.KeyAgreement.PrivateKey(rawRepresentation: dhSeed) else { return nil }
        let ephPublic = raw.prefix(32), nonce = raw.dropFirst(32).prefix(12), rest = raw.dropFirst(44)
        guard let peer = try? Curve25519.KeyAgreement.PublicKey(rawRepresentation: ephPublic),
              let shared = try? mine.sharedSecretFromKeyAgreement(with: peer),
              let n = try? AES.GCM.Nonce(data: nonce),
              let sealed = try? AES.GCM.SealedBox(nonce: n, ciphertext: rest.dropLast(16), tag: rest.suffix(16)),
              let plain = try? AES.GCM.open(sealed, using: sealKey(shared: shared, recipientBox: myBox, ephPublic: Data(ephPublic)), authenticating: Data("\(myBox)|\(kind)".utf8)),
              let inner = try? JSONDecoder().decode(Inner.self, from: plain) else { return nil }
        return Opened(text: inner.b, signature: inner.s)
    }

    static func isFrom(signPublic: Data, myBox: String, kind: String, opened: Opened) -> Bool {
        verify(sign: signPublic, text: "nf1-inner\n\(myBox)\n\(kind)\n\(opened.text)", signature: opened.signature)
    }
}

// MARK: - What goes inside a sealed blob

/// One shape for every body; `t` says which fields matter (see the protocol document).
struct FriendBody: Codable, Equatable {
    var t: String                  // req, acc, msg, rcpt, typing, gone, grp, gmsg, gleave, chunk, game, play
    var box: String? = nil         // req, acc: the sender's mailbox
    var from: String? = nil        // msg, rcpt, typing, gone: the sender's mailbox
    var sign: String? = nil        // req, acc: the sender's signing key (base64url)
    var dh: String? = nil          // req, acc: the sender's key-agreement key (base64url)
    var nick: String? = nil
    var token: String? = nil       // req, acc: a send token for the sender's mailbox
    var id: String? = nil
    var text: String? = nil
    var state: String? = nil       // rcpt: delivered or read
    var ts: Int64? = nil
    // Groups (grp, gmsg, gleave) and files (chunk). Older apps ignore these keys and any `t` they don't know.
    var g: String? = nil           // grp, gmsg, gleave, chunk: the group id
    var gname: String? = nil       // grp: the group's name
    var gm: [String]? = nil        // grp: every member's mailbox, including the sender's and the receiver's
    var fname: String? = nil       // chunk: the file name
    var fn: Int? = nil             // chunk: how many chunks the file has
    var fi: Int? = nil             // chunk: this chunk's position, from 0
    var fd: String? = nil          // chunk: the bytes (base64url)
    var ce: Int? = nil             // msg, gmsg, chunk: the clear epoch of the chat the sender was in; clr: the new epoch
    var ttt: TicTacToeMessage? = nil   // game: one tic-tac-toe move or invite (rules in TicTacToeLogic.swift)
    var play: PlayMessage? = nil       // play: Connect Four, Rock Paper Scissors or Battleship (rules in TwoPlayerGames.swift)

    func encoded() -> String {
        let enc = JSONEncoder()
        enc.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return String(data: (try? enc.encode(self)) ?? Data(), encoding: .utf8) ?? "{}"
    }
    static func decode(_ text: String) -> FriendBody? { try? JSONDecoder().decode(FriendBody.self, from: Data(text.utf8)) }
}

// MARK: - The data model

struct FriendRecord: Codable, Identifiable, Equatable {
    enum Status: String, Codable { case outgoing, incoming, active }
    var id: String { box }
    var box: String
    var sign: Data
    var dh: Data
    var nick: String?              // the name they gave themselves (shown as untrusted text)
    var alias: String?             // my own nickname for them
    var status: Status
    var sendToken: String?         // what I show to send to THEIR mailbox
    var myTokenHash: String?       // the hash of the token I gave them for MY mailbox, so I can revoke it
    var pendingToken: String?      // incoming request: the token they gave me, kept until I accept
    var added: Date
    var unread = 0
    var lastActivity: Date

    var fingerprint: Data { FriendCrypto.fingerprint(sign: sign, dh: dh) }
    var displayName: String {
        if let a = alias, !a.isEmpty { return a }
        if let n = nick, !n.isEmpty { return n }
        return "Friend \(Friends.hex(fingerprint).prefix(4).uppercased())"
    }
}

/// A file that came with a message. The bytes are kept apart, sealed, by FriendsStore (never in the vault itself).
struct FriendFile: Codable, Equatable {
    var name: String
    var size: Int
}

struct FriendMessage: Codable, Identifiable, Equatable {
    enum State: String, Codable { case sending, sent, delivered, read, failed }
    var id: String
    var mine: Bool
    var text: String
    var date: Date
    var state: State
    var by: String? = nil          // group chats: the mailbox of whoever sent it
    var file: FriendFile? = nil    // a file instead of (or with) text
    var ce: Int? = nil             // the chat's clear epoch when this was sent (nil from an app that predates "Clear chat")
    var kind: String? = nil        // "clear": the one line left behind by "Clear chat" ("Sam cleared this chat"); never counted as unread
    var isNotice: Bool { kind != nil }
}

/// "Clear chat" bookkeeping for one chat: the newest clear this device knows about. A message that was sent before it is dropped.
struct ClearMark: Codable, Equatable {
    var epoch: Int
    var at: Int64                  // milliseconds since 1970 on the clearer's clock (only used for messages from apps that predate clearing)
}

/// A clear I still have to deliver to some members (the app was offline, or closed before it went out). Kept across restarts.
struct PendingClear: Codable, Equatable {
    var epoch: Int
    var at: Int64
    var to: [String]               // mailboxes still to tell
}

/// A group chat. There is no group server: each message is sealed once per member and sent over the existing friend links.
struct FriendGroup: Codable, Identifiable, Equatable {
    var id: String
    var name: String
    var members: [String]          // everyone else's mailbox (not mine)
    var creator: String?           // mailbox of whoever made it, or nil if it's mine
    var unread = 0
    var lastActivity: Date
    /// Where this group's messages are kept in `FriendsVault.messages`.
    var key: String { Friends.groupKey(id) }
}

/// One person on the blocked list.
struct BlockedPerson: Identifiable, Equatable {
    var fingerprint: String
    var name: String
    var id: String { fingerprint }
}

/// Everything kept on the device (sealed on disk by FriendsStore).
struct FriendsVault: Codable, Equatable {
    var friends: [FriendRecord] = []
    var messages: [String: [FriendMessage]] = [:]    // by friend box
    var blocked: [String] = []                       // fingerprints (hex) of people I blocked
    var blockedNames: [String: String] = [:]         // fingerprint -> the name I knew them by, so the blocked list can say who it is
    var seen: [String] = []                          // recent message ids, so a repeated one is dropped
    var groups: [FriendGroup] = []
    var clears: [String: ClearMark] = [:]            // by chat key (a friend's box or "g:<id>")
    var pendingClears: [String: PendingClear] = [:]

    init() {}
    /// Written by hand so a vault saved before groups existed still loads (a missing key must not wipe every friend).
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: Keys.self)
        friends = try c.decodeIfPresent([FriendRecord].self, forKey: .friends) ?? []
        messages = try c.decodeIfPresent([String: [FriendMessage]].self, forKey: .messages) ?? [:]
        blocked = try c.decodeIfPresent([String].self, forKey: .blocked) ?? []
        // Added later: a vault saved without names loads fine and shows a short code instead.
        let names = try c.decodeIfPresent([String: String].self, forKey: .blockedNames) ?? [:]
        blockedNames = names.filter { blocked.contains($0.key) }
        seen = try c.decodeIfPresent([String].self, forKey: .seen) ?? []
        groups = try c.decodeIfPresent([FriendGroup].self, forKey: .groups) ?? []
        clears = try c.decodeIfPresent([String: ClearMark].self, forKey: .clears) ?? [:]
        pendingClears = try c.decodeIfPresent([String: PendingClear].self, forKey: .pendingClears) ?? [:]
    }
    private enum Keys: String, CodingKey { case friends, messages, blocked, blockedNames, seen, groups, clears, pendingClears }
}

// MARK: - The rules

/// The friendship rules, with no network: the client feeds it what arrived and does what it answers.
struct FriendsBook {
    var vault = FriendsVault()
    private static let seenLimit = 500

    enum RequestOutcome: Equatable {
        case ignored                    // blocked, already known, or malformed
        case added(FriendRecord)        // a new incoming request to show
        case mutual(FriendRecord)       // they asked me while I had asked them: both sides agree, friends now
    }

    func index(_ box: String) -> Int? { vault.friends.firstIndex { $0.box == box } }
    func record(_ box: String) -> FriendRecord? { index(box).map { vault.friends[$0] } }
    func isBlocked(sign: Data, dh: Data) -> Bool { vault.blocked.contains(Friends.hex(FriendCrypto.fingerprint(sign: sign, dh: dh))) }

    /// A request I sent: pending until they accept.
    mutating func addOutgoing(box: String, sign: Data, dh: Data, alias: String?, myTokenHash: String, now: Date = .now) {
        if let i = index(box) { vault.friends[i].myTokenHash = myTokenHash; return }
        vault.friends.append(FriendRecord(box: box, sign: sign, dh: dh, nick: nil, alias: alias, status: .outgoing, sendToken: nil,
                                          myTokenHash: myTokenHash, pendingToken: nil, added: now, lastActivity: now))
    }

    /// A request from someone else (already checked: signature good).
    mutating func receiveRequest(_ body: FriendBody, now: Date = .now) -> RequestOutcome {
        guard let box = body.box, let signText = body.sign, let dhText = body.dh, let token = body.token,
              let sign = Friends.unb64u(signText), let dh = Friends.unb64u(dhText), sign.count == 32, dh.count == 32 else { return .ignored }
        if isBlocked(sign: sign, dh: dh) { return .ignored }
        if let i = index(box) {
            if vault.friends[i].sign != sign || vault.friends[i].dh != dh { return .ignored }   // same address, different keys: never accepted silently
            switch vault.friends[i].status {
            case .outgoing:                              // we asked each other: that is agreement from both sides
                vault.friends[i].status = .active; vault.friends[i].sendToken = token; vault.friends[i].nick = Self.clean(body.nick); vault.friends[i].lastActivity = now
                return .mutual(vault.friends[i])
            case .incoming: return .ignored
            case .active:
                // A friend I still have asks again with the same keys: they lost their list (a reinstall, a wiped Mac) and could
                // not add me back (issue #104). Show it as a request again; Accept sends them a fresh token and we are friends again.
                vault.friends[i].status = .incoming; vault.friends[i].pendingToken = token; vault.friends[i].nick = Self.clean(body.nick)
                vault.friends[i].lastActivity = now
                return .added(vault.friends[i])
            }
        }
        let r = FriendRecord(box: box, sign: sign, dh: dh, nick: Self.clean(body.nick), alias: nil, status: .incoming, sendToken: nil,
                             myTokenHash: nil, pendingToken: token, added: now, lastActivity: now)
        vault.friends.append(r)
        return .added(r)
    }

    /// I press Accept: they get a token for my mailbox; I get to use the one they sent.
    mutating func accept(box: String, myTokenHash: String, now: Date = .now) -> FriendRecord? {
        guard let i = index(box), vault.friends[i].status == .incoming, let token = vault.friends[i].pendingToken else { return nil }
        vault.friends[i].status = .active; vault.friends[i].sendToken = token; vault.friends[i].pendingToken = nil
        vault.friends[i].myTokenHash = myTokenHash; vault.friends[i].lastActivity = now
        return vault.friends[i]
    }

    /// They accepted my request (the body is already checked against the keys I pinned when I added them).
    mutating func receiveAcceptance(_ body: FriendBody, now: Date = .now) -> FriendRecord? {
        guard let box = body.box, let i = index(box), vault.friends[i].status == .outgoing, let token = body.token,
              let sign = body.sign.flatMap(Friends.unb64u), let dh = body.dh.flatMap(Friends.unb64u),
              sign == vault.friends[i].sign, dh == vault.friends[i].dh else { return nil }
        vault.friends[i].status = .active; vault.friends[i].sendToken = token
        vault.friends[i].nick = Self.clean(body.nick) ?? vault.friends[i].nick; vault.friends[i].lastActivity = now
        return vault.friends[i]
    }

    /// A message from an active friend. Returns it if new.
    mutating func receiveMessage(from box: String, id: String, text: String, ts: Int64?, now: Date = .now, ce: Int? = nil) -> FriendMessage? {
        guard let i = index(box), vault.friends[i].status == .active, !id.isEmpty, id.count <= 64, !text.isEmpty, text.count <= 2000 else { return nil }
        if vault.seen.contains(id) { return nil }
        let date = ts.map { min(Date(timeIntervalSince1970: Double($0) / 1000), now) } ?? now
        if isStale(key: box, ce: ce, date: date) { return nil }          // sent before the chat was cleared
        vault.seen.append(id); if vault.seen.count > Self.seenLimit { vault.seen.removeFirst(vault.seen.count - Self.seenLimit) }
        var m = FriendMessage(id: id, mine: false, text: text, date: date, state: .delivered)
        m.ce = ce
        vault.messages[box, default: []].append(m)
        vault.friends[i].unread += 1; vault.friends[i].lastActivity = now
        return m
    }

    /// The line shown (and notified) when a friend challenges me to a two-player game.
    static func challengeLine(name: String, game: String) -> String { "🎮 \(name) challenged you to \(game)" }

    /// A friend's game invite as a message in their chat, so it counts as unread like any message and moves them up the list. Returns it
    /// if new (the same invite arriving twice is dropped). The Accept button is the game card shown with the chat.
    mutating func receiveChallenge(from box: String, gid: String, game: String, now: Date = .now) -> FriendMessage? {
        guard let f = record(box), !gid.isEmpty else { return nil }
        let text = Self.challengeLine(name: f.displayName, game: game) + ". Press Accept below to play."
        return receiveMessage(from: box, id: String("ch-\(gid)".prefix(64)), text: text, ts: nil, now: now)
    }

    mutating func addMine(to box: String, id: String, text: String, now: Date = .now) {
        var m = FriendMessage(id: id, mine: true, text: text, date: now, state: .sending)
        m.ce = epoch(box)
        vault.messages[box, default: []].append(m)
        if let i = index(box) { vault.friends[i].lastActivity = now }
    }

    /// Moves one of my messages forward (sending → sent → delivered → read); it never goes backwards, except to failed.
    mutating func setState(box: String, id: String, _ state: FriendMessage.State) {
        guard var list = vault.messages[box], let i = list.firstIndex(where: { $0.id == id && $0.mine }) else { return }
        func rank(_ s: FriendMessage.State) -> Int { switch s { case .failed, .sending: 0; case .sent: 1; case .delivered: 2; case .read: 3 } }
        if state == .failed ? list[i].state == .sending : rank(state) > rank(list[i].state) { list[i].state = state; vault.messages[box] = list }
    }


    // MARK: Files and groups

    /// A file's name comes from the sender: one line, no folders, no control characters.
    static func cleanFileName(_ raw: String?) -> String? {
        guard let raw else { return nil }
        let last = raw.split(whereSeparator: { $0 == "/" || $0 == "\\" }).last.map(String.init) ?? ""
        let s = String(last.unicodeScalars.filter { !$0.properties.isDefaultIgnorableCodePoint && !CharacterSet.controlCharacters.contains($0) }.map(Character.init))
            .trimmingCharacters(in: .whitespaces)
        if s.isEmpty || s == "." || s == ".." { return nil }
        return String(s.prefix(80))
    }

    func group(_ key: String) -> FriendGroup? { vault.groups.first { $0.key == key } }
    func groupIndex(_ key: String) -> Int? { vault.groups.firstIndex { $0.key == key } }

    /// I make a group out of friends I already have. Returns nil if it isn't allowed.
    mutating func createGroup(name: String, members: [String], id: String = UUID().uuidString, now: Date = .now) -> FriendGroup? {
        let people = Array(Set(members)).filter { record($0)?.status == .active }
        guard !people.isEmpty, people.count < Friends.maxGroupMembers, vault.groups.count < Friends.maxGroups, Friends.isPlainID(id) else { return nil }
        let g = FriendGroup(id: id, name: Self.clean(name.replacingOccurrences(of: "\n", with: " ")) ?? "Group", members: people.sorted(), creator: nil, lastActivity: now)
        vault.groups.append(g)
        return g
    }

    /// I add some of my friends to a group I'm in, whoever made it. Returns the people actually added (none if it isn't allowed).
    mutating func addToGroup(_ key: String, members: [String]) -> [String] {
        guard let gi = groupIndex(key) else { return [] }
        let fresh = Array(Set(members)).filter { record($0)?.status == .active && !vault.groups[gi].members.contains($0) }.sorted()
        guard !fresh.isEmpty, vault.groups[gi].members.count + fresh.count < Friends.maxGroupMembers else { return [] }
        vault.groups[gi].members = (vault.groups[gi].members + fresh).sorted()
        return fresh
    }

    /// An invite or a change from a friend. It must list me. The person who made the group can change it; any other member can only add people.
    mutating func receiveGroup(from box: String, _ body: FriendBody, myBox: String, now: Date = .now) -> FriendGroup? {
        guard record(box)?.status == .active, let id = body.g, Friends.isPlainID(id), let all = body.gm,
              all.count <= Friends.maxGroupMembers, all.contains(myBox), all.contains(box), all.allSatisfy({ !$0.isEmpty && $0.count <= 64 }) else { return nil }
        let others = Array(Set(all)).filter { $0 != myBox }.sorted()
        let name = Self.clean(body.gname) ?? "Group"
        if let i = groupIndex(Friends.groupKey(id)) {
            if vault.groups[i].creator == box {
                vault.groups[i].name = name; vault.groups[i].members = others
                return vault.groups[i]
            }
            // Any other member may only ADD people (their own friends): the list must keep everyone already in, and the name stays.
            guard vault.groups[i].members.contains(box), Set(vault.groups[i].members).isSubset(of: Set(others)) else { return nil }
            vault.groups[i].members = others
            return vault.groups[i]
        }
        guard vault.groups.count < Friends.maxGroups else { return nil }
        let g = FriendGroup(id: id, name: name, members: others, creator: box, lastActivity: now)
        vault.groups.append(g)
        return g
    }

    /// A message in a group, from a member who is one of my friends. Returns it if new.
    mutating func receiveGroupMessage(from box: String, group id: String, id msgID: String, text: String, ts: Int64?, now: Date = .now, ce: Int? = nil) -> FriendMessage? {
        let key = Friends.groupKey(id)
        guard let gi = groupIndex(key), vault.groups[gi].members.contains(box), record(box)?.status == .active,
              Friends.isPlainID(msgID), !text.isEmpty, text.count <= 2000, !vault.seen.contains(msgID) else { return nil }
        let date = ts.map { min(Date(timeIntervalSince1970: Double($0) / 1000), now) } ?? now
        if isStale(key: key, ce: ce, date: date) { return nil }
        remember(msgID)
        var m = FriendMessage(id: msgID, mine: false, text: text, date: date, state: .delivered)
        m.by = box; m.ce = ce
        vault.messages[key, default: []].append(m)
        vault.groups[gi].unread += 1; vault.groups[gi].lastActivity = now
        return m
    }

    /// A finished file, from a friend (one to one, or `group` if it came into a group).
    mutating func receiveFile(from box: String, group: String?, id: String, name: String, size: Int, ts: Int64? = nil, now: Date = .now, ce: Int? = nil) -> FriendMessage? {
        guard record(box)?.status == .active, Friends.isPlainID(id), size > 0, size <= Friends.maxFileBytes,
              let name = Self.cleanFileName(name), !vault.seen.contains(id) else { return nil }
        if isStale(key: group.map(Friends.groupKey) ?? box, ce: ce, date: ts.map { min(Date(timeIntervalSince1970: Double($0) / 1000), now) } ?? now) { return nil }
        var m = FriendMessage(id: id, mine: false, text: "", date: now, state: .delivered)
        m.file = FriendFile(name: name, size: size); m.ce = ce
        if let group {
            let key = Friends.groupKey(group)
            guard let gi = groupIndex(key), vault.groups[gi].members.contains(box) else { return nil }
            m.by = box
            remember(id)
            vault.messages[key, default: []].append(m)
            vault.groups[gi].unread += 1; vault.groups[gi].lastActivity = now
        } else {
            guard let i = index(box) else { return nil }
            remember(id)
            vault.messages[box, default: []].append(m)
            vault.friends[i].unread += 1; vault.friends[i].lastActivity = now
        }
        return m
    }

    // MARK: Clear chat
    //
    // Every chat has a clear epoch (0 until it is first cleared). A clear raises it; every message carries the epoch its sender was in
    // (`ce`). A message from before the newest clear is dropped, one from after it is kept, wherever and whenever it arrives, so a
    // clear and a message that cross each other can never bring old messages back. Messages from an app that predates clearing carry
    // no epoch; for those the time the clear was made decides. See docs/FRIENDS_PROTOCOL.md, "Clear chat".

    static let maxEpoch = 1_000_000

    func epoch(_ key: String) -> Int { vault.clears[key]?.epoch ?? 0 }

    /// True when a message was sent before the newest clear of this chat (so it must not be shown).
    func isStale(key: String, ce: Int?, date: Date) -> Bool {
        guard let mark = vault.clears[key] else { return false }
        if let ce { return ce < mark.epoch }
        return Int64(date.timeIntervalSince1970 * 1000) <= mark.at
    }

    struct ClearOutcome: Equatable {
        var key: String
        var epoch: Int
        var at: Int64
        var files: [String]            // ids of saved files that were in the chat (the caller deletes the bytes)
    }

    private func clearableKey(_ key: String) -> Bool {
        Friends.isGroupKey(key) ? group(key) != nil : record(key)?.status == .active
    }

    /// I clear a chat: everything in it goes, for me, and a single line says so. The caller then tells the others (see `PendingClear`).
    mutating func clearChat(_ key: String, now: Date = .now) -> ClearOutcome? {
        guard clearableKey(key) else { return nil }
        let old = vault.messages[key] ?? []
        let next = min(Self.maxEpoch, max(epoch(key), old.compactMap(\.ce).max() ?? 0) + 1)
        let at = Int64(now.timeIntervalSince1970 * 1000)
        vault.clears[key] = ClearMark(epoch: next, at: at)
        var notice = FriendMessage(id: "clear-\(next)", mine: true, text: "You cleared this chat", date: now, state: .sent)
        notice.ce = next; notice.kind = "clear"
        vault.messages[key] = [notice]
        resetCounts(key, now: now)
        return ClearOutcome(key: key, epoch: next, at: at, files: old.filter { $0.file != nil }.map(\.id))
    }

    /// A clear from a friend (already checked: signature good). Returns what was removed, or nil if it was refused or already applied.
    /// In a group, any member who is one of my friends may clear it for everyone.
    mutating func receiveClear(from box: String, _ body: FriendBody, now: Date = .now) -> ClearOutcome? {
        guard body.t == "clr", record(box)?.status == .active, let epoch = body.ce, epoch >= 1, epoch <= Self.maxEpoch else { return nil }
        let key: String
        if let g = body.g {
            guard Friends.isPlainID(g), let gi = groupIndex(Friends.groupKey(g)), vault.groups[gi].members.contains(box) else { return nil }
            key = Friends.groupKey(g)
        } else { key = box }
        guard epoch > self.epoch(key) else { return nil }                      // already applied, or an older clear arriving late
        let nowMs = Int64(now.timeIntervalSince1970 * 1000)
        let at = min(body.ts ?? nowMs, nowMs)
        let old = vault.messages[key] ?? []
        // What survives: messages sent after the clear (they may have overtaken it), and nothing else.
        let kept = old.filter { m in
            if let ce = m.ce { return ce >= epoch }
            return !m.mine && Int64(m.date.timeIntervalSince1970 * 1000) > at
        }
        let name = record(box)?.displayName ?? "Someone"
        vault.clears[key] = ClearMark(epoch: epoch, at: at)
        var notice = FriendMessage(id: "clear-\(epoch)", mine: false, text: "\(name) cleared this chat", date: now, state: .delivered)
        notice.ce = epoch; notice.kind = "clear"
        vault.messages[key] = [notice] + kept
        resetCounts(key, now: now)
        let keptIDs = Set(kept.map(\.id))
        return ClearOutcome(key: key, epoch: epoch, at: at, files: old.filter { $0.file != nil && !keptIDs.contains($0.id) }.map(\.id))
    }

    /// Unread count and activity time follow what is left in the chat; nothing about the old messages survives in them.
    private mutating func resetCounts(_ key: String, now: Date) {
        let unread = (vault.messages[key] ?? []).filter { !$0.mine && !$0.isNotice }.count
        if Friends.isGroupKey(key) { if let gi = groupIndex(key) { vault.groups[gi].unread = unread; vault.groups[gi].lastActivity = now } }
        else if let i = index(key) { vault.friends[i].unread = unread; vault.friends[i].lastActivity = now }
    }

    /// Writes down that these members still have to be told about a clear (kept across restarts until each one has it).
    mutating func queueClear(_ key: String, epoch: Int, at: Int64, to boxes: [String]) {
        var p = vault.pendingClears[key]
        if let have = p, have.epoch > epoch { return }
        if p == nil || p!.epoch < epoch { p = PendingClear(epoch: epoch, at: at, to: []) }
        p!.to = Array(Set(p!.to + boxes)).sorted()
        vault.pendingClears[key] = p
    }
    /// One member has the clear (or can never get it): stop trying for them.
    mutating func clearDelivered(_ key: String, epoch: Int, to box: String) {
        guard var p = vault.pendingClears[key], p.epoch == epoch else { return }
        p.to.removeAll { $0 == box }
        vault.pendingClears[key] = p.to.isEmpty ? nil : p
    }

    /// The tag a message carries on the relay so a clear can take back what is still queued: opaque, and different for every
    /// friend link, so the relay cannot tell that two mailboxes' messages belong to one group.
    static func chatTag(token: String, key: String) -> String {
        String(Friends.sha256Hex(Data("notchapple-clear-v1|\(token)|\(key)".utf8)).prefix(32))
    }

    private mutating func remember(_ id: String) {
        vault.seen.append(id)
        if vault.seen.count > Self.seenLimit { vault.seen.removeFirst(vault.seen.count - Self.seenLimit) }
    }

    /// My own message in a group (text, or a file when `file` is set).
    mutating func addMineToGroup(_ key: String, id: String, text: String, file: FriendFile? = nil, now: Date = .now) {
        guard let gi = groupIndex(key) else { return }
        var m = FriendMessage(id: id, mine: true, text: text, date: now, state: .sending)
        m.file = file; m.ce = epoch(key)
        vault.messages[key, default: []].append(m)
        vault.groups[gi].lastActivity = now
    }

    /// My own file in a one to one chat.
    mutating func addMineFile(to box: String, id: String, file: FriendFile, now: Date = .now) {
        var m = FriendMessage(id: id, mine: true, text: "", date: now, state: .sending)
        m.file = file; m.ce = epoch(box)
        vault.messages[box, default: []].append(m)
        if let i = index(box) { vault.friends[i].lastActivity = now }
    }

    /// A member says they left.
    mutating func receiveLeave(from box: String, group id: String) {
        guard let gi = groupIndex(Friends.groupKey(id)) else { return }
        vault.groups[gi].members.removeAll { $0 == box }
    }

    /// I leave (or the group is deleted): it and its history go. Returns the ids of files that were in it.
    @discardableResult
    mutating func leaveGroup(_ key: String) -> [String] {
        let files = (vault.messages[key] ?? []).filter { $0.file != nil }.map(\.id)
        vault.groups.removeAll { $0.key == key }; vault.messages[key] = nil
        vault.clears[key] = nil; vault.pendingClears[key] = nil
        return files
    }

    mutating func markGroupRead(_ key: String) { if let i = groupIndex(key) { vault.groups[i].unread = 0 } }

    mutating func markRead(box: String) { if let i = index(box) { vault.friends[i].unread = 0 } }
    mutating func setAlias(box: String, _ alias: String?) { if let i = index(box) { vault.friends[i].alias = Self.clean(alias) } }

    /// Blocks someone: they leave the list, their fingerprint is remembered, and their conversation is deleted.
    mutating func block(box: String) {
        guard let i = index(box) else { return }
        let fp = Friends.hex(vault.friends[i].fingerprint)
        if !vault.blocked.contains(fp) { vault.blocked.append(fp) }
        vault.blockedNames[fp] = vault.friends[i].displayName
        vault.friends.remove(at: i); vault.messages[box] = nil; vault.clears[box] = nil; vault.pendingClears[box] = nil
    }
    mutating func remove(box: String) { vault.friends.removeAll { $0.box == box }; vault.messages[box] = nil; vault.clears[box] = nil; vault.pendingClears[box] = nil }
    mutating func unblockAll() { vault.blocked = []; vault.blockedNames = [:] }

    /// Unblocks one person, by the fingerprint in the blocked list. They can then send a request again, or be added by their code.
    mutating func unblock(fingerprint fp: String) { vault.blocked.removeAll { $0 == fp }; vault.blockedNames[fp] = nil }

    /// The blocked list for display: who, and the fingerprint to unblock them by.
    var blockedPeople: [BlockedPerson] {
        vault.blocked.map { fp in BlockedPerson(fingerprint: fp, name: vault.blockedNames[fp] ?? "Someone you blocked (\(fp.prefix(4).uppercased()))") }
    }

    /// Names are shown to the person who received them, so keep them short, single-line and free of control characters.
    static func clean(_ raw: String?) -> String? {
        guard let raw else { return nil }
        let s = String(raw.unicodeScalars.filter { !$0.properties.isDefaultIgnorableCodePoint && !CharacterSet.controlCharacters.contains($0) }.map(Character.init))
            .trimmingCharacters(in: .whitespaces)
        return s.isEmpty ? nil : String(s.prefix(32))
    }
}
