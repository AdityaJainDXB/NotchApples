//
//  WebP2PManager.swift
//  Notch Apple
//
//  "Anonymous Room" chat over the internet with zero developer cost.
//
//  How it works:
//   • The room code (e.g. `#cafe-study` or `8821`) is normalised and hashed
//     locally with SHA-256 twice, with different labels:
//       – one hash becomes the relay topic,
//       – the other becomes a 256-bit AES-GCM key.
//     The relay therefore never sees the room name, and can't read messages.
//   • Messages travel over TLS WebSockets through Notch Apple's own relay
//     (server/room-relay: a Cloudflare Worker that forwards live and stores nothing),
//     plus free public relays as backups:
//       1. ntfy.sh (open source, port 443, so it works on school and office
//          networks that block other ports). Every publish sends
//          `Cache: no`, so the relay forwards it live and stores nothing.
//       2. Public MQTT brokers (QoS 0, never retained) as fallbacks.
//     Every Mac connects to all of them at once and sends through each (duplicates are
//     dropped), so people whose networks block different relays still reach each other.
//   • Presence: every client announces itself (encrypted) every 30 s, which
//     builds the "online in this room" list.
//
//  A real WebRTC data channel would need Google's WebRTC library as a large
//  dependency; an end-to-end-encrypted relay gives the same privacy with no
//  dependencies, no accounts and no cost.
//
//  Note: short numeric codes are easy to guess. Anyone who knows (or guesses)
//  the code can join, so longer room names are more private. The UI says so.
//
import Foundation
import CryptoKit

@MainActor
final class WebP2PManager: ObservableObject {
    static let shared = WebP2PManager()

    /// Free public relays, tried in order.
    enum Relay {
        /// Notch Apple's own relay (server/room-relay, a free Cloudflare Worker).
        case own(host: String)
        case ntfy(host: String)
        case mqtt(URL)
    }
    static let relays: [Relay] = [
        .own(host: "notchapple-rooms.adityajain1225.workers.dev"),
        .ntfy(host: "ntfy.sh"),
        .mqtt(URL(string: "wss://broker.emqx.io:8084/mqtt")!),
        .mqtt(URL(string: "wss://broker.hivemq.com:8884/mqtt")!),
        .mqtt(URL(string: "wss://test.mosquitto.org:8081/mqtt")!),
    ]

    enum State: Equatable { case idle, connecting, joined, failed(String) }

    @Published private(set) var state: State = .idle
    @Published private(set) var room: String?
    @Published private(set) var members: [String: (handle: String, lastSeen: Date)] = [:] {
        didSet { memberCount = members.count }
    }
    @Published private(set) var memberCount = 0
    /// Newest messages kept in memory. Received files (up to 2 MB each) sit inside them, so an old room can't grow without limit.
    private static let maxMessages = 400
    @Published private(set) var messages: [MessengerMessage] = [] {
        didSet { if messages.count > Self.maxMessages { messages.removeFirst(messages.count - Self.maxMessages) } }
    }
    /// The tic-tac-toe game in this room, if any (rules in TicTacToeLogic.swift), and the handles of the people in it.
    @Published private(set) var game: TicTacToeGame?
    @Published private(set) var gameNames: [String: String] = [:]

    private var key: SymmetricKey?
    private var topic: String?
    /// One live connection per relay. Every Mac connects to all relays it can reach, sends
    /// through each and drops duplicates, so two people on different networks (where one
    /// relay is blocked) still end up talking to each other.
    private var links: [Int: Link] = [:]
    private var generation = 0
    private var presenceTimer: Timer?
    private var pingTimer: Timer?
    private var seenIDs = Set<UUID>()
    private var fileParts = FileAssembly()
    private let identity = MessengerIdentity.shared

