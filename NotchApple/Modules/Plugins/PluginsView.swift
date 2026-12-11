//
//  PluginsView.swift
//  Notch Apple
//
//  Plugins: your own notch widgets, in any language. Every script in
//  ~/Library/Application Support/Notch apple/Plugins runs and its output shows
//  as a card. The format is a simple, xbar-like one:
//
//    first line           → the card's headline
//    other lines          → body text
//    text | href=https:…  → a line you can click to open a link
//    text | run=command   → a line you can click to run a shell command
//
//  The refresh interval goes in the file name: weather.10m.sh, cpu.5s.py,
//  news.1h.rb (default 5 minutes). Scripts only run while the tab is open or
//  when their interval is due, and are stopped after 10 seconds.
//
//  Plugin SDK (Ultimate, see docs/PLUGINS.md):
//    activity: text=42% symbol=hammer.fill progress=0.42 color=34C759
//                          → shows beside the closed notch (Live Activities API)
//  Plugins can also be Home widgets, and keep running in the background.
//  The community gallery installs plugins from the repo's plugins/ folder.
//

import AppKit
import SwiftUI

@MainActor
final class PluginHost: ObservableObject {
    static let shared = PluginHost()

    struct Line: Identifiable, Hashable {
        let id = UUID()
        let text: String
        let href: URL?
        let run: String?
    }

    struct Plugin: Identifiable {
        var id: String { url.path }
        let url: URL
        let name: String
        let interval: TimeInterval
        var headline = "…"
        var lines: [Line] = []
        var lastRun = Date.distantPast
        var failed = false
    }

    @Published private(set) var plugins: [Plugin] = []
    private var timer: Timer?

    nonisolated static var folder: URL {
        let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return support.appendingPathComponent("Notch apple/Plugins", isDirectory: true)
    }

    func start() {
        reload()
        guard timer == nil else { return }
        timer = Power.timer(1) { [weak self] in self?.runDue() }
    }

    func stop() { timer?.invalidate(); timer = nil }

    func reload() {
        try? FileManager.default.createDirectory(at: Self.folder, withIntermediateDirectories: true)
        let files = (try? FileManager.default.contentsOfDirectory(at: Self.folder, includingPropertiesForKeys: nil))?
            .filter { !$0.lastPathComponent.hasPrefix(".") }
            .sorted { $0.lastPathComponent < $1.lastPathComponent } ?? []
        plugins = files.map { url in
            let parts = url.deletingPathExtension().lastPathComponent.split(separator: ".")
            let interval = parts.count > 1 ? Self.parseInterval(String(parts.last!)) : nil
            return Plugin(url: url, name: String(parts.first ?? "Plugin").replacingOccurrences(of: "-", with: " ").capitalized,
                          interval: max(interval ?? 300, 5))   // a file named x.0s.sh used to respawn every second
        }
        runDue(force: true)
    }

    private static func parseInterval(_ s: String) -> TimeInterval? {
        guard let unit = s.last, let n = Double(s.dropLast()) else { return nil }
        switch unit {
        case "s": return max(1, n)
        case "m": return n * 60
        case "h": return n * 3600
        case "d": return n * 86400
        default: return nil
        }
    }

    private var running = Set<URL>()

    private func runDue(force: Bool = false) {
        for i in plugins.indices where force || Date.now.timeIntervalSince(plugins[i].lastRun) >= plugins[i].interval {
            let url = plugins[i].url
            // A plugin that is still running from the last time is left alone, so slow plugins can't pile up threads.
            guard !running.contains(url) else { continue }
            plugins[i].lastRun = .now
            running.insert(url)
            // A plain background queue, not Swift's shared task pool: a plugin that blocks must not stall the app's async work.
            DispatchQueue.global(qos: .utility).async {
                let result = Self.execute(url)
                DispatchQueue.main.async { self.running.remove(url); self.update(url, result) }
            }
        }
    }

