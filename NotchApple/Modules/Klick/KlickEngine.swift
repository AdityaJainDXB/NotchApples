//
//  KlickEngine.swift
//  Notch Apple
//
//  Klick (Pro): your keyboard sounds like a mechanical one, in any app. Pick a sound (Cream, Holy Panda, Blue, Red,
//  Brown, Topre, Typewriter or Bubble), set its volume, and every key you press plays it: three slightly different
//  key-down sounds so fast typing sounds natural, bigger ones for the space bar and Enter, and a soft key-up.
//
//  Hearing keys in other apps needs Accessibility (the same permission as the text expander). Only the fact that a
//  key went down or up is used, to pick a sound: nothing you type is read, kept or sent anywhere. The sounds are small
//  WAV files shared with the Windows app (made by scripts/klick_sounds.py). Off, it listens to nothing and the audio
//  engine is stopped.
//

import AppKit
import AVFoundation
import SwiftUI

@MainActor
final class KlickEngine: ObservableObject {
    static let shared = KlickEngine()

    struct Pack: Identifiable {
        let id: String
        let name: String
        let blurb: String
        let symbol: String
        /// Premium sounds are not in the app: they are downloaded from the licence server with a real key.
        var remote = false
    }

    static let packs: [Pack] = [
        Pack(id: "mechanical", name: "Mechanical", blurb: "The classic clacky keyboard: a sharp click, a hard clack and a crisp release.", symbol: "keyboard"),
        Pack(id: "cream", name: "Cream", blurb: "Deep, smooth thock. Linear, like NovelKeys Creams.", symbol: "drop.fill"),
        Pack(id: "holypanda", name: "Holy Panda", blurb: "Bassy and tactile, with a bump on the way down.", symbol: "pawprint.fill"),
        Pack(id: "blue", name: "Blue", blurb: "Loud and clicky. Everyone will know you're typing.", symbol: "bolt.fill"),
        Pack(id: "red", name: "Red", blurb: "Light, quick and linear. Higher and softer.", symbol: "flame.fill"),
        Pack(id: "brown", name: "Brown", blurb: "A gentle tactile bump, quieter than Blue.", symbol: "leaf.fill"),
        Pack(id: "topre", name: "Topre", blurb: "Muted, rounded thock of rubber domes.", symbol: "circle.fill"),
        Pack(id: "typewriter", name: "Typewriter", blurb: "Metal clack, and a bell on Enter.", symbol: "doc.text.fill"),
        Pack(id: "cherryblack", name: "Cherry MX Black", blurb: "Deep, heavy linear. A smooth, low thock.", symbol: "cloud.fill", remote: true),
        Pack(id: "gateronink", name: "Gateron Ink", blurb: "Creamy and rounded, a softer thock than Cream.", symbol: "cloud.fill", remote: true),
        Pack(id: "alps", name: "Alps", blurb: "Crisp and clicky, with a bright snap.", symbol: "cloud.fill", remote: true),
        Pack(id: "modelm", name: "Buckling spring", blurb: "The loud, ringing click of an old IBM keyboard.", symbol: "cloud.fill", remote: true),
        Pack(id: "bubble", name: "Bubble", blurb: "Playful pops. Not a real switch, just fun.", symbol: "bubbles.and.sparkles.fill"),
    ]

    /// The on / off switch.
    @AppStorage("klick.on") var isOn = false { didSet { apply() } }
    @AppStorage("klick.pack") var packID = "cream" { didSet { loadPack() } }
    /// A key-up sound as well as the key-down one.
    @AppStorage("klick.keyUp") var keyUpSound = true
    /// Volume for each sound, 0…1, as "cream=0.7,blue=0.4".
    @AppStorage("klick.volumes") private var volumesRaw = ""
    /// True while the switch is on but macOS hasn't allowed Accessibility, so only keys typed in Notch Apple sound.
    @Published private(set) var needsAccessibility = false
    /// Briefly true on each key, for the little light in the tab.
    @Published private(set) var lastKey = Date.distantPast
    /// Premium packs being downloaded right now, and why one couldn't be.
    @Published private(set) var downloading = Set<String>()
    @Published private(set) var packProblem: [String: String] = [:]

    private let engine = AVAudioEngine()
    private var players: [AVAudioPlayerNode] = []
    private var nextPlayer = 0
    private var format: AVAudioFormat?
    private var sounds: [String: [AVAudioPCMBuffer]] = [:]     // "down" (three), "up", "space", "enter"
    private var loadedPack = ""
    private var globalMonitor: Any?
    private var localMonitor: Any?
    private var held = Set<UInt16>()
    private var variant = 0
    private var configObserver: NSObjectProtocol?