    /// Connect Four, Rock Paper Scissors and Battleship in this room (rules in TwoPlayerGames.swift).
    lazy var play: PlayController = {
        let p = PlayController(myID: identity.senderID)
        p.name = { [weak self] in self?.gameName($0) ?? "Someone" }
        p.transport = { [weak self] m in
            guard let self, self.state == .joined else { return }
            if m.op == "invite" { self.publish(kind: .message, text: "🎮 \(PlayKind(rawValue: m.g)?.title ?? "Game") invite (update Notch Apple to play)", play: m) }
            else { self.publish(kind: .play, text: nil, play: m) }
        }
        p.onEvent = { [weak self] text in self?.notice(text) }
        return p
    }()

    var memberHandles: [String] { members.values.map(\.handle).sorted() }

    // MARK: Room lifecycle

    /// Normalises what the user typed so `#Cafe-Study ` and `cafe-study` are the same room.
    static func normalize(_ raw: String) -> String {
        var r = raw.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        while r.hasPrefix("#") { r.removeFirst() }
        return r
    }

    /// A fresh, readable, hard-to-guess room code, e.g. `violet-otter-4821-k7qz`.
    static func newRoomCode() -> String {
        let words = ["violet", "amber", "cobalt", "coral", "jade", "lunar", "solar", "misty", "velvet", "neon",
                     "maple", "cedar", "orbit", "pixel", "ember", "frost"]
        let animals = ["otter", "panda", "falcon", "lynx", "koala", "raven", "tiger", "gecko",
                       "moose", "heron", "bison", "dingo", "manta", "puffin", "yak", "zebra"]
        let alphabet = Array("abcdefghjkmnpqrstuvwxyz23456789")
        var rng = SystemRandomNumberGenerator()
        let tail = String((0..<4).map { _ in alphabet.randomElement(using: &rng)! })
        return "\(words.randomElement(using: &rng)!)-\(animals.randomElement(using: &rng)!)-\(Int.random(in: 1000...9999, using: &rng))-\(tail)"
    }

    func join(_ rawRoom: String) {
        let room = Self.normalize(rawRoom)
        guard !room.isEmpty else { return }
        leave(remember: true)
        self.room = room
        key = SymmetricKey(data: SHA256.hash(data: Data("notchapple-room-key|\(room)".utf8)))
        let topicHash = SHA256.hash(data: Data("notchapple-room-topic|\(room)".utf8))
            .map { String(format: "%02x", $0) }.joined()
        UserDefaults.standard.set(room, forKey: "messenger.activeRoom")
        topic = "notchapple-v1-\(topicHash.prefix(40))"    // valid for both ntfy and MQTT
        state = .connecting
        generation += 1
        game = nil; gameNames = [:]; play.reset()
        for i in Self.relays.indices { connect(i) }
        scheduleGiveUpCheck()
    }

    /// Leaves the room. `remember: false` is used on quit so the room is rejoined next launch.
    func leave(remember: Bool = false) {
        if !remember { UserDefaults.standard.removeObject(forKey: "messenger.activeRoom") }
        if state == .joined { publish(kind: .leave, text: nil) }
        presenceTimer?.invalidate(); pingTimer?.invalidate()
        presenceTimer = nil; pingTimer = nil
        generation += 1
        for link in links.values { link.socket.cancel(with: .normalClosure, reason: nil) }
        links = [:]
        members = [:]
        game = nil; gameNames = [:]; play.reset(); fileParts.reset()
        state = .idle
        room = nil
    }

    func clear() { messages.removeAll(); seenIDs.removeAll() }

    // MARK: Messaging

    func send(_ text: String? = nil, fileData: Data? = nil, fileName: String? = nil) {
        let trimmed = text?.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed != nil || fileData != nil, state == .joined else { return }
        if let fileData, fileData.count > RoomFiles.chunkSize { sendInPieces(fileData, name: fileName); return }
        let env = publish(kind: .message, text: trimmed != nil ? String(trimmed!.prefix(2000)) : nil, fileData: fileData, fileName: fileName)
        seenIDs.insert(env.id)
        messages.append(MessengerMessage(id: env.id, senderID: identity.senderID, sender: identity.handle,
                                         text: trimmed ?? "", date: env.ts, isMine: true, fileData: fileData, fileName: fileName))
    }