    private func update(_ url: URL, _ result: (ok: Bool, output: String)) {
        guard let i = plugins.firstIndex(where: { $0.url == url }) else { return }
        var lines = result.output.split(separator: "\n", omittingEmptySubsequences: false).map(String.init).filter { $0 != "---" }
        // SDK: "activity: key=value …" lines become a live activity (Ultimate).
        let activity = lines.filter { $0.hasPrefix("activity:") }
        lines.removeAll { $0.hasPrefix("activity:") }
        if let a = activity.last, Entitlements.shared.canUse(.pluginSDK) {
            var q = PluginSDK.keyValues(String(a.dropFirst("activity:".count)))
            q["id"] = "plugin-" + url.lastPathComponent
            q["seconds"] = q["seconds"] ?? String(Int(plugins[i].interval * 2 + 30))
            ExternalActivities.shared.handle(q, end: q["end"] == "true")
        }
        plugins[i].failed = !result.ok
        plugins[i].headline = Self.parse(lines.first ?? "").text
        plugins[i].lines = lines.dropFirst().filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }.map(Self.parse)
    }

    /// Ultimate: keep plugins running while the tab is closed (for Home widgets and activities).
    @AppStorage("plugins.background") var runInBackground = true
    var keepRunning: Bool { runInBackground && Entitlements.shared.canUse(.pluginSDK) }

    private static func parse(_ raw: String) -> Line {
        let parts = raw.components(separatedBy: " | ")
        var href: URL?, run: String?
        for p in parts.dropFirst() {
            // Only web links: a plugin line can't open another app's URL scheme or a file.
            if p.hasPrefix("href=") { href = URL(string: String(p.dropFirst(5))).flatMap { ["http", "https"].contains($0.scheme?.lowercased() ?? "") ? $0 : nil } }
            if p.hasPrefix("run=") { run = String(p.dropFirst(4)) }
        }
        return Line(text: parts[0], href: href, run: run)
    }

    nonisolated private static func execute(_ url: URL) -> (ok: Bool, output: String) {
        let p = Process()
        if FileManager.default.isExecutableFile(atPath: url.path) {
            p.executableURL = url
        } else {
            p.executableURL = URL(fileURLWithPath: "/bin/zsh")
            p.arguments = [url.path]
        }
        p.currentDirectoryURL = folder
        var env = ProcessInfo.processInfo.environment
        env["PATH"] = "/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"
        env["NOTCH_APPLE"] = "1"
        p.environment = env
        let pipe = Pipe()
        p.standardOutput = pipe
        p.standardError = pipe
        // Read as the output arrives instead of waiting for the pipe to close: a background child that keeps it open
        // (`sleep 600 &`) must not hold this run forever.
        let output = Output()
        pipe.fileHandleForReading.readabilityHandler = { h in
            let d = h.availableData
            if d.isEmpty { h.readabilityHandler = nil } else { output.append(d) }
        }
        let finished = DispatchSemaphore(value: 0)
        p.terminationHandler = { _ in finished.signal() }
        do { try p.run() } catch { pipe.fileHandleForReading.readabilityHandler = nil; return (false, "Couldn't run: \(error.localizedDescription)") }
        if finished.wait(timeout: .now() + 10) == .timedOut {
            p.terminate()
            if finished.wait(timeout: .now() + 2) == .timedOut { kill(p.processIdentifier, SIGKILL); _ = finished.wait(timeout: .now() + 2) }
        }
        pipe.fileHandleForReading.readabilityHandler = nil
        // The exit can be seen before the last bytes were read: take what is still in the pipe without waiting for it to close.
        let fd = pipe.fileHandleForReading.fileDescriptor
        _ = fcntl(fd, F_SETFL, fcntl(fd, F_GETFL) | O_NONBLOCK)
        var buf = [UInt8](repeating: 0, count: 8192)
        while true { let n = read(fd, &buf, buf.count); if n <= 0 { break }; output.append(Data(buf[0..<n])) }
        return (p.terminationStatus == 0, String(decoding: output.data.prefix(20_000), as: UTF8.self))
    }

    /// Collects a plugin's output as it arrives, from the reading thread.
    private final class Output: @unchecked Sendable {
        private let lock = NSLock()
        private var bytes = Data()
        func append(_ d: Data) { lock.lock(); if bytes.count < 40_000 { bytes.append(d) }; lock.unlock() }
        var data: Data { lock.lock(); defer { lock.unlock() }; return bytes }
    }

    func perform(_ line: Line) {
        if let href = line.href { NSWorkspace.shared.open(href); AppDelegate.current?.notch?.closeNotch() }
        if let run = line.run {
            // The command comes from a plugin file: show it and ask first (Cancel is the default button).
            let alert = NSAlert()
            alert.messageText = "Run this command?"
            alert.informativeText = String(run.prefix(400))
            alert.addButton(withTitle: "Cancel")
            alert.addButton(withTitle: "Run")
            guard alert.runModal() == .alertSecondButtonReturn else { return }
            let p = Process()
            p.executableURL = URL(fileURLWithPath: "/bin/zsh")
            p.arguments = ["-c", run]
            try? p.run()
        }
    }

    /// Writes a small example plugin so people can see the format.
    func createExample() {
        let url = Self.folder.appendingPathComponent("hello.1m.sh")
        let script = """
        #!/bin/zsh
        # A Notch Apple plugin. First line = headline, other lines = body.
        # Add " | href=https://…" to make a line a link, or " | run=command" to run something.
        echo "Uptime $(uptime | sed 's/.*up \\([^,]*\\),.*/\\1/')"
        echo "Logged in as $USER"
        echo "Disk: $(df -h / | awk 'NR==2 {print $4}') free"
        echo "Open the plugin folder | run=open \\"$HOME/Library/Application Support/Notch apple/Plugins\\""
        echo "Plugin guide | href=https://github.com/AdityaJainDXB/NotchApples#plugins"
        """
        try? FileManager.default.createDirectory(at: Self.folder, withIntermediateDirectories: true)
        try? script.write(to: url, atomically: true, encoding: .utf8)
        try? FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: url.path)
        reload()
    }
}