    var pack: Pack { Self.packs.first { $0.id == packID } ?? Self.packs[0] }

    // MARK: Volume per sound

    private var volumes: [String: Double] {
        get {
            var out: [String: Double] = [:]
            for pair in volumesRaw.split(separator: ",") {
                let kv = pair.split(separator: "=")
                if kv.count == 2, let v = Double(kv[1]) { out[String(kv[0])] = v }
            }
            return out
        }
        set { volumesRaw = newValue.map { "\($0.key)=\(String(format: "%.2f", $0.value))" }.sorted().joined(separator: ",") }
    }

    func volume(for id: String) -> Double { volumes[id] ?? 0.6 }

    func setVolume(_ value: Double, for id: String) {
        var v = volumes
        v[id] = min(max(value, 0), 1)
        volumes = v
        objectWillChange.send()
    }

    // MARK: On and off

    /// Starts or stops listening to match the switch and the license. Safe to call often.
    func apply() {
        let want = isOn && Entitlements.shared.canUse(Feature.klick)
        if want { start() } else { stop() }
        objectWillChange.send()
    }

    /// Rechecks Accessibility (the heartbeat calls this every 30 s).
    func refreshPermission() {
        let need = isOn && globalMonitor != nil && !Self.hasKeyAccess
        if need != needsAccessibility { needsAccessibility = need }
    }

    /// Hearing keys in other apps needs Accessibility, and recent macOS versions also want Input Monitoring.
    /// Either one lets a global key monitor receive events, so the note stays away once both are granted.
    static var hasKeyAccess: Bool { AXIsProcessTrusted() && CGPreflightListenEventAccess() }

    private func start() {
        if globalMonitor == nil {
            if !AXIsProcessTrusted() {
                AXIsProcessTrustedWithOptions([kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary)
            }
            if !CGPreflightListenEventAccess() { CGRequestListenEventAccess() }
            globalMonitor = NSEvent.addGlobalMonitorForEvents(matching: [.keyDown, .keyUp]) { event in
                MainActor.assumeIsolated { KlickEngine.shared.handle(event) }
            }
            // Keys typed in Notch Apple itself (Settings, the notch) never reach the global monitor.
            localMonitor = NSEvent.addLocalMonitorForEvents(matching: [.keyDown, .keyUp]) { event in
                MainActor.assumeIsolated { KlickEngine.shared.handle(event) }
                return event
            }
        }
        needsAccessibility = !Self.hasKeyAccess
        startAudio()
        scheduleIdleStop()
    }

    private func stop() {
        if let m = globalMonitor { NSEvent.removeMonitor(m) }
        if let m = localMonitor { NSEvent.removeMonitor(m) }
        globalMonitor = nil
        localMonitor = nil
        held.removeAll()
        needsAccessibility = false
        if engine.isRunning { engine.stop() }
    }

    // MARK: Keys

    private func handle(_ event: NSEvent) {
        switch event.type {
        case .keyDown:
            guard !event.isARepeat else { return }      // holding a key down repeats it; a real switch only clicks once
            held.insert(event.keyCode)
            switch event.keyCode {
            case 49: play("space")
            case 36, 76: play("enter")
            default: play("down")
            }
        case .keyUp:
            guard held.remove(event.keyCode) != nil, keyUpSound else { return }
            play("up")
        default:
            break
        }
    }

    /// Plays one of the current pack's sounds ("down", "up", "space" or "enter").
    func play(_ kind: String, pack id: String? = nil) {
        if let id, id != loadedPack { packID = id }
        startAudio()
        guard let list = sounds[kind] ?? sounds["down"], !list.isEmpty, !players.isEmpty else { return }
        let buffer: AVAudioPCMBuffer
        if kind == "down" { variant = (variant + 1 + Int.random(in: 0...1)) % list.count; buffer = list[variant] } else { buffer = list[0] }
        guard engine.isRunning else { return }       // the output device is busy or changed: skip the click rather than crash
        let player = players[nextPlayer]
        nextPlayer = (nextPlayer + 1) % players.count
        player.volume = Float(volume(for: packID))
        player.scheduleBuffer(buffer, at: nil, options: .interrupts)
        if !player.isPlaying { player.play() }
        if kind != "up" { lastKey = .now }
        scheduleIdleStop()
    }

    /// The audio engine keeps the sound hardware awake, so it is switched off 15 s after the last click and started again by the next one.
    private var idleStop: DispatchWorkItem?
    private func scheduleIdleStop() {
        idleStop?.cancel()
        let work = DispatchWorkItem { [weak self] in
            MainActor.assumeIsolated {
                guard let self, self.engine.isRunning, Date.now.timeIntervalSince(self.lastKey) >= 14 else { return }
                self.players.forEach { $0.stop() }
                self.engine.stop()
                self.engine.prepare()       // so the next key starts it without a wait
            }
        }
        idleStop = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 15, execute: work)
    }