    /// A file bigger than one frame: shown in the chat at once, then sent as numbered pieces (paced, so the relay's frame limit is respected).
    private func sendInPieces(_ data: Data, name: String?) {
        guard data.count <= RoomFiles.maxBytes else { notice("That file is \(data.count / 1_000_000) MB. Rooms can carry files up to \(RoomFiles.maxBytes / 1_000_000) MB."); return }
        let fid = UUID().uuidString, shownName = RoomFiles.cleanName(name) ?? "file"
        let pieces = RoomFiles.split(data)
        let mine = MessengerMessage(id: UUID(), senderID: identity.senderID, sender: identity.handle, text: "", date: .now, isMine: true, fileData: data, fileName: shownName)
        seenIDs.insert(mine.id)
        messages.append(mine)
        Task { [weak self] in
            for (i, piece) in pieces.enumerated() {
                guard let self, self.state == .joined else { return }
                let env = self.publish(kind: .chunk, text: nil, fileData: piece, fileName: shownName, piece: (fid, i, pieces.count))
                self.seenIDs.insert(env.id)
                try? await Task.sleep(nanoseconds: 30_000_000)   // about 33 pieces a second, well under the relay's 60 frames a second
            }
        }
    }

    @discardableResult
    private func publish(kind: MessengerEnvelope.Kind, text: String?, fileData: Data? = nil, fileName: String? = nil,
                         game: TicTacToeMessage? = nil, play: PlayMessage? = nil, piece: (fid: String, i: Int, n: Int)? = nil) -> MessengerEnvelope {
        var env = MessengerEnvelope(kind: kind, id: UUID(), senderID: identity.senderID,
                                    sender: identity.handle, text: text, fileData: fileData, fileName: fileName, game: game, play: play, ts: .now)
        if let piece { env.fid = piece.fid; env.fi = piece.i; env.fn = piece.n }
        // Only publish once at least one relay is live (timers can fire while reconnecting).
        guard state == .joined || kind == .leave,
              let key, let topic, let json = try? JSONEncoder().encode(env),
              let sealed = try? AES.GCM.seal(json, using: key).combined else { return env }
        // Send through every relay we're connected to; receivers drop the duplicates by ID.
        for (i, link) in links where link.joined {
            switch Self.relays[i] {
            case .own:
                // Same shape as ntfy's events, so both are read by handleNtfyEvent.
                let frame = #"{"event":"message","message":"\#(sealed.base64EncodedString())"}"#
                link.socket.send(.string(frame)) { _ in }
            case .ntfy(let host):
                if piece != nil { continue }   // pieces are far bigger than ntfy accepts, and would use up its daily quota for everything else
                // Publish over HTTPS. `Cache: no` = forward live, store nothing.
                var request = URLRequest(url: URL(string: "https://\(host)/\(topic)")!)
                request.httpMethod = "POST"
                request.setValue("no", forHTTPHeaderField: "Cache")
                request.setValue("no", forHTTPHeaderField: "Firebase")
                request.httpBody = Data(sealed.base64EncodedString().utf8)
                // ntfy.sh has a daily free quota; once it's used up (429) stop counting on it.
                URLSession.shared.dataTask(with: request) { _, response, _ in
                    guard (response as? HTTPURLResponse)?.statusCode == 429 else { return }
                    Task { @MainActor [weak self] in self?.drop(i) }
                }.resume()
            case .mqtt:
                send(MQTT.publish(topic: topic, payload: sealed), on: i)
            }
        }
        return env
    }