struct PluginsView: View {
    @StateObject private var host = PluginHost.shared
    @State private var showGallery = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Plugins").sectionTitle()
                Text("Scripts in your Plugins folder").font(.system(size: 11)).foregroundStyle(Theme.textSecondary)
                Spacer()
                Button { showGallery = true } label: { Label("Gallery", systemImage: "square.grid.2x2") }
                    .buttonStyle(PurpleButtonStyle(prominent: false))
                    .help("Community plugins (Ultimate)")
                Button("Add example") { host.createExample() }.buttonStyle(PurpleButtonStyle(prominent: false))
                Button { NSWorkspace.shared.open(PluginHost.folder); AppDelegate.current?.notch?.closeNotch() } label: {
                    Label("Open folder", systemImage: "folder")
                }
                .buttonStyle(PurpleButtonStyle(prominent: false))
                IconButton(systemImage: "arrow.clockwise", help: "Reload and run all") { host.reload() }
            }
            if host.plugins.isEmpty {
                Text("No plugins yet. Put a script (shell, Python, anything with a #! line) in the Plugins folder, or add the example. Its output shows here; the file name sets how often it runs, e.g. weather.10m.sh.")
                    .font(.system(size: 12)).foregroundStyle(Theme.textSecondary).fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 200), spacing: 10)], spacing: 10) {
                        ForEach(host.plugins) { plugin in card(plugin) }
                    }
                }
            }
        }
        .onAppear { host.start() }
        .onDisappear { if !host.keepRunning { host.stop() } }
        .sheet(isPresented: $showGallery) { PluginGallery() }
    }

    private func card(_ plugin: PluginHost.Plugin) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(plugin.name).font(.system(size: 11, weight: .semibold)).foregroundStyle(Theme.textSecondary)
                Spacer()
                if plugin.failed { Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(.orange).help("The script exited with an error") }
            }
            Text(plugin.headline).font(.system(size: 15, weight: .bold)).foregroundStyle(.white).lineLimit(2)
            ForEach(plugin.lines.prefix(6)) { line in
                if line.href != nil || line.run != nil {
                    Button { host.perform(line) } label: {
                        Label(line.text, systemImage: line.href != nil ? "link" : "play.fill").lineLimit(1)
                    }
                    .buttonStyle(MetalPlainStyle()).font(.system(size: 12)).foregroundStyle(Theme.accentBright)
                } else {
                    Text(line.text).font(.system(size: 12)).foregroundStyle(Theme.textSecondary).lineLimit(2)
                }
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, minHeight: 90, alignment: .topLeading)
        .background(Theme.surface, in: RoundedRectangle(cornerRadius: 12))
        .overlay(RoundedRectangle(cornerRadius: 12).strokeBorder(Theme.separator))
    }
}

// MARK: - Gallery (Ultimate)

/// Community plugins listed in the repo's plugins/index.json. Installing copies the
/// script into your Plugins folder; plugins run commands on your Mac, so only
/// install ones you trust (you can read each one first).
struct PluginGallery: View {
    struct Entry: Decodable, Identifiable {
        var id: String { file }
        let name: String
        let description: String
        let author: String
        let file: String
        /// SHA-256 of the file, lowercase hex. The index is signed, so this is what the downloaded file has to match.
        let sha256: String?
    }

