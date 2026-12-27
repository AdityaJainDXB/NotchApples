//
//  CompanionServer.swift
//  Notch Apple
//
//  The Mac end of the iPhone companion (Ultimate; protocol in CompanionKit).
//  Off until you turn it on in Settings → iPhone. While on, it listens on the
//  local network only, advertises itself with Bonjour, and answers paired
//  iPhones: things they send appear in the notch, and they can see the Mac's
//  battery and music and run a few controls. Nothing goes through a server.
//

import AppKit
import CryptoKit
import Network
import SwiftUI

struct PairedPhone: Codable, Identifiable, Equatable {
    var id: String
    var name: String
    var token: String   // base64
    var added: Date
    var lastSeen: Date?
    /// The newest request counter this phone has sent; nil for a phone whose app doesn't send one yet.
    var lastSeq: Int64?
    /// Set on the Mac: this phone may control the Mac (when "Allow remote control" is on). Absent means no.
    var canControl: Bool?
}

struct CompanionItem: Identifiable, Equatable {
    let id = UUID()
    let from: String
    let text: String?
    let url: URL?
    let date = Date()
}

@MainActor
final class CompanionServer: ObservableObject {
    static let shared = CompanionServer()

    @AppStorage("companion.enabled") var enabled = false { didSet { apply() } }
    @AppStorage("companion.copyText") var copyText = true
    @AppStorage("companion.openLinks") var openLinks = false
    /// What a paired phone may see of the notch's content. All off until switched on here: they are personal.
    @AppStorage("companion.share.clipboard") var shareClipboard = false
    @AppStorage("companion.share.notes") var shareNotes = false
    @AppStorage("companion.share.todos") var shareTodos = false
    /// The port the Mac listens on, so a phone can reach it by address (for example over Tailscale). Changing it restarts the listener.
    @AppStorage("companion.port") var port = Int(Companion.defaultPort) { didSet { if enabled { apply() } } }
    @Published private(set) var phones: [PairedPhone] = []
    @Published private(set) var code: String?
    @Published private(set) var codeExpires: Date?
    @Published private(set) var inbox: [CompanionItem] = []
    @Published private(set) var listening = false
    @Published private(set) var problem: String?
    /// Why the current code stopped working (too many wrong tries), shown beside the pairing controls.
    @Published private(set) var pairingNote: String?

    private var listener: NWListener?
    /// Connections that became remote view streams (they are exempt from the 10-second limit).
    private var streaming = Set<ObjectIdentifier>()
    private var codeTimer: Timer?
    /// Wrong pairing attempts against the current code; five and it is dead.
    private var attempts = Companion.PairingAttempts()

    private init() {
        if let data = KeychainHelper.get(.companionPhones)?.data(using: .utf8),
           let list = try? JSONDecoder().decode([PairedPhone].self, from: data) { phones = list }
    }

    var allowed: Bool { Entitlements.shared.canUse(.iphoneCompanion) }

    func apply() {
        listener?.cancel(); listener = nil; listening = false
        guard enabled, allowed else { RemoteViewHub.shared.stopAll("The iPhone companion was switched off on the Mac."); return }
        do {
            let params = NWParameters.tcp
            params.includePeerToPeer = false
            // A fixed port, so the phone can connect by address; if it is taken, fall back to any free one (Bonjour still finds us).
            let wanted = NWEndpoint.Port(rawValue: UInt16(clamping: port)) ?? NWEndpoint.Port(rawValue: Companion.defaultPort)!
            let l: NWListener
            if let fixed = try? NWListener(using: params, on: wanted) { l = fixed } else { l = try NWListener(using: params); problem = "Port \(port) is in use, so this Mac is reachable by name on the Wi-Fi only." }
            l.service = NWListener.Service(name: Host.current().localizedName ?? "Mac", type: Companion.serviceType)
            l.stateUpdateHandler = { state in
                Task { @MainActor in
                    switch state {
                    case .ready: self.listening = true; if self.problem?.hasPrefix("Port ") != true { self.problem = nil }
                    case .failed(let e): self.listening = false; self.problem = "Couldn't listen on the network: \(e.localizedDescription)"
                    default: break
                    }
                }
            }
            l.newConnectionHandler = { conn in
                Task { @MainActor in
                    // Only private networks and Tailscale may talk to us; anything else is closed before a word is read.
                    guard case .hostPort(let host, _) = conn.endpoint, Companion.isPrivatePeer("\(host)") else { conn.cancel(); return }
                    self.handle(conn)
                }
            }
            l.start(queue: .main)
            listener = l
        } catch {
            problem = error.localizedDescription
        }
    }