    private func receive(payload: Data) {
        guard let key, let box = try? AES.GCM.SealedBox(combined: payload),
              let json = try? AES.GCM.open(box, using: key),
              let env = try? JSONDecoder().decode(MessengerEnvelope.self, from: json) else { return }  // not for us / tampered
        // Ignore stale or replayed traffic.
        guard abs(env.ts.timeIntervalSinceNow) < 3600 else { return }   // allows for Macs whose clocks differ
        let isMe = env.senderID == identity.senderID

        switch env.kind {
        case .presence:
            // The same envelope arrives once per relay; handle it once.
            guard !seenIDs.contains(env.id) else { return }
            seenIDs.insert(env.id)
            if !isMe {
                if members[env.senderID] == nil {
                    notice("\(env.sender) joined")
                    // Say hello back so the newcomer sees us right away, not 30 s later.
                    publish(kind: .presence, text: nil)
                }
                members[env.senderID] = (String(env.sender.prefix(32)), .now)
            }
        case .leave:
            guard !seenIDs.contains(env.id) else { return }
            seenIDs.insert(env.id)
            if let m = members.removeValue(forKey: env.senderID) { notice("\(m.handle) left"); playerGone(env.senderID); play.playerGone(env.senderID) }
        case .game:
            guard !isMe, !seenIDs.contains(env.id), let g = env.game else { return }
            seenIDs.insert(env.id)
            applyGame(g, from: env.senderID, name: String(env.sender.prefix(32)))
        case .play:
            guard !isMe, !seenIDs.contains(env.id), let p = env.play else { return }
            seenIDs.insert(env.id)
            gameNames[env.senderID] = String(env.sender.prefix(32))
            play.receive(p, from: env.senderID)
        case .chunk:
            guard !isMe, !seenIDs.contains(env.id), let fid = env.fid, let n = env.fn, let i = env.fi, let bytes = env.fileData, let name = RoomFiles.cleanName(env.fileName) else { return }
            guard n >= 2, n <= RoomFiles.maxChunks, i >= 0, i < n else { return }   // a made-up count must not reach the size notice
            seenIDs.insert(env.id)
            for dropped in fileParts.expire() { notice("\"\(dropped)\" didn't arrive completely, so it was dropped. Ask them to send it again.") }
            let startedWaiting = fileParts.parts["\(env.senderID)|\(fid)"] == nil
            if let whole = fileParts.add(key: "\(env.senderID)|\(fid)", name: name, n: n, i: i, bytes: bytes) {
                members[env.senderID] = (String(env.sender.prefix(32)), .now)
                messages.append(MessengerMessage(id: UUID(), senderID: env.senderID, sender: String(env.sender.prefix(32)),
                                                 text: "", date: env.ts, isMine: false, fileData: whole.data, fileName: whole.name))
                MessengerNotifier.shared.incoming(messages[messages.count - 1], source: "Room #\(room ?? "")")
            } else if startedWaiting {
                // Say once that a file is on its way, and drop it with a notice if it stalls.
                notice("\(String(env.sender.prefix(32))) is sending \"\(name)\" (\(n * RoomFiles.chunkSize / 1000) KB at most)…")
                Task { [weak self] in
                    try? await Task.sleep(nanoseconds: UInt64(FileAssembly.patience + 5) * 1_000_000_000)
                    guard let self else { return }
                    for dropped in self.fileParts.expire() { self.notice("\"\(dropped)\" didn't arrive completely, so it was dropped. Ask them to send it again.") }
                }
            }
        case .message:
            guard !isMe, !seenIDs.contains(env.id) else { return }
            if let p = env.play {
                // A Connect Four / Rock Paper Scissors / Battleship invite: older apps show its text line, this one the game card.
                seenIDs.insert(env.id)
                gameNames[env.senderID] = String(env.sender.prefix(32))
                play.receive(p, from: env.senderID)
                return
            }
            if let g = env.game {
                // A tic-tac-toe invite: older apps show its text line; this one shows the game card instead of a chat bubble.
                seenIDs.insert(env.id)
                applyGame(g, from: env.senderID, name: String(env.sender.prefix(32)))
                return
            }
            seenIDs.insert(env.id)
            if members[env.senderID] == nil { notice("\(env.sender) joined") }
            members[env.senderID] = (String(env.sender.prefix(32)), .now)
            messages.append(MessengerMessage(id: env.id, senderID: env.senderID, sender: String(env.sender.prefix(32)),
                                             text: env.text ?? "", date: env.ts, isMine: false, fileData: env.fileData, fileName: env.fileName))
            MessengerNotifier.shared.incoming(messages[messages.count - 1], source: "Room #\(room ?? "")")
        }
    }