    /// The sound of a few keys, to hear a pack before you choose it.
    func preview(_ id: String) {
        packID = id
        guard loadedPack == id else { return }      // a premium pack plays once it has downloaded
        for (i, kind) in ["down", "down", "up", "down", "space"].enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.11) { [weak self] in self?.play(kind) }
        }
    }

    // MARK: Audio

    private func startAudio() {
        if loadedPack != packID { loadPack() }
        guard let format else { return }
        if players.isEmpty {
            for _ in 0..<10 {
                let p = AVAudioPlayerNode()
                engine.attach(p)
                engine.connect(p, to: engine.mainMixerNode, format: format)
                players.append(p)
            }
            // A new output (headphones plugged in) stops the engine; start it again.
            configObserver = NotificationCenter.default.addObserver(forName: .AVAudioEngineConfigurationChange, object: engine, queue: .main) { _ in
                MainActor.assumeIsolated {
                    let k = KlickEngine.shared
                    if k.isOn, !k.engine.isRunning { try? k.engine.start() }
                }
            }
        }
        if !engine.isRunning {
            engine.prepare()
            try? engine.start()
        }
    }

    // MARK: Premium packs (from the server)

    static func remoteFolder(_ id: String) -> URL {
        FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Notch apple/klick/\(id)", isDirectory: true)
    }

    /// True when the sounds are on this Mac: built in, or a premium pack already downloaded.
    func isAvailable(_ p: Pack) -> Bool {
        !p.remote || FileManager.default.fileExists(atPath: Self.remoteFolder(p.id).appendingPathComponent("down1.wav").path)
    }

    /// Downloads a premium pack with this Mac's token. The server gives it only to a real key.
    private var lastAttempt: [String: Date] = [:]

    /// Fetches the packs that aren't on this Mac yet, so all thirteen are ready before you pick one.
    func fetchMissing() {
        guard Entitlements.shared.canUse(Feature.klick) else { return }
        for p in Self.packs where !isAvailable(p) { fetchRemote(p.id) }
    }

    private func fetchRemote(_ id: String) {
        guard !downloading.contains(id), Date().timeIntervalSince(lastAttempt[id] ?? .distantPast) > 60 else { return }
        lastAttempt[id] = .now
        downloading.insert(id); packProblem[id] = nil
        Task {
            let result = await EntitlementService.shared.download("klick/\(id).pack")
            switch result {
            case .success(let data):
                if let files = PackFile.parse(data), files.contains(where: { $0.name == "down1.wav" }) {
                    let folder = Self.remoteFolder(id)
                    try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
                    for f in files { try? f.data.write(to: folder.appendingPathComponent(f.name), options: .atomic) }
                } else { packProblem[id] = "The download was damaged. Try again." }
            case .failure(let e):
                packProblem[id] = e.message
                if packID == id { packID = "cream" }      // never leave the keyboard silent
            }
            downloading.remove(id)
            if packID == id, isAvailable(pack) { loadPack() }
            objectWillChange.send()
        }
    }

    private func loadPack() {
        let current = pack
        let base: URL?
        if current.remote {
            guard isAvailable(current) else { fetchRemote(current.id); return }     // keeps the last sounds until it arrives
            base = Self.remoteFolder(current.id)
        } else {
            base = Bundle.main.url(forResource: "klick", withExtension: nil)?.appendingPathComponent(packID)
        }
        guard let folder = base else { return }
        func load(_ name: String) -> AVAudioPCMBuffer? {
            guard let file = try? AVAudioFile(forReading: folder.appendingPathComponent("\(name).wav")),
                  let buffer = AVAudioPCMBuffer(pcmFormat: file.processingFormat, frameCapacity: AVAudioFrameCount(file.length)) else { return nil }
            do { try file.read(into: buffer) } catch { return nil }
            return buffer
        }
        var out: [String: [AVAudioPCMBuffer]] = [:]
        out["down"] = ["down1", "down2", "down3"].compactMap(load)
        for kind in ["up", "space", "enter"] { if let b = load(kind) { out[kind] = [b] } }
        guard let first = out["down"]?.first else { return }
        // Every pack is made at the same rate and channel count, so the players never need reconnecting.
        if format == nil { format = first.format }
        sounds = out
        loadedPack = packID
        objectWillChange.send()
    }
}