    // MARK: Pairing

    func startPairing(code fixed: String? = nil) {
        attempts = Companion.PairingAttempts()
        pairingNote = nil
        code = fixed ?? Companion.newCode()
        codeExpires = .now.addingTimeInterval(120)
        codeTimer?.invalidate()
        codeTimer = Timer.scheduledTimer(withTimeInterval: 120, repeats: false) { _ in
            Task { @MainActor in self.code = nil; self.codeExpires = nil }
        }
    }

    func setControl(_ phone: PairedPhone, _ on: Bool) {
        guard let i = phones.firstIndex(where: { $0.id == phone.id }) else { return }
        phones[i].canControl = on ? true : nil
        save()
        if !on { for s in RemoteViewHub.shared.sessions where s.phoneID == phone.id { s.endControl("This iPhone's control permission was removed on the Mac.") } }
    }

    func remove(_ phone: PairedPhone) {
        phones.removeAll { $0.id == phone.id }
        save()
        for s in RemoteViewHub.shared.sessions where s.phoneID == phone.id { s.stop("This iPhone was removed on the Mac.") }
    }

    private func save() {
        if let data = try? JSONEncoder().encode(phones), let s = String(data: data, encoding: .utf8) { KeychainHelper.set(s, for: .companionPhones) }
    }

    // MARK: Requests

    private var open = 0     // connections being read right now

    private func handle(_ conn: NWConnection) {
        // A device on the network could otherwise open hundreds of connections that each hold up to 1 MB for 10 seconds.
        guard open < 32 else { conn.cancel(); return }
        open += 1
        var counted = true     // .failed is followed by .cancelled: give the slot back once
        conn.stateUpdateHandler = { [weak self] state in
            switch state {
            case .cancelled, .failed:
                Task { @MainActor in if counted { counted = false; self?.open = max(0, (self?.open ?? 1) - 1) } }
            default: break
            }
        }
        conn.start(queue: .main)
        receive(conn, buffer: Data())
        // Never keep a connection longer than 10 seconds, unless it has turned into a remote view stream.
        DispatchQueue.main.asyncAfter(deadline: .now() + 10) { if !self.streaming.contains(ObjectIdentifier(conn)) { conn.cancel() } }
    }

    private func receive(_ conn: NWConnection, buffer: Data) {
        conn.receive(minimumIncompleteLength: 1, maximumLength: 65_536) { data, _, done, error in
            Task { @MainActor in
                var buf = buffer
                if let data { buf.append(data) }
                if let need = Companion.frameLength(buf), buf.count >= need {
                    self.respond(conn, frame: buf)
                } else if error == nil, !done, buf.count < 1_000_000 {
                    self.receive(conn, buffer: buf)
                } else {
                    conn.cancel()
                }
            }
        }
    }

    private func respond(_ conn: NWConnection, frame: Data) {
        guard let env = Companion.envelope(from: frame) else { conn.cancel(); return }
        let reply: Companion.Message
        let key: SymmetricKey
        var ephemeral: Data?
        if env.d == Companion.pairDevice {
            guard let result = pair(env) else { conn.cancel(); return }
            (reply, key, ephemeral) = result
        } else if env.d == "pair" {
            // The old numeric pairing: its key could be guessed offline from one captured exchange, so it isn't accepted.
            conn.cancel()
            return
        } else {
            guard allowed, let i = phones.firstIndex(where: { $0.id == env.d }),
                  let token = Data(base64Encoded: phones[i].token) else { conn.cancel(); return }
            key = Companion.key(token: token)
            guard let msg = Companion.open(env, key: key) else { conn.cancel(); return }
            phones[i].lastSeen = .now
            // A captured request can't be played back: its counter must be higher than the last one, and near our clock.
            let decision = Companion.checkSequence(last: phones[i].lastSeq, seq: msg.seq, now: .now)
            if decision.accepted {
                if decision.newLast != phones[i].lastSeq { phones[i].lastSeq = decision.newLast; save() }
                if msg.type == .stream { openStream(conn, phone: phones[i], token: token, request: msg); return }
                reply = handle(msg, from: phones[i])
            } else {
                reply = Companion.Message(type: .error, text: decision.reason ?? "That request was refused.")
            }
        }
        if let data = try? Companion.seal(reply, from: "mac", key: key, ephemeral: ephemeral) {
            conn.send(content: data, completion: .contentProcessed { _ in conn.cancel() })
        } else {
            conn.cancel()
        }
    }