    // MARK: Tic-tac-toe

    /// A name for a sender ID: "You", a room member's handle, or the name remembered from the game messages.
    func gameName(_ id: String?) -> String {
        guard let id else { return "Someone" }
        if id == identity.senderID { return "You" }
        return members[id]?.handle ?? gameNames[id] ?? "Someone"
    }

    /// Applies a game message from `from`. The inviter answers the first accept with a start message.
    @discardableResult
    private func applyGame(_ msg: TicTacToeMessage, from: String, name: String? = nil) -> Bool {
        let before = game
        let next = TicTacToe.reduce(before, msg, from: from)
        guard next != before else { return false }
        if let name { gameNames[from] = name }
        game = next
        guard let g = next else { return true }
        if msg.op == "invite" { notice("\(gameName(from)) invited the room to play tic-tac-toe") }
        if msg.op == "accept", g.status == .invited, g.inviter == identity.senderID, g.accepted == from {
            sendGame(TicTacToe.start(g, acceptor: from))
        }
        if before?.status != g.status {
            switch g.status {
            case .draw: notice("Tic-tac-toe: a draw")
            case .won: notice("Tic-tac-toe: \(gameName(g.winner == .x ? g.x : g.o)) won")
            case .ended: notice("Tic-tac-toe ended: \(gameName(g.leaver)) left the game")
            default: break
            }
        }
        return true
    }

    /// A player left the room (or went quiet): their game is over. The rules ignore this for anyone who is not playing.
    private func playerGone(_ id: String) {
        guard let g = game else { return }
        applyGame(TicTacToe.quit(gid: g.gid), from: id)
    }

    /// Checks a message of ours against our own state first, so an illegal move is never sent, then applies and sends it.
    @discardableResult
    private func sendGame(_ msg: TicTacToeMessage) -> Bool {
        guard state == .joined, applyGame(msg, from: identity.senderID, name: identity.handle) else { return false }
        if msg.op == "invite" {
            publish(kind: .message, text: "🎮 Tic-tac-toe invite (update Notch Apple to play)", game: msg)
        } else {
            publish(kind: .game, text: nil, game: msg)
        }
        return true
    }

    func inviteToTicTacToe() { sendGame(TicTacToe.invite(gid: TicTacToe.newGameID(), mark: Bool.random() ? .x : .o)) }
    func acceptTicTacToe() { if let g = game, g.status == .invited { sendGame(TicTacToe.accept(gid: g.gid)) } }
    func cancelTicTacToeInvite() { if let g = game, g.status == .invited { sendGame(TicTacToe.cancel(gid: g.gid)) } }
    func playTicTacToe(_ cell: Int) { if let g = game { sendGame(TicTacToe.move(g, cell: cell)) } }
    func rematchTicTacToe() { if let g = game { sendGame(TicTacToe.rematch(g)) } }
    func leaveTicTacToe() { if let g = game { sendGame(TicTacToe.quit(gid: g.gid)) } }
    /// Closes a finished game's board (nothing is sent).
    func closeTicTacToe() { if let g = game, g.isFinished { game = nil } }

    private func notice(_ text: String) {
        messages.append(MessengerMessage(id: UUID(), senderID: "system", sender: "", text: text,
                                         date: .now, isMine: false, isNotice: true))
    }

    // MARK: Transport

    private final class Link {
        let socket: URLSessionWebSocketTask
        var buffer = Data()
        var joined = false
        init(_ socket: URLSessionWebSocketTask) { self.socket = socket }
    }

