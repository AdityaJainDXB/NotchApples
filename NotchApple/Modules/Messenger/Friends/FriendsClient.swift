//
//  FriendsClient.swift
//  Notch Apple
//
//  Messenger → Friends, the network side. It keeps one WebSocket to this Mac's mailbox on Notch Apple's relay
//  (server/room-relay, src/friends.js), turns what arrives into FriendsBook changes, and does the HTTP calls for adding,
//  accepting, sending and removing. Everything leaves the Mac sealed (FriendCrypto); the server only sees random IDs.
//  Off until you open Messenger → Friends for the first time. The format is docs/FRIENDS_PROTOCOL.md.
//

import AppKit
import Foundation
import SwiftUI

@MainActor
final class FriendsClient: ObservableObject {
    static let shared = FriendsClient()

    enum Link: Equatable { case off, connecting, online, problem(String) }

    /// Switched on the first time Friends is opened; from then on the app connects at launch.
    @AppStorage("friends.active") var active = false
    @AppStorage("friends.nick") var nick = ""
    @AppStorage("friends.receipts") var receipts = true

    @Published private(set) var link: Link = .off
    @Published private(set) var book = FriendsBook()
    @Published private(set) var typing: Set<String> = []
    /// Tic-tac-toe games with friends, by friend box. Kept in memory only: a game ends when the app quits.
    @Published private(set) var games: [String: TicTacToeGame] = [:]
    /// The friend whose chat is on screen right now (so their messages don't pile up as unread).
    var viewing: String?

    private(set) var identity: FriendIdentity
    private let store = FriendsStore.shared
    private let base = URL(string: "https://notchapple-rooms.adityajain1225.workers.dev")!
    private var socket: URLSessionWebSocketTask?
    private var session = URLSession(configuration: .ephemeral)
    private var lastTs: Int64 = 0
    private var attempt = 0
    private var reconnectWork: Task<Void, Never>?
    private var saveWork: Task<Void, Never>?
    private var lastTypingSent: [String: Date] = [:]
    private var readSent = Set<String>()
    private var claimed = false

    private init() {
        identity = store.identity()
        book.vault = store.load()
    }

    var displayNick: String { nick.trimmingCharacters(in: .whitespaces).isEmpty ? MessengerIdentity.shared.handle : nick }
    var incoming: [FriendRecord] { book.vault.friends.filter { $0.status == .incoming }.sorted { $0.added < $1.added } }
    var pending: [FriendRecord] { book.vault.friends.filter { $0.status == .outgoing }.sorted { $0.added < $1.added } }
    var friends: [FriendRecord] { book.vault.friends.filter { $0.status == .active }.sorted { $0.lastActivity > $1.lastActivity } }
    func messages(_ box: String) -> [FriendMessage] { book.vault.messages[box] ?? [] }
    var totalUnread: Int { book.vault.friends.reduce(0) { $0 + $1.unread } + book.vault.groups.reduce(0) { $0 + $1.unread } + incoming.count }
    var groups: [FriendGroup] { book.vault.groups.sorted { $0.lastActivity > $1.lastActivity } }
    func group(_ key: String) -> FriendGroup? { book.group(key) }
    /// Who sent a group message, as a name (a person who isn't my friend can't send into a group, so this is nearly always known).
    func name(ofBox box: String?) -> String { box.flatMap { book.record($0)?.displayName } ?? "Someone" }
    /// Members of a group that I can't reach (not my friends), who won't get what I send and whose messages I won't see.
    func unreachable(_ g: FriendGroup) -> Int { g.members.filter { book.record($0)?.status != .active }.count }

    // MARK: Starting and stopping

    func startIfActive() { if active { connect() } }

    /// Called when the Friends screen first opens.
    func activate() { active = true; connect() }