    /// A `stream` request: answer it (an error, or the first reply of a remote view) and, on success, keep the connection for the stream.
    private func openStream(_ conn: NWConnection, phone: PairedPhone, token: Data, request: Companion.Message) {
        streaming.insert(ObjectIdentifier(conn))
        Task { @MainActor in
            let key = Companion.key(token: token)
            guard let result = await RemoteViewHub.shared.open(conn: conn, phone: phone, token: token, request: request),
                  let data = try? Companion.seal(result.reply, from: "mac", key: key) else { self.streaming.remove(ObjectIdentifier(conn)); conn.cancel(); return }
            if result.reply.type == .stream {
                conn.send(content: data, completion: .contentProcessed { _ in Task { @MainActor in result.start() } })
            } else {
                self.streaming.remove(ObjectIdentifier(conn))
                conn.send(content: data, completion: .contentProcessed { _ in conn.cancel() })
            }
        }
    }

    /// Answers a pairing request, or nil to drop the connection. A wrong guess counts against the code, and after five it is dead,
    /// so the code can't be guessed over the network. The reply (with the token) is sealed with a key that needs both the code
    /// and a fresh key exchange, so a recording of this can't be opened later even by someone who learns the code.
    private func pair(_ env: Companion.Envelope) -> (Companion.Message, SymmetricKey, Data)? {
        guard let code, let codeExpires, codeExpires > .now else { return nil }
        let codeKey = Companion.pairingKey(code: code)
        guard let msg = Companion.open(env, key: codeKey), msg.type == .pair,
              let phonePublic = msg.epk.flatMap({ Data(base64Encoded: $0) }), phonePublic.count == 32 else {
            attempts.recordFailure()
            if attempts.burned {
                self.code = nil
                self.codeExpires = nil
                codeTimer?.invalidate()
                pairingNote = "The code was locked after too many wrong tries. Press Pair an iPhone to get a new one."
            }
            return nil
        }
        let mine = Curve25519.KeyAgreement.PrivateKey()
        let macPublic = mine.publicKey.rawRepresentation
        guard let session = try? Companion.pairingSessionKey(code: codeKey, mine: mine, theirs: phonePublic, phonePublic: phonePublic, macPublic: macPublic) else { return nil }
        let token = Companion.newToken()
        let phone = PairedPhone(id: UUID().uuidString, name: String((msg.name ?? "iPhone").prefix(40)), token: token.base64EncodedString(), added: .now)
        phones.append(phone)
        save()
        self.code = nil
        self.codeExpires = nil
        codeTimer?.invalidate()
        attempts = Companion.PairingAttempts()
        LiveActivityCenter.shared.flash(LiveActivity(symbol: "iphone", label: "Paired", tint: .systemGreen), seconds: 2)
        return (Companion.Message(type: .paired, name: Host.current().localizedName ?? "Mac", device: phone.id, token: phone.token), session, macPublic)
    }

    private func handle(_ msg: Companion.Message, from phone: PairedPhone) -> Companion.Message {
        switch msg.type {
        case .push:
            let url = msg.url.flatMap(URL.init(string:)).flatMap { ["http", "https"].contains($0.scheme?.lowercased() ?? "") ? $0 : nil }
            let text = msg.text.map { String($0.prefix(5000)) }
            inbox.insert(CompanionItem(from: phone.name, text: text, url: url), at: 0)
            inbox = Array(inbox.prefix(20))
            if let text, copyText {
                NSPasteboard.general.clearContents()
                NSPasteboard.general.setString(text, forType: .string)
            }
            if let url, openLinks { NSWorkspace.shared.open(url) }
            let label = url?.host ?? text.map { String($0.prefix(18)) } ?? "Sent"
            LiveActivityCenter.shared.flash(LiveActivity(symbol: url != nil ? "link" : "iphone", label: label, tint: .systemBlue), seconds: 4)
            return Companion.Message(type: .ok, text: copyText && text != nil ? "Copied on the Mac" : "Shown on the Mac")
        case .status:
            return Companion.Message(type: .status, status: status())
        case .control:
            runControl(msg.action ?? "")
            return Companion.Message(type: .ok, status: status())
        default:
            return Companion.Message(type: .error, text: "Unknown request")
        }
    }