    private func connect(_ i: Int) {
        guard let topic else { return }
        let task: URLSessionWebSocketTask
        switch Self.relays[i] {
        case .own(let host), .ntfy(let host):
            task = URLSession.shared.webSocketTask(with: URL(string: "wss://\(host)/\(topic)/ws")!)
        case .mqtt(let url):
            task = URLSession.shared.webSocketTask(with: url, protocols: ["mqtt"])
        }
        let link = Link(task)
        links[i] = link
        task.resume()
        if case .mqtt = Self.relays[i] { send(MQTT.connect(clientID: "na-\(UUID().uuidString.prefix(12))"), on: i) }
        receiveLoop(task, relay: i)
        // A relay that doesn't answer in 8 seconds is dropped and retried later.
        let gen = generation
        DispatchQueue.main.asyncAfter(deadline: .now() + 8) { [weak self] in
            guard let self, self.generation == gen, let l = self.links[i], l === link, !l.joined else { return }
            self.drop(i)
        }
    }

    /// Closes one relay and tries it again in 30 seconds (e.g. after the network comes back).
    private func drop(_ i: Int) {
        guard room != nil, let link = links.removeValue(forKey: i) else { return }
        link.socket.cancel(with: .goingAway, reason: nil)
        updateState()
        let gen = generation
        DispatchQueue.main.asyncAfter(deadline: .now() + 30) { [weak self] in
            guard let self, self.generation == gen, self.room != nil, self.links[i] == nil else { return }
            self.connect(i)
        }
    }

    private func scheduleGiveUpCheck() {
        let gen = generation
        DispatchQueue.main.asyncAfter(deadline: .now() + 9) { [weak self] in
            guard let self, self.generation == gen else { return }
            self.updateState()
        }
    }

    private func updateState() {
        guard room != nil else { return }
        if links.values.contains(where: \.joined) {
            if state != .joined { state = .joined; publish(kind: .presence, text: nil); startTimers() }
        } else if links.isEmpty {
            state = .failed("Couldn't reach a relay. Retrying in 30 seconds…")
        }
    }

    private func send(_ data: Data, on i: Int) {
        guard let task = links[i]?.socket else { return }
        task.send(.data(data)) { [weak self] error in
            if error != nil { Task { @MainActor in if self?.links[i]?.socket === task { self?.drop(i) } } }
        }
    }

    private func receiveLoop(_ task: URLSessionWebSocketTask, relay i: Int) {
        task.receive { [weak self] result in
            Task { @MainActor in
                guard let self, let link = self.links[i], link.socket === task else { return }
                switch result {
                case .success(.data(let data)):
                    link.buffer.append(data)
                    self.drainPackets(i)
                    self.receiveLoop(task, relay: i)
                case .success(.string(let text)):
                    self.handleNtfyEvent(text, relay: i)
                    self.receiveLoop(task, relay: i)
                case .success:
                    self.receiveLoop(task, relay: i)
                case .failure:
                    self.drop(i)
                }
            }
        }
    }

    /// ntfy (and our own relay) send one JSON event per WebSocket text frame.
    private func handleNtfyEvent(_ text: String, relay i: Int) {
        struct Event: Decodable { let event: String; let message: String? }
        guard let event = try? JSONDecoder().decode(Event.self, from: Data(text.utf8)) else { return }
        switch event.event {
        case "open":
            didJoin(i)
        case "message":
            if let b64 = event.message, let payload = Data(base64Encoded: b64) { receive(payload: payload) }
        default:
            break   // keepalive
        }
    }

    private func didJoin(_ i: Int) {
        guard let link = links[i], !link.joined else { return }
        link.joined = true
        if state == .joined {
            publish(kind: .presence, text: nil)   // let people on this relay see us right away
        } else {
            updateState()
        }
    }