    static let base = "https://raw.githubusercontent.com/AdityaJainDXB/NotchApples/main/plugins/"
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var entitlements = Entitlements.shared
    @State private var entries: [Entry] = []
    @State private var status: String?
    @State private var installed: Set<String> = []

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Plugin gallery").font(.title2.bold())
                if !entitlements.canUse(.pluginGallery) { TierBadge(tier: .ultimate) }
                Spacer()
                Button("Done") { dismiss() }.keyboardShortcut(.defaultAction)
            }
            Text("Plugins run commands on your Mac. Read one before installing it (View source), and only install ones you trust.")
                .font(.callout).foregroundStyle(.secondary)
            if let status { Text(status).font(.caption).foregroundStyle(.orange) }
            List(entries) { e in
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(e.name).font(.headline)
                        Text(e.description).font(.callout).foregroundStyle(.secondary)
                        Text("by \(e.author) · \(e.file)").font(.caption).foregroundStyle(.tertiary)
                    }
                    Spacer()
                    Link("View source", destination: URL(string: "https://github.com/AdityaJainDXB/NotchApples/blob/main/plugins/\(e.file)")!)
                        .font(.caption)
                    Button(installed.contains(e.file) ? "Installed" : "Install") { Task { await install(e) } }
                        .disabled(installed.contains(e.file) || !entitlements.canUse(.pluginGallery))
                }
                .padding(.vertical, 4)
            }
        }
        .padding(20)
        .frame(width: 560, height: 440)
        .task { await load() }
    }

    /// The list is only trusted if it carries a valid signature from the release key (see PluginPinning). A branch
    /// anyone with write access can change isn't a reason to trust it, so an unsigned or altered list shows nothing.
    private func load() async {
        guard let url = URL(string: Self.base + "index.json"), let sigURL = PluginPinning.signatureURL(for: url),
              let (data, response) = try? await URLSession.shared.data(from: url), (response as? HTTPURLResponse)?.statusCode == 200
        else { status = "Couldn't load the gallery. Check your connection."; return }
        // A clean 404 means no signature file; any other failure is a failure, not "unsigned".
        var signature: String?
        if let (sig, r) = try? await URLSession.shared.data(from: sigURL), let code = (r as? HTTPURLResponse)?.statusCode {
            if code == 200, sig.count <= 1024 { signature = String(data: sig, encoding: .utf8) }
            else if code != 404 { status = "Couldn't check the gallery's signature. Try again later."; return }
        } else { status = "Couldn't check the gallery's signature. Try again later."; return }
        switch PluginPinning.verifyIndex(data, signatureText: signature) {
        case .verified: break
        case .unsigned: status = "The gallery isn't signed, so it isn't shown."; return
        case .invalid(let reason): status = reason; return
        }
        guard let list = try? JSONDecoder().decode([Entry].self, from: data) else { status = "Couldn't read the gallery."; return }
        entries = list
        installed = Set(list.map(\.file).filter { FileManager.default.fileExists(atPath: PluginHost.folder.appendingPathComponent($0).path) })
    }

    /// Shows the script and asks before it is installed: it will run commands on this Mac.
    @MainActor private func confirm(_ e: Entry, source: String) -> Bool {
        let alert = NSAlert()
        alert.messageText = "Install \(e.name)?"
        alert.informativeText = "This script will run on your Mac, on the schedule in its file name (\(e.file)), and can do anything you can. This is the whole script:"
        let text = NSTextView(frame: NSRect(x: 0, y: 0, width: 480, height: 220))
        text.string = source
        text.isEditable = false
        text.font = .monospacedSystemFont(ofSize: 11, weight: .regular)
        let scroll = NSScrollView(frame: text.frame)
        scroll.documentView = text
        scroll.hasVerticalScroller = true
        alert.accessoryView = scroll
        alert.addButton(withTitle: "Install")
        alert.addButton(withTitle: "Cancel")
        return alert.runModal() == .alertFirstButtonReturn
    }

    private func install(_ e: Entry) async {
        guard entitlements.canUse(.pluginGallery),
              PluginPinning.isSafeFileName(e.file),
              let url = URL(string: Self.base + e.file),
              let (data, r) = try? await URLSession.shared.data(from: url), (r as? HTTPURLResponse)?.statusCode == 200, data.count < 200_000
        else { status = "Couldn't install \(e.name)."; return }
        // The signed index lists this file's hash; anything else, including a file changed since, is refused.
        guard PluginPinning.fileMatches(data, sha256: e.sha256) else { status = "\(e.name) doesn't match the gallery's signed copy, so it wasn't installed."; return }
        guard confirm(e, source: String(decoding: data.prefix(20_000), as: UTF8.self)) else { return }
        let dest = PluginHost.folder.appendingPathComponent(e.file)
        try? FileManager.default.createDirectory(at: PluginHost.folder, withIntermediateDirectories: true)
        do {
            try data.write(to: dest)
            try FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: dest.path)
            installed.insert(e.file)
            PluginHost.shared.reload()
        } catch { status = error.localizedDescription }
    }
}