    private func runControl(_ action: String) {
        switch action {
        case "playPause": MediaControl.send(.playPause)
        case "next": MediaControl.send(.next)
        case "previous": MediaControl.send(.previous)
        case "toggleNotch": AppDelegate.current?.toggleNotch()
        case "timer5": CountdownTimer.shared.startTimer(seconds: 300)
        case "timer25": CountdownTimer.shared.startTimer(seconds: 1500)
        case "stopTimer": CountdownTimer.shared.resetTimer()
        case "keepAwake": KeepAwake.shared.start(minutes: 60)
        default: break
        }
    }

    private func status() -> Companion.Status {
        let b = LiveActivityCenter.battery()
        let music = DemoHooks.isDemo ? nil : NowPlayingMonitor.shared.current
        let timer = CountdownTimer.shared
        var s = Companion.Status(macName: Host.current().localizedName ?? "Mac", battery: b?.percent, charging: b?.charging ?? false,
                                playing: music?.isPlaying ?? false, title: music?.title, artist: music?.artist,
                                timer: timer.timerRunning ? FocusTimer.format(timer.remaining) : nil,
                                notchOpen: AppDelegate.current?.notch?.isOpen ?? false, tier: Entitlements.shared.tier.name)
        // Never send what a password manager marked as secret (the clipboard history skips the same types).
        let board = NSPasteboard.general
        let secret = board.types?.contains { ClipboardHistory.privateTypes.contains($0.rawValue) } ?? false
        if shareClipboard, !secret, let text = board.string(forType: .string), !text.isEmpty { s.clipboard = String(text.prefix(1000)) }
        if shareNotes { s.notes = NotesStore.shared.notes.prefix(8).map { String($0.text.split(separator: "\n", omittingEmptySubsequences: true).first?.prefix(120) ?? "Empty note") } }
        if shareTodos { s.todos = TodoStore.shared.items.filter { !$0.done }.prefix(12).map { Companion.TodoLine(text: String($0.text.prefix(120)), done: false) } }
        var alerts: [String] = []
        if let a = LiveActivityCenter.shared.current, let label = a.label ?? a.leftText { alerts.append(label) }
        if let b, b.percent <= 20, !b.charging { alerts.append("Battery low: \(b.percent)%") }
        s.alerts = alerts
        return s
    }
}

/// Settings → iPhone (Ultimate).
struct CompanionSettings: View {
    @ObservedObject private var server = CompanionServer.shared
    @ObservedObject private var entitlements = Entitlements.shared
    @ObservedObject private var hub = RemoteViewHub.shared
    @State private var tailscale = Companion.tailscaleAddresses()