    /// Parses every complete MQTT packet received on relay `i`.
    private func drainPackets(_ i: Int) {
        while let link = links[i], let (type, body, used) = MQTT.nextPacket(in: link.buffer) {
            link.buffer.removeFirst(used)
            switch type {
            case 0x20:  // CONNACK
                guard body.count >= 2, body[body.startIndex + 1] == 0, let topic else { drop(i); return }
                send(MQTT.subscribe(topic: topic, packetID: 1), on: i)
            case 0x90:  // SUBACK
                didJoin(i)
            case 0x30:  // PUBLISH
                if let payload = MQTT.publishPayload(body) { receive(payload: payload) }
            default:
                break   // PINGRESP etc.
            }
        }
    }

    private func startTimers() {
        presenceTimer?.invalidate(); pingTimer?.invalidate()
        presenceTimer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                self.publish(kind: .presence, text: nil)
                // Drop members we haven't heard from in 75 s.
                let cutoff = Date.now.addingTimeInterval(-75)
                let gone = self.members.filter { $0.value.lastSeen <= cutoff }.keys
                self.members = self.members.filter { $0.value.lastSeen > cutoff }
                for id in gone { self.playerGone(id) }
            }
        }
        pingTimer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                for (i, link) in self.links where link.joined {
                    switch Self.relays[i] {
                    case .mqtt: self.send(MQTT.pingRequest, on: i)
                    case .own: link.socket.send(.string("ping")) { _ in }
                    case .ntfy: break
                    }
                }
            }
        }
    }
}

// MARK: - Minimal MQTT 3.1.1 encoder / decoder

private enum MQTT {
    static let pingRequest = Data([0xC0, 0x00])

    static func connect(clientID: String) -> Data {
        var body = Data()
        body.append(string("MQTT"))
        body.append(4)                 // protocol level 3.1.1
        body.append(0x02)              // clean session
        body.append(contentsOf: [0x00, 60])   // keep-alive 60 s
        body.append(string(clientID))
        return packet(0x10, body)
    }

    static func subscribe(topic: String, packetID: UInt16) -> Data {
        var body = Data([UInt8(packetID >> 8), UInt8(packetID & 0xFF)])
        body.append(string(topic))
        body.append(0)                 // QoS 0
        return packet(0x82, body)
    }

    static func publish(topic: String, payload: Data) -> Data {
        var body = string(topic)       // QoS 0 → no packet ID; retain = 0 so nothing is stored
        body.append(payload)
        return packet(0x30, body)
    }

    /// Returns (type, body, bytesUsed) for the first complete packet, if any.
    static func nextPacket(in data: Data) -> (UInt8, Data, Int)? {
        guard data.count >= 2 else { return nil }
        let bytes = [UInt8](data)
        var multiplier = 1, length = 0, i = 1
        repeat {
            guard i < bytes.count, i <= 4 else { return nil }
            length += Int(bytes[i] & 0x7F) * multiplier
            multiplier *= 128
            i += 1
        } while bytes[i - 1] & 0x80 != 0
        guard bytes.count >= i + length else { return nil }
        return (bytes[0] & 0xF0, Data(bytes[i..<(i + length)]), i + length)
    }

    /// Extracts the payload of a QoS 0 PUBLISH body.
    static func publishPayload(_ body: Data) -> Data? {
        let b = [UInt8](body)
        guard b.count >= 2 else { return nil }
        let topicLength = Int(b[0]) << 8 | Int(b[1])
        guard b.count >= 2 + topicLength else { return nil }
        return Data(b[(2 + topicLength)...])
    }

    private static func string(_ s: String) -> Data {
        let utf8 = Data(s.utf8)
        var d = Data([UInt8(utf8.count >> 8), UInt8(utf8.count & 0xFF)])
        d.append(utf8)
        return d
    }

    private static func packet(_ header: UInt8, _ body: Data) -> Data {
        var d = Data([header])
        var length = body.count
        repeat {
            var byte = UInt8(length % 128)
            length /= 128
            if length > 0 { byte |= 0x80 }
            d.append(byte)
        } while length > 0
        d.append(body)
        return d
    }
}