    func connect() {
        guard socket == nil else { return }
        reconnectWork?.cancel()
        link = .connecting
        Task {
            if !claimed { guard await claim() else { scheduleReconnect(); return } }
            openSocket()
        }
        if !watchingWake {
            watchingWake = true
            NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.didWakeNotification, object: nil, queue: .main) { [weak self] _ in
                Task { @MainActor in self?.wake() }
            }
        }
    }
    private var watchingWake = false

    func disconnect() {
        reconnectWork?.cancel(); socket?.cancel(with: .goingAway, reason: nil); socket = nil; link = .off
    }

    private func wake() { if active { socket?.cancel(with: .goingAway, reason: nil); socket = nil; attempt = 0; connect() } }

    private func scheduleReconnect() {
        socket = nil
        attempt += 1
        let delay = min(60.0, pow(2.0, Double(min(attempt, 6))))
        reconnectWork?.cancel()
        reconnectWork = Task { [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
            guard !Task.isCancelled else { return }
            await MainActor.run { self?.connect() }
        }
    }

    // MARK: HTTP

    private func nextTs() -> Int64 { lastTs = max(Int64(Date().timeIntervalSince1970 * 1000), lastTs + 1); return lastTs }

    private func call(_ method: String, _ path: String, body: [String: Any]? = nil, owner: Bool = false) async -> (status: Int, json: [String: Any]) {
        var req = URLRequest(url: base.appendingPathComponent(String(path.dropFirst())))
        req.httpMethod = method
        req.timeoutInterval = 20
        var text = ""
        if let body, let data = try? JSONSerialization.data(withJSONObject: body, options: [.sortedKeys]) {
            text = String(decoding: data, as: UTF8.self)
            req.httpBody = data
            req.setValue("application/json", forHTTPHeaderField: "content-type")
        }
        if owner {
            req.setValue(identity.box, forHTTPHeaderField: "x-nf-box")
            req.setValue(FriendCrypto.authHeader(identity, method: method, path: path, ts: nextTs(), body: text), forHTTPHeaderField: "x-nf-auth")
        }
        do {
            let (data, res) = try await session.data(for: req)
            let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
            return ((res as? HTTPURLResponse)?.statusCode ?? 0, json)
        } catch { return (0, [:]) }
    }

    private func explain(_ status: Int, _ json: [String: Any]) -> String {
        switch status {
        case 0: return "Can't reach the server. Check your internet connection."
        case 404 where json["error"] as? String == "Not found" || json.isEmpty:
            return "Friends isn't switched on at the server yet: the Notch Apple rooms relay needs updating (its owner deploys it)."
        case 429: return "Too many tries. Wait a minute and try again."
        case 507: return "Their mailbox is full."
        default: return (json["error"] as? String) ?? "Something went wrong (\(status))."
        }
    }

    /// Registers this Mac's keys for its mailbox (safe to repeat).
    private func claim() async -> Bool {
        let r = await call("POST", "/f/claim", body: ["box": identity.box, "sign": Friends.b64u(identity.signPublic), "dh": Friends.b64u(identity.dhPublic)], owner: true)
        if r.status == 200 { claimed = true; return true }
        link = .problem(explain(r.status, r.json))
        return false
    }

    // MARK: The socket

    private func openSocket() {
        let path = "/f/ws/\(identity.box)"
        var comps = URLComponents(url: base, resolvingAgainstBaseURL: false)!
        comps.scheme = "wss"; comps.path = path
        comps.queryItems = [URLQueryItem(name: "a", value: FriendCrypto.authHeader(identity, method: "GET", path: path, ts: nextTs()))]
        guard let url = comps.url else { return }
        let task = session.webSocketTask(with: url)
        socket = task
        task.resume()
        listen(task)
        heartbeat(task)
    }

    private func listen(_ task: URLSessionWebSocketTask) {
        task.receive { [weak self] result in
            Task { @MainActor in
                guard let self, task === self.socket else { return }
                switch result {
                case .success(let message):
                    if case .string(let text) = message { await self.handle(text) }
                    self.listen(task)
                case .failure:
                    self.link = .connecting
                    self.scheduleReconnect()
                }
            }
        }
    }

    private func heartbeat(_ task: URLSessionWebSocketTask) {
        Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 25_000_000_000)
                guard let self, await self.socket === task else { return }
                task.send(.string("ping")) { _ in }
            }
        }
    }

    private func handle(_ text: String) async {
        guard text != "pong", let obj = (try? JSONSerialization.jsonObject(with: Data(text.utf8))) as? [String: Any], let type = obj["type"] as? String else { return }
        var acks: [Int] = []
        switch type {
        case "hello":
            attempt = 0; link = .online
            for item in (obj["requests"] as? [[String: Any]] ?? []) { if let id = item["id"] as? Int, let blob = item["blob"] as? String { processRequest(blob); acks.append(id) } }
            for item in (obj["queue"] as? [[String: Any]] ?? []) { if let id = item["id"] as? Int, let blob = item["blob"] as? String { await processMessage(blob); acks.append(id) } }
            Task { await flushClears() }
        case "req": if let id = obj["id"] as? Int, let blob = obj["blob"] as? String { processRequest(blob); acks.append(id) }
        case "msg": if let id = obj["id"] as? Int, let blob = obj["blob"] as? String { await processMessage(blob); acks.append(id) }
        case "live": if let blob = obj["blob"] as? String { processLive(blob) }
        default: break
        }
        if !acks.isEmpty, let data = try? JSONSerialization.data(withJSONObject: ["ack": acks]) { socket?.send(.string(String(decoding: data, as: UTF8.self))) { _ in } }
        persist()
    }

    // MARK: What arrives

    private func processRequest(_ blob: String) {
        guard let opened = FriendCrypto.open(blob: blob, kind: "req", myBox: identity.box, dhSeed: identity.dhSeed),
              let body = FriendBody.decode(opened.text), body.t == "req", let signText = body.sign, let sign = Friends.unb64u(signText),
              FriendCrypto.isFrom(signPublic: sign, myBox: identity.box, kind: "req", opened: opened) else { return }
        switch book.receiveRequest(body) {
        case .added(let r):
            MessengerNotifier.shared.friendEvent(title: "Friend request", body: "\(r.displayName) wants to be friends.", id: "req-\(r.box)")
        case .mutual(let r):
            MessengerNotifier.shared.friendEvent(title: "You're friends", body: "You and \(r.displayName) are now friends.", id: "mutual-\(r.box)")
        case .ignored: break
        }
    }

    private func sender(of body: FriendBody) -> FriendRecord? { (body.from ?? body.box).flatMap { book.record($0) } }

    private func openFromFriend(_ blob: String) -> (FriendBody, FriendRecord)? {
        guard let opened = FriendCrypto.open(blob: blob, kind: "msg", myBox: identity.box, dhSeed: identity.dhSeed),
              let body = FriendBody.decode(opened.text), let friend = sender(of: body),
              FriendCrypto.isFrom(signPublic: friend.sign, myBox: identity.box, kind: "msg", opened: opened) else { return nil }
        return (body, friend)
    }

    private func processMessage(_ blob: String) async {
        guard let (body, friend) = openFromFriend(blob) else { return }
        switch body.t {
        case "acc":
            if let r = book.receiveAcceptance(body) {
                MessengerNotifier.shared.friendEvent(title: "Friend request accepted", body: "\(r.displayName) accepted. You can chat now.", id: "acc-\(r.box)")
            }
        case "msg":
            guard let id = body.id, let text = body.text, let m = book.receiveMessage(from: friend.box, id: id, text: text, ts: body.ts, ce: body.ce) else { return }
            if viewing == friend.box { book.markRead(box: friend.box) }
            else { MessengerNotifier.shared.friendMessage(from: friend.displayName, box: friend.box, text: m.text, id: id) }
            if receipts { sendReceipt(to: friend, id: id, state: viewing == friend.box ? "read" : "delivered") }
            typing.remove(friend.box)
        case "rcpt":
            if let id = body.id, let state = body.state { book.setState(box: friend.box, id: id, state == "read" ? .read : .delivered) }
        case "gone":
            games[friend.box] = nil; plays[friend.box] = nil
            book.remove(box: friend.box)
        case "grp":
            let known = body.g.map { book.group(Friends.groupKey($0)) != nil } ?? true
            if let g = book.receiveGroup(from: friend.box, body, myBox: identity.box), !known {
                MessengerNotifier.shared.friendEvent(title: "New group", body: "\(friend.displayName) added you to \(g.name).", id: "grp-\(g.id)")
            }
        case "gmsg":
            guard let gid = body.g, let id = body.id, let text = body.text,
                  let m = book.receiveGroupMessage(from: friend.box, group: gid, id: id, text: text, ts: body.ts, ce: body.ce), let g = book.group(Friends.groupKey(gid)) else { return }
            if viewing == g.key { book.markGroupRead(g.key) }
            else { MessengerNotifier.shared.friendMessage(from: "\(friend.displayName) in \(g.name)", box: g.key, text: m.text, id: id) }
        case "gleave":
            if let gid = body.g { book.receiveLeave(from: friend.box, group: gid) }
        case "chunk":
            receiveChunk(body, from: friend)
        case "clr":
            // "Clear chat" from the other side (or a group member). Apps from before it was added never reach this line: they ignore the unknown type.
            if let out = book.receiveClear(from: friend.box, body) { forget(out) }
        case "game":
            if let m = body.ttt { applyGame(m, from: friend.box, in: friend.box) }
        case "play":
            if let m = body.play { play(friend.box).receive(m, from: friend.box) }
        default: break
        }
    }

    private func processLive(_ blob: String) {
        guard let (body, friend) = openFromFriend(blob), body.t == "typing" else { return }
        typing.insert(friend.box)
        Task { try? await Task.sleep(nanoseconds: 6_000_000_000); await MainActor.run { _ = self.typing.remove(friend.box) } }
    }

    // MARK: Adding, accepting, blocking, removing

    /// Adds a friend from a typed code or a notchapple://friend link. Returns a message when it didn't work.
    func addFriend(_ input: String, alias: String? = nil) async -> String? {
        guard let parsed = Friends.parse(input) else { return "That doesn't look like a friend code. It has 10 letters and numbers." }
        let box = Friends.box(for: parsed.code)
        if box == identity.box { return "That's your own code." }
        if let existing = book.record(box) { return existing.status == .active ? "You're already friends. If they lost their friend list, ask them to add you: you'll get a request to accept." : "You already asked this person." }
        activate()
        var ready = claimed
        if !ready { ready = await claim() }
        guard ready else { return "Can't reach the server. Check your internet connection." }
        let key = await call("GET", "/f/key/\(box)")
        guard key.status == 200, let signText = key.json["sign"] as? String, let dhText = key.json["dh"] as? String,
              let sign = Friends.unb64u(signText), let dh = Friends.unb64u(dhText) else {
            return key.status == 404 ? "No one has that code yet. Check it and try again." : explain(key.status, key.json)
        }
        if let fp = parsed.fingerprint, fp != FriendCrypto.fingerprint(sign: sign, dh: dh) { return "That code's keys don't match the QR code. Someone may be interfering, so don't add it." }
        if book.isBlocked(sign: sign, dh: dh) { return "You blocked this person. Unblock them in Settings → Messenger first." }
        let mine = Friends.newToken()
        let allow = await call("PUT", "/f/allow", body: ["hash": mine.hash], owner: true)
        guard allow.status == 200 else { return explain(allow.status, allow.json) }
        let body = FriendBody(t: "req", box: identity.box, sign: Friends.b64u(identity.signPublic), dh: Friends.b64u(identity.dhPublic),
                              nick: displayNick, token: mine.token, ts: Int64(Date().timeIntervalSince1970 * 1000))
        guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "req", from: identity, toBox: box, toDH: dh) else { return "Couldn't prepare the request." }
        let sent = await call("POST", "/f/req", body: ["to": box, "blob": blob])
        guard sent.status == 202 else { _ = await call("DELETE", "/f/allow/\(mine.hash)", owner: true); return explain(sent.status, sent.json) }
        book.addOutgoing(box: box, sign: sign, dh: dh, alias: FriendsBook.clean(alias), myTokenHash: mine.hash)
        persist()
        return nil
    }

    func accept(_ box: String) async -> String? {
        guard let r = book.record(box), r.status == .incoming, let theirToken = r.pendingToken else { return "That request is gone." }
        let mine = Friends.newToken()
        let allow = await call("PUT", "/f/allow", body: ["hash": mine.hash], owner: true)
        guard allow.status == 200 else { return explain(allow.status, allow.json) }
        let body = FriendBody(t: "acc", box: identity.box, sign: Friends.b64u(identity.signPublic), dh: Friends.b64u(identity.dhPublic),
                              nick: displayNick, token: mine.token, ts: Int64(Date().timeIntervalSince1970 * 1000))
        guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: r.box, toDH: r.dh) else { return "Couldn't prepare the answer." }
        let sent = await call("POST", "/f/send", body: ["to": r.box, "token": theirToken, "blob": blob])
        guard sent.status == 200 else { _ = await call("DELETE", "/f/allow/\(mine.hash)", owner: true); return explain(sent.status, sent.json) }
        _ = book.accept(box: box, myTokenHash: mine.hash)
        persist()
        return nil
    }

    func block(_ box: String) {
        let hash = book.record(box)?.myTokenHash
        store.deleteFiles(messages(box).filter { $0.file != nil }.map(\.id))
        removeStaged(chat: box)
        book.block(box: box); persist()
        if let hash { Task { _ = await call("DELETE", "/f/allow/\(hash)", owner: true) } }
    }

    func remove(_ box: String) {
        guard let r = book.record(box) else { return }
        let hash = r.myTokenHash
        if r.status == .active { sendControl("gone", to: r) }
        store.deleteFiles(messages(box).filter { $0.file != nil }.map(\.id))
        removeStaged(chat: box)
        games[box] = nil; plays[box] = nil
        book.remove(box: box); persist()
        if let hash { Task { _ = await call("DELETE", "/f/allow/\(hash)", owner: true) } }
    }

    func setAlias(_ box: String, _ alias: String?) { book.setAlias(box: box, alias); persist() }
    func unblockAll() { book.unblockAll(); persist() }
    func unblock(_ fingerprint: String) { book.unblock(fingerprint: fingerprint); persist() }

    /// "Delete all my chat data": the server mailbox, the history, friends and block list. The code and keys stay.
    func deleteEverything() async {
        disconnect()
        _ = await call("POST", "/f/wipe", body: [:], owner: true)
        store.wipe()
        book = FriendsBook(); typing = []; claimed = false
        MessengerNotifier.shared.markAllRead()
        if active { connect() }
    }

    // MARK: Sending

    func send(_ text: String, to box: String) {
        let t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !t.isEmpty, t.count <= 2000, let friend = book.record(box), friend.status == .active else { return }
        let id = UUID().uuidString
        book.addMine(to: box, id: id, text: t); persist()
        Task { await deliver(id: id, text: t, to: friend) }
    }

    func retry(_ id: String, in box: String) {
        if Friends.isGroupKey(box) {
            guard let g = book.group(box), let m = messages(box).first(where: { $0.id == id && $0.mine && $0.state == .failed }), m.file == nil else { return }
            if var list = book.vault.messages[box], let i = list.firstIndex(where: { $0.id == id }) { list[i].state = .sending; book.vault.messages[box] = list }
            let to = g.members.compactMap { book.record($0) }.filter { $0.status == .active }
            Task { await deliverToGroup(id: id, text: m.text, group: g, to: to) }
            return
        }
        if let m = messages(box).first(where: { $0.id == id && $0.mine && $0.state == .failed }), let file = m.file, let friend = book.record(box), let data = store.loadFile(id) {
            if var list = book.vault.messages[box], let i = list.firstIndex(where: { $0.id == id }) { list[i].state = .sending; book.vault.messages[box] = list }
            Task { await deliverFile(id: id, name: file.name, data: data, group: nil, historyKey: box, to: [friend]) }
            return
        }
        guard let friend = book.record(box), let m = messages(box).first(where: { $0.id == id && $0.mine && $0.state == .failed }) else { return }
        if var list = book.vault.messages[box], let i = list.firstIndex(where: { $0.id == id }) { list[i].state = .sending; book.vault.messages[box] = list }
        Task { await deliver(id: id, text: m.text, to: friend) }
    }

    private func deliver(id: String, text: String, to friend: FriendRecord) async {
        guard let token = friend.sendToken else { book.setState(box: friend.box, id: id, .failed); return }
        // If the chat was cleared while this waited, the message is gone and must not be sent (it would come back to life on their side).
        guard let mine = liveMessage(friend.box, id) else { return }
        var body = FriendBody(t: "msg", from: identity.box, id: id, text: text, ts: Int64(Date().timeIntervalSince1970 * 1000))
        body.ce = mine.ce ?? book.epoch(friend.box)
        guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: friend.box, toDH: friend.dh) else { book.setState(box: friend.box, id: id, .failed); return }
        let r = await post(friend, token: token, blob: blob, chat: friend.box)
        book.setState(box: friend.box, id: id, r.status == 200 ? .sent : .failed)
        if r.status == 403 { lastProblem = "\(friend.displayName) removed you or hasn't accepted." } else if r.status != 200 { lastProblem = explain(r.status, r.json) }
        persist()
    }

    @Published var lastProblem: String?

    private func sendReceipt(to friend: FriendRecord, id: String, state: String) {
        guard let token = friend.sendToken else { return }
        let key = "\(id)|\(state)"
        guard readSent.insert(key).inserted else { return }
        let body = FriendBody(t: "rcpt", from: identity.box, id: id, state: state, ts: Int64(Date().timeIntervalSince1970 * 1000))
        guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: friend.box, toDH: friend.dh) else { return }
        Task { _ = await post(friend, token: token, blob: blob, chat: friend.box) }
    }

    private func sendControl(_ type: String, to friend: FriendRecord) {
        guard let token = friend.sendToken else { return }
        let body = FriendBody(t: type, from: identity.box, ts: Int64(Date().timeIntervalSince1970 * 1000))
        guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: friend.box, toDH: friend.dh) else { return }
        Task { _ = await call("POST", "/f/send", body: ["to": friend.box, "token": token, "blob": blob]) }
    }

    /// Called as someone types; sends at most one "typing" signal every 3 seconds.
    func typingChanged(to box: String) {
        guard receipts, let friend = book.record(box), friend.status == .active, let token = friend.sendToken else { return }
        if let last = lastTypingSent[box], Date().timeIntervalSince(last) < 3 { return }
        lastTypingSent[box] = Date()
        let body = FriendBody(t: "typing", from: identity.box, ts: Int64(Date().timeIntervalSince1970 * 1000))
        guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: friend.box, toDH: friend.dh) else { return }
        Task { _ = await call("POST", "/f/send", body: ["to": friend.box, "token": token, "blob": blob, "live": true]) }
    }

    /// The chat is on screen: clear the unread count and tell the friend (if receipts are on).
    func markRead(_ box: String) {
        if Friends.isGroupKey(box) { book.markGroupRead(box); persist(); return }
        book.markRead(box: box)
        guard receipts, let friend = book.record(box) else { return }
        for m in messages(box).suffix(20) where !m.mine { sendReceipt(to: friend, id: m.id, state: "read") }
        persist()
    }


    // MARK: Files

    /// A file being put back together from its chunks.
    private struct Partial { var name: String; var n: Int; var group: String?; var ce: Int?; var chunks: [Int: Data] = [:]; var started = Date() }
    private var partials: [String: Partial] = [:]

    private func receiveChunk(_ body: FriendBody, from friend: FriendRecord) {
        guard let id = body.id, Friends.isPlainID(id), let n = body.fn, let i = body.fi, n >= 1, n <= Friends.maxChunks, i >= 0, i < n,
              let text = body.fd, text.count <= Friends.chunkSize * 2, let bytes = Friends.unb64u(text), bytes.count <= Friends.chunkSize,
              let name = FriendsBook.cleanFileName(body.fname), !book.vault.seen.contains(id) else { return }
        let group = body.g
        // A piece from before the chat was cleared is dropped before anything is kept.
        let chatKey = group.map(Friends.groupKey) ?? friend.box
        let sentAt = body.ts.map { Date(timeIntervalSince1970: Double($0) / 1000) } ?? Date()
        if book.isStale(key: chatKey, ce: body.ce, date: sentAt) { return }
        if let group { guard book.group(Friends.groupKey(group))?.members.contains(friend.box) == true else { return } }
        let key = "\(friend.box)|\(id)"
        partials = partials.filter { Date().timeIntervalSince($0.value.started) < 600 }          // give up on files that stalled
        if partials[key] == nil {
            guard partials.count < 8 else { return }
            partials[key] = Partial(name: name, n: n, group: group, ce: body.ce)
        }
        guard partials[key]?.n == n else { return }
        partials[key]?.chunks[i] = bytes
        guard let part = partials[key], part.chunks.count == n else { return }
        partials[key] = nil
        var data = Data()
        for k in 0..<n { guard let c = part.chunks[k] else { return }; data.append(c) }
        guard data.count <= Friends.maxFileBytes, let m = book.receiveFile(from: friend.box, group: group, id: id, name: part.name, size: data.count, ts: body.ts, ce: part.ce) else { return }
        store.saveFile(id, data: data)
        let shown = group.flatMap { book.group(Friends.groupKey($0))?.name }.map { "\(friend.displayName) in \($0)" } ?? friend.displayName
        let viewKey = group.map(Friends.groupKey) ?? friend.box
        if viewing == viewKey { group == nil ? book.markRead(box: friend.box) : book.markGroupRead(viewKey) }
        else { MessengerNotifier.shared.friendMessage(from: shown, box: viewKey, text: "Sent a file: \(m.file?.name ?? "")", id: id) }
        if group == nil, receipts { sendReceipt(to: friend, id: id, state: viewing == friend.box ? "read" : "delivered") }
        persist()
    }

    /// Sends a file to one friend or a group. Returns a message when it can't (too big, unreadable).
    func sendFile(_ url: URL, to key: String) -> String? {
        let size = (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
        if size > Friends.maxFileBytes { return "That file is \(size / 1000) KB. Files up to \(Friends.maxFileText) can be sent in a chat (photos, documents and short clips are fine; long videos are too big)." }
        guard let data = try? Data(contentsOf: url), !data.isEmpty, data.count <= Friends.maxFileBytes, let name = FriendsBook.cleanFileName(url.lastPathComponent) else { return "Couldn't read that file." }
        let id = UUID().uuidString
        let file = FriendFile(name: name, size: data.count)
        let to: [FriendRecord]
        let group: String?
        if Friends.isGroupKey(key) {
            guard let g = book.group(key) else { return "That group is gone." }
            to = g.members.compactMap { book.record($0) }.filter { $0.status == .active }
            group = g.id
            guard !to.isEmpty else { return "No one in this group is your friend yet, so there is no one to send to." }
            book.addMineToGroup(key, id: id, text: "", file: file)
        } else {
            guard let f = book.record(key), f.status == .active else { return "Not friends yet." }
            to = [f]; group = nil
            book.addMineFile(to: key, id: id, file: file)
        }
        store.saveFile(id, data: data)
        persist()
        Task { await deliverFile(id: id, name: name, data: data, group: group, historyKey: key, to: to) }
        return nil
    }

    private func deliverFile(id: String, name: String, data: Data, group: String?, historyKey: String, to friends: [FriendRecord]) async {
        let pieces = stride(from: 0, to: data.count, by: Friends.chunkSize).map { data.subdata(in: $0..<min($0 + Friends.chunkSize, data.count)) }
        var reached = 0, lastStatus = 200
        for friend in friends {
            guard let token = friend.sendToken else { continue }
            var ok = true
            for (i, piece) in pieces.enumerated() {
                // Cleared while the pieces were going out: stop, and send nothing more of it.
                guard let mine = liveMessage(historyKey, id) else { return }
                var body = FriendBody(t: "chunk", from: identity.box, id: id, ts: Int64(Date().timeIntervalSince1970 * 1000))
                body.ce = mine.ce ?? book.epoch(historyKey)
                body.g = group; body.fname = name; body.fn = pieces.count; body.fi = i; body.fd = Friends.b64u(piece)
                guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: friend.box, toDH: friend.dh) else { ok = false; break }
                var r = await post(friend, token: token, blob: blob, chat: historyKey)
                // The relay allows a limited number of sends a minute: wait and try the same piece again rather than fail halfway.
                var waits = 0
                while r.status == 429, waits < 8 { waits += 1; try? await Task.sleep(nanoseconds: 8_000_000_000); r = await post(friend, token: token, blob: blob, chat: historyKey) }
                if r.status != 200 { ok = false; lastStatus = r.status; break }
                if pieces.count > 1 { try? await Task.sleep(nanoseconds: 220_000_000) }   // about 4 pieces a second, under the relay's limit
            }
            if ok { reached += 1 }
        }
        book.setState(box: historyKey, id: id, reached > 0 ? .sent : .failed)
        if reached < friends.count { lastProblem = reached == 0 ? explain(lastStatus, [:]) : "The file reached \(reached) of \(friends.count) people." }
        persist()
    }

    /// Puts a received file in a fresh folder and shows it in Finder; it is never opened for you.
    func reveal(fileID id: String, name: String, chat: String) {
        guard let data = store.loadFile(id), let safe = FriendsBook.cleanFileName(name) else { lastProblem = "That file is no longer on this Mac."; return }
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        let url = dir.appendingPathComponent(safe)
        do { try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true); try data.write(to: url) } catch { return }
        FileQuarantine.mark(url)                         // a file from another person keeps the "downloaded" check when it is opened
        staged[chat, default: []].append(dir)           // remembered so "Clear chat" can delete this copy too
        NSWorkspace.shared.activateFileViewerSelecting([url])
    }

    // MARK: Groups

    /// Makes a group of friends and invites them. Returns a message when it didn't work.
    func createGroup(name: String, members: [String]) -> String? {
        guard !members.isEmpty else { return "Pick at least one friend." }
        guard members.count < Friends.maxGroupMembers else { return "A group can have up to \(Friends.maxGroupMembers) people." }
        guard let g = book.createGroup(name: name, members: members) else { return "Couldn't make the group (\(Friends.maxGroups) groups at most, and everyone must be a friend)." }
        persist()
        sendGroupInvite(g)
        return nil
    }

    /// Adds some of my friends to a group I'm in (no need to ask whoever made it). Everyone I can reach is told the new list.
    func addToGroup(_ key: String, members: [String]) -> String? {
        guard !members.isEmpty else { return "Pick at least one friend." }
        let added = book.addToGroup(key, members: members)
        guard !added.isEmpty, let g = book.group(key) else { return "Couldn't add them (a group can have up to \(Friends.maxGroupMembers) people, and they must be your friends)." }
        persist()
        sendGroupInvite(g)
        return nil
    }

    private func sendGroupInvite(_ g: FriendGroup) {
        for box in g.members {
            guard let friend = book.record(box), friend.status == .active else { continue }
            var body = FriendBody(t: "grp", from: identity.box, ts: Int64(Date().timeIntervalSince1970 * 1000))
            body.g = g.id; body.gname = g.name; body.gm = ([identity.box] + g.members).sorted()
            sendSealed(body, to: friend)
        }
    }

    func sendToGroup(_ text: String, key: String) {
        let t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !t.isEmpty, t.count <= 2000, let g = book.group(key) else { return }
        let to = g.members.compactMap { book.record($0) }.filter { $0.status == .active }
        let id = UUID().uuidString
        book.addMineToGroup(key, id: id, text: t); persist()
        guard !to.isEmpty else { book.setState(box: key, id: id, .failed); lastProblem = "No one in this group is your friend yet, so there is no one to send to."; return }
        Task { await deliverToGroup(id: id, text: t, group: g, to: to) }
    }

    private func deliverToGroup(id: String, text: String, group g: FriendGroup, to friends: [FriendRecord]) async {
        var reached = 0
        for friend in friends {
            guard let token = friend.sendToken else { continue }
            guard let mine = liveMessage(g.key, id) else { return }       // cleared while sending: do not send it
            var body = FriendBody(t: "gmsg", from: identity.box, id: id, text: text, ts: Int64(Date().timeIntervalSince1970 * 1000))
            body.g = g.id; body.ce = mine.ce ?? book.epoch(g.key)
            guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: friend.box, toDH: friend.dh) else { continue }
            let r = await post(friend, token: token, blob: blob, chat: g.key)
            if r.status == 200 { reached += 1 } else if r.status != 403 { lastProblem = explain(r.status, r.json) }
        }
        book.setState(box: g.key, id: id, reached > 0 ? .sent : .failed)
        persist()
    }

    func leaveGroup(_ key: String) {
        guard let g = book.group(key) else { return }
        for box in g.members {
            guard let friend = book.record(box), friend.status == .active else { continue }
            var body = FriendBody(t: "gleave", from: identity.box, ts: Int64(Date().timeIntervalSince1970 * 1000))
            body.g = g.id
            sendSealed(body, to: friend)
        }
        store.deleteFiles(book.leaveGroup(key))
        persist()
    }

    private func sendSealed(_ body: FriendBody, to friend: FriendRecord) {
        guard let token = friend.sendToken, let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: friend.box, toDH: friend.dh) else { return }
        Task { _ = await call("POST", "/f/send", body: ["to": friend.box, "token": token, "blob": blob]) }
    }


    // MARK: Clear chat
    //
    // Wipes one chat (a friend's, or a group's) on this Mac and on every other participant's. The friend stays. Messages sent before the
    // clear are gone, messages sent after it survive (clear epochs, FriendsBook.clearChat). The other side gets a sealed, signed `clr`
    // control message over the friend link; if they are offline it waits on the relay like any message. What is still queued on the
    // relay for that chat is taken back first (/f/purge). Copies outside the app (screenshots, saved or copied files) are out of reach.

    /// Clears a chat for everyone in it. `key` is a friend's mailbox or a group key.
    func clearChat(_ key: String) {
        guard let out = book.clearChat(key) else { return }
        forget(out)
        let boxes = Friends.isGroupKey(key) ? (book.group(key)?.members ?? []) : [key]
        book.queueClear(key, epoch: out.epoch, at: out.at, to: boxes.filter { book.record($0)?.status == .active })
        persist()
        Task { await flushClears() }
    }

    /// Everything on this Mac that belonged to a cleared chat besides the messages themselves: saved files, half-received files,
    /// copies put in the temp folder for Finder, banners already shown, receipts bookkeeping, and the typing/problem lines.
    private func forget(_ out: FriendsBook.ClearOutcome) {
        store.deleteFiles(out.files)
        let gid = Friends.isGroupKey(out.key) ? String(out.key.dropFirst(2)) : nil
        partials = partials.filter { entry in
            if let gid { return entry.value.group != gid }
            return !(entry.value.group == nil && entry.key.hasPrefix("\(out.key)|"))
        }
        removeStaged(chat: out.key)
        let gone = Set(out.files)
        readSent = readSent.filter { !gone.contains(String($0.split(separator: "|").first ?? "")) }
        MessengerNotifier.shared.removeFriendNotifications(chat: out.key)
        typing.remove(out.key); lastProblem = nil
        MessengerNotifier.shared.setFriendsUnread(totalUnread)
    }

    private func removeStaged(chat key: String) {
        for dir in staged[key] ?? [] { try? FileManager.default.removeItem(at: dir) }
        staged[key] = nil
    }
    private var staged: [String: [URL]] = [:]
    private var flushing = false

    private func liveMessage(_ key: String, _ id: String) -> FriendMessage? { messages(key).first { $0.id == id } }

    /// One send to a friend's mailbox, labelled with the chat it belongs to so a later clear can take it back from the relay.
    private func post(_ friend: FriendRecord, token: String, blob: String, chat: String) async -> (status: Int, json: [String: Any]) {
        await call("POST", "/f/send", body: ["to": friend.box, "token": token, "blob": blob, "tag": FriendsBook.chatTag(token: token, key: chat)])
    }

    /// Tells everyone who still has to be told about a clear. Safe to call again and again; runs when a clear is made and whenever the link comes up.
    func flushClears() async {
        guard !flushing else { return }
        flushing = true; defer { flushing = false }
        for (key, pending) in book.vault.pendingClears {
            for box in pending.to {
                guard let friend = book.record(box), friend.status == .active, let token = friend.sendToken else { book.clearDelivered(key, epoch: pending.epoch, to: box); continue }
                // 1. take back what is still waiting for them from this chat (best effort: an older relay answers 404 and that is fine)
                _ = await call("POST", "/f/purge", body: ["to": box, "token": token, "tag": FriendsBook.chatTag(token: token, key: key)])
                // 2. then the clear itself, so it can never be purged by the step above
                var body = FriendBody(t: "clr", from: identity.box, ts: pending.at)
                body.ce = pending.epoch
                if Friends.isGroupKey(key) { body.g = String(key.dropFirst(2)) }
                guard let blob = try? FriendCrypto.seal(bodyText: body.encoded(), kind: "msg", from: identity, toBox: box, toDH: friend.dh) else { continue }
                let r = await call("POST", "/f/send", body: ["to": box, "token": token, "blob": blob])
                // 403: they removed us, so there is no one to tell. Anything else that is not 200 is tried again later.
                if r.status == 200 || r.status == 403 { book.clearDelivered(key, epoch: pending.epoch, to: box) }
                else if r.status != 0 { lastProblem = explain(r.status, r.json) }
            }
        }
        persist()
    }

    // MARK: Tic-tac-toe with a friend

    /// "You", the friend's name, or "Someone". Players are identified by mailbox, mine included.
    func gameName(_ id: String?, friend: String) -> String {
        guard let id else { return "Someone" }
        return id == identity.box ? "You" : (book.record(id)?.displayName ?? "Someone")
    }

    /// Applies a game message (mine or theirs) to this friend's game. The inviter answers the first accept with a start.
    @discardableResult
    private func applyGame(_ msg: TicTacToeMessage, from: String, in box: String) -> Bool {
        guard book.record(box)?.status == .active else { return false }
        let before = games[box]
        let next = TicTacToe.reduce(before, msg, from: from)
        guard next != before else { return false }
        games[box] = next
        guard let g = next else { return true }
        if msg.op == "invite", from != identity.box { announceChallenge(box: box, gid: g.gid, game: "Tic-tac-toe") }
        if msg.op == "accept", g.status == .invited, g.inviter == identity.box, g.accepted == from { sendGame(TicTacToe.start(g, acceptor: from), to: box) }
        return true
    }

    /// Checks a message of mine against my own state first, so an illegal move is never sent, then applies and sends it.
    @discardableResult
    private func sendGame(_ msg: TicTacToeMessage, to box: String) -> Bool {
        guard let friend = book.record(box), friend.status == .active, applyGame(msg, from: identity.box, in: box) else { return false }
        var body = FriendBody(t: "game", from: identity.box, ts: Int64(Date().timeIntervalSince1970 * 1000))
        body.ttt = msg
        sendSealed(body, to: friend)
        return true
    }

    /// Connect Four, Rock Paper Scissors and Battleship with this friend (rules in TwoPlayerGames.swift). Kept in memory only.
    private var plays: [String: PlayController] = [:]
    func play(_ box: String) -> PlayController {
        if let p = plays[box] { return p }
        let p = PlayController(myID: identity.box)
        p.name = { [weak self] id in
            guard let self, let id else { return "Someone" }
            return id == self.identity.box ? "You" : (self.book.record(id)?.displayName ?? "Someone")
        }
        p.transport = { [weak self] m in
            guard let self, let friend = self.book.record(box), friend.status == .active else { return }
            var body = FriendBody(t: "play", from: self.identity.box, ts: Int64(Date().timeIntervalSince1970 * 1000))
            body.play = m
            self.sendSealed(body, to: friend)
        }
        p.onInvite = { [weak self] gid, game, _ in self?.announceChallenge(box: box, gid: gid, game: game) }
        p.onEvent = { [weak self] text in
            guard let self, self.viewing != box else { return }
            MessengerNotifier.shared.friendEvent(title: "Game", body: text, id: "play-\(UUID().uuidString)")
        }
        plays[box] = p
        return p
    }

    /// A friend challenged me to a game: it shows in their chat like a message (unread count, newest in the list) and notifies the same way,
    /// "X challenged you to <game>", with an Accept button. Quiet while that chat is open. (Issue #58)
    private func announceChallenge(box: String, gid: String, game: String) {
        guard let friend = book.record(box), book.receiveChallenge(from: box, gid: gid, game: game) != nil else { return }
        if viewing == box { book.markRead(box: box) }
        else { MessengerNotifier.shared.friendChallenge(from: friend.displayName, box: box, line: FriendsBook.challengeLine(name: friend.displayName, game: game), gid: gid) }
        persist()
    }

    /// The Accept button on a challenge notification: accepts whichever game that friend has open.
    func acceptChallenge(from box: String) {
        if let g = games[box], g.status == .invited, g.inviter != identity.box { acceptTicTacToe(box) }
        else if let p = plays[box], let s = p.session, s.status == .invited, s.inviter != identity.box { p.accept() }
    }

    func inviteToTicTacToe(_ box: String) { if games[box]?.isFinished ?? true { sendGame(TicTacToe.invite(gid: TicTacToe.newGameID(), mark: Bool.random() ? .x : .o), to: box) } }
    func acceptTicTacToe(_ box: String) { if let g = games[box], g.status == .invited { sendGame(TicTacToe.accept(gid: g.gid), to: box) } }
    func cancelTicTacToeInvite(_ box: String) { if let g = games[box], g.status == .invited { sendGame(TicTacToe.cancel(gid: g.gid), to: box) } }
    func playTicTacToe(_ cell: Int, with box: String) { if let g = games[box] { sendGame(TicTacToe.move(g, cell: cell), to: box) } }
    func rematchTicTacToe(_ box: String) { if let g = games[box] { sendGame(TicTacToe.rematch(g), to: box) } }
    func leaveTicTacToe(_ box: String) { if let g = games[box] { sendGame(TicTacToe.quit(gid: g.gid), to: box) } }
    /// Closes a finished game's board (nothing is sent).
    func closeTicTacToe(_ box: String) { if let g = games[box], g.isFinished { games[box] = nil } }

    // MARK: Saving

    private func persist() {
        saveWork?.cancel()
        saveWork = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 300_000_000)
            guard !Task.isCancelled, let self else { return }
            self.store.save(self.book.vault)
        }
        MessengerNotifier.shared.setFriendsUnread(totalUnread)
    }
}