    var body: some View {
        Form {
            Section {
                Toggle(isOn: $server.enabled) {
                    Text("Allow the iPhone companion")
                    Text("Listens on your local network only. Paired iPhones can send text and links to the notch, see the battery and music, and run a few controls.")
                }
                .disabled(!entitlements.canUse(.iphoneCompanion))
                if server.enabled {
                    LabeledContent("Status", value: server.listening ? "Ready on this network" : "Starting…")
                    if let p = server.problem { Text(p).foregroundStyle(.orange) }
                }
            } header: {
                HStack(spacing: 6) {
                    Text("iPhone companion")
                    if !entitlements.canUse(.iphoneCompanion) { TierBadge(tier: .ultimate) }
                }
            } footer: {
                Text("Get the iPhone app from the latest GitHub release (NotchAppleCompanion.ipa) and install it with Sideloadly using your Apple ID. With a free Apple ID, Apple asks you to re-install it every 7 days.")
            }

            if server.enabled && entitlements.canUse(.iphoneCompanion) {
                remoteViewSection
                Section {
                    if let code = server.code, let expires = server.codeExpires {
                        HStack {
                            Text(Companion.displayCode(code)).font(.system(size: 26, weight: .bold, design: .monospaced)).kerning(2).textSelection(.enabled)
                            Spacer()
                            Text(expires, style: .timer).foregroundStyle(.secondary).monospacedDigit()
                        }
                        Text("On your iPhone, open Notch Apple, tap this Mac and type the code. It works once, for 2 minutes, and stops after 5 wrong tries.").font(.caption).foregroundStyle(.secondary)
                    } else {
                        Button("Pair an iPhone…") { server.startPairing() }
                        if let note = server.pairingNote { Text(note).font(.caption).foregroundStyle(.orange) }
                    }
                    ForEach(server.phones) { p in
                        HStack {
                            Image(systemName: "iphone")
                            VStack(alignment: .leading) {
                                Text(p.name)
                                Text(p.lastSeen.map { "Last used \($0.formatted(.relative(presentation: .named)))" } ?? "Paired \(p.added.formatted(date: .abbreviated, time: .omitted))")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Toggle("May control", isOn: Binding(get: { p.canControl == true }, set: { server.setControl(p, $0) })).toggleStyle(.checkbox)
                                .help("Lets this iPhone click and type on this Mac, when “Allow remote control” is on")
                            Button("Remove", role: .destructive) { server.remove(p) }
                        }
                    }
                } header: {
                    Text("Paired iPhones")
                }

                Section {
                    Toggle("The clipboard", isOn: $server.shareClipboard)
                    Toggle("Notes (the first line of the newest)", isOn: $server.shareNotes)
                    Toggle("To-dos (open tasks)", isOn: $server.shareTodos)
                } header: {
                    Text("Shown on the iPhone")
                } footer: {
                    Text("Now Playing, battery, timers and what the notch is showing are always shown to a paired iPhone. The clipboard, notes and to-dos are personal, so they stay off until you switch them on.")
                }
                Section {
                    Toggle("Copy text from the iPhone to the clipboard", isOn: $server.copyText)
                    Toggle("Open links from the iPhone right away", isOn: $server.openLinks)
                    ForEach(server.inbox) { item in
                        HStack {
                            Image(systemName: item.url != nil ? "link" : "text.bubble")
                            VStack(alignment: .leading) {
                                Text(item.url?.absoluteString ?? item.text ?? "").lineLimit(2)
                                Text("\(item.from) · \(item.date.formatted(date: .omitted, time: .shortened))").font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            if let url = item.url { Button("Open") { NSWorkspace.shared.open(url) } }
                            else if let t = item.text { Button("Copy") { NSPasteboard.general.clearContents(); NSPasteboard.general.setString(t, forType: .string) } }
                        }
                    }
                } header: {
                    Text("From your iPhone")
                }
            }
        }
        .formStyle(.grouped)
    }

    /// Reaching this Mac from anywhere, and letting a paired phone watch the screen.
    @ViewBuilder private var remoteViewSection: some View {
        Section {
            Toggle(isOn: $hub.allowView) {
                Text("Allow viewing this Mac's screen")
                Text("A paired iPhone can watch this screen live. Off by default. While someone is watching, the notch shows an eye and you can stop it here.")
            }
            if hub.allowView {
                LabeledContent("Screen Recording") {
                    if hub.screenAccess { Label("Allowed", systemImage: "checkmark.circle.fill").foregroundStyle(.green) }
                    else { Button("Allow…") { _ = ScreenPermission.request(); ScreenPermission.openSettings() } }
                }
            }
            ForEach(hub.sessions.indices, id: \.self) { i in
                HStack {
                    Label(hub.sessions[i].controlling ? "\(hub.sessions[i].phoneName) is controlling" : "\(hub.sessions[i].phoneName) is watching",
                          systemImage: hub.sessions[i].controlling ? "hand.point.up.left.fill" : "eye.fill").foregroundStyle(hub.sessions[i].controlling ? .red : .orange)
                    Spacer()
                    Button("Stop", role: .destructive) { hub.sessions[i].stop("The Mac ended the session.") }
                }
            }
            Toggle(isOn: $hub.allowControl) {
                Text("Allow remote control")
                Text("A paired iPhone that you allow below can click, type and scroll on this Mac. Off by default. Needs Accessibility. Shows a red hand beside the notch and a notification while it is in use; Control-Option-Shift-K stops it at once.")
            }
            if hub.allowControl && !RemoteInput.trusted {
                LabeledContent("Accessibility") { Button("Allow…") { _ = AXIsProcessTrustedWithOptions([kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary) } }
            }
            LabeledContent("Tailscale") {
                if tailscale.isEmpty { Text("Not running on this Mac").foregroundStyle(.secondary) }
                else { Text(tailscale.map { "\($0):\(server.port)" }.joined(separator: "  ")).textSelection(.enabled).font(.system(.body, design: .monospaced)) }
            }
            Stepper("Port \(server.port)", value: $server.port, in: 1024...65535)
        } header: {
            Text("Remote view")
        } footer: {
            Text("To reach this Mac when your phone isn't on the same Wi-Fi, install Tailscale on both and sign in to the same account. In the iPhone app choose Connect over Tailscale and enter the address above. Nothing is opened to the public internet: only your own devices on your Wi-Fi or tailnet can connect, and the phone must be paired. Use Tailscale's access controls to limit it to your phone.")
        }
        .onAppear { tailscale = Companion.tailscaleAddresses(); hub.refreshAccess() }
    }
}
