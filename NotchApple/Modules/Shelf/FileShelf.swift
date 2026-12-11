//
//  FileShelf.swift
//  Notch Apple
//
//  A drop zone that remembers files and folders across launches. Each item is
//  persisted as a security-scoped bookmark so the sandboxed app keeps access
//  to it without asking again. An optional "Recent screenshots" row shows the
//  newest screenshots from the folder macOS saves them to (RecentScreenshotsLogic).
//

import SwiftUI
import UniformTypeIdentifiers
import QuickLookThumbnailing

struct ShelfItem: Identifiable, Codable, Equatable {
    var id = UUID()
    var bookmark: Data
    var name: String
    /// When it was added (for Pro auto-expiry). Older items have none and never expire.
    var added: Date? = nil
    /// Pro: the folder it's grouped in.
    var folder: String? = nil

    /// Resolves the bookmark and refreshes it if macOS reports it as stale.
    func resolve() -> URL? {
        var stale = false
        guard let url = try? URL(resolvingBookmarkData: bookmark, options: [.withSecurityScope],
                                 relativeTo: nil, bookmarkDataIsStale: &stale) else { return nil }
        if stale { FileShelfStore.shared.refresh(self, url: url) }
        return url
    }
}

final class FileShelfStore: ObservableObject {
    static let shared = FileShelfStore()
    private let key = "shelf.items"

    @Published private(set) var items: [ShelfItem] = []

    var isShelfAvailable: Bool { SettingsManager.shared.shelfEnabled }

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let saved = try? JSONDecoder().decode([ShelfItem].self, from: data) {
            items = saved
        }
    }

    func add(_ url: URL) {
        // Dropped URLs are already accessible; create a bookmark that survives relaunch.
        let access = url.startAccessingSecurityScopedResource()
        defer { if access { url.stopAccessingSecurityScopedResource() } }
        guard let data = try? url.bookmarkData(options: [.withSecurityScope],
                                               includingResourceValuesForKeys: nil, relativeTo: nil),
              !items.contains(where: { $0.name == url.lastPathComponent && $0.resolve() == url })
        else { return }
        items.append(ShelfItem(bookmark: data, name: url.lastPathComponent, added: .now, folder: currentFolder))
        save()
    }

    // MARK: Pro: folders, expiry, sharing

    /// The folder new files go into (the one being viewed).
    @Published var currentFolder: String?
    var folders: [String] { Array(Set(items.compactMap(\.folder))).sorted() }
    func visible(in folder: String?) -> [ShelfItem] { folder == nil ? items : items.filter { $0.folder == folder } }

    func move(_ item: ShelfItem, to folder: String?) {
        guard let i = items.firstIndex(of: item) else { return }
        items[i].folder = folder
        save()
    }

    /// Removes items older than Settings → Shelf → Keep for (0 = forever). Called on open and by the heartbeat.
    @MainActor func pruneExpired() {
        let days = UserDefaults.standard.integer(forKey: "shelf.expiryDays")
        guard days > 0, Entitlements.shared.canUse(.shelfPlus) else { return }
        let cutoff = Date.now.addingTimeInterval(-Double(days) * 86_400)
        let before = items.count
        items.removeAll { ($0.added ?? .distantFuture) < cutoff }
        if items.count != before { save() }
    }

    @MainActor func remove(_ item: ShelfItem) {
        let before = items
        items.removeAll { $0.id == item.id }
        save()
        UndoCenter.shared.offer("Removed from Shelf") { [weak self] in self?.items = before; self?.save() }
    }

    @MainActor func removeAll() {
        let before = items
        items.removeAll(); save()
        UndoCenter.shared.offer("Shelf cleared") { [weak self] in self?.items = before; self?.save() }
    }

    fileprivate func refresh(_ item: ShelfItem, url: URL) {
        guard let idx = items.firstIndex(of: item),
              let data = try? url.bookmarkData(options: [.withSecurityScope], includingResourceValuesForKeys: nil, relativeTo: nil)
        else { return }
        items[idx].bookmark = data
        save()
    }

    /// Runs `body` with security-scoped access to the item's URL.
    func withAccess(_ item: ShelfItem, _ body: (URL) -> Void) {
        guard let url = item.resolve() else { return }
        let ok = url.startAccessingSecurityScopedResource()
        body(url)
        // Keep access briefly so the receiving app (Finder, Quick Look) can open it.
        if ok { DispatchQueue.main.asyncAfter(deadline: .now() + 30) { url.stopAccessingSecurityScopedResource() } }
    }

    private func save() {
        if let data = try? JSONEncoder().encode(items) { UserDefaults.standard.set(data, forKey: key) }
    }
}

struct FileShelfView: View {
    @StateObject private var store = FileShelfStore.shared
    @ObservedObject private var entitlements = Entitlements.shared
    @State private var targeted = false
    @State private var newFolder = ""
    @AppStorage("shelf.expiryDays") private var expiryDays = 0
    private var shown: [ShelfItem] { entitlements.canUse(.shelfPlus) ? store.visible(in: store.currentFolder) : store.items }

    @AppStorage("shelf.page") private var page = "files"
    // Off until turned on: reading the screenshot folder (usually the Desktop) makes macOS ask for folder access.
    @AppStorage("shelf.recentScreenshots") private var showScreenshots = false
    @StateObject private var screenshots = RecentScreenshotsModel.shared

    var body: some View {
        VStack(spacing: 8) {
            Picker("", selection: $page) {
                Text("Files").tag("files")
                Text("Links").tag("links")
            }
            .pickerStyle(.segmented).labelsHidden().frame(width: 200)
            if page == "links" { GlassCard { LinksShelfView() } } else { files }
        }
    }

    private var files: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("File shelf").sectionTitle()
                Text("Drag files onto the notch to keep them here").font(.system(size: 11)).foregroundStyle(Theme.textSecondary)
                Spacer()
                if !store.items.isEmpty && entitlements.canUse(.shelfPlus) {
                    ShareButton(urls: shown.compactMap { $0.resolve() })
                }
                if !store.items.isEmpty {
                    Button { airDropAll() } label: { Label("AirDrop", systemImage: "airplayaudio") }
                        .buttonStyle(PurpleButtonStyle(prominent: false))
                        .help("Send everything on the shelf with AirDrop")
                    HoldToConfirmButton(hint: "Press and hold to clear the whole shelf. You can undo it afterwards.") { withAnimation { store.removeAll() } } label: {
                        Label("Hold to clear", systemImage: "trash")
                    }
                }
                IconButton(systemImage: "camera.viewfinder",
                           help: showScreenshots ? "Hide recent screenshots" : "Show your recent screenshots here") {
                    showScreenshots.toggle()
                }
                .accessibilityLabel(showScreenshots ? "Hide recent screenshots" : "Show recent screenshots")
                // Keyboard/pointer alternative to drag and drop (HIG › Drag and drop).
                Button { addViaPanel() } label: { Label("Add files…", systemImage: "plus") }
                    .buttonStyle(PurpleButtonStyle())
            }

            if showScreenshots { recentScreenshots }

            if entitlements.canUse(.shelfPlus) {
                HStack(spacing: 4) {
                    folderChip(nil, "All")
                    ForEach(store.folders, id: \.self) { folderChip($0, $0) }
                    TextField("New folder", text: $newFolder).textFieldStyle(.roundedBorder).font(.system(size: 11)).frame(width: 110)
                        .onSubmit { if !newFolder.isEmpty { store.currentFolder = newFolder; newFolder = "" } }
                    Spacer()
                    Picker("", selection: $expiryDays) {
                        Text("Keep forever").tag(0); Text("Keep 1 day").tag(1); Text("Keep 7 days").tag(7); Text("Keep 30 days").tag(30)
                    }.labelsHidden().fixedSize().font(.system(size: 11))
                    .onChange(of: expiryDays) { _, _ in store.pruneExpired() }
                }
            }
            ZStack {
                if shown.isEmpty {
                    MagneticDropZone(icon: "tray.and.arrow.down.fill", idle: "Drop files or folders here", over: "Let go to add them",
                                     subtitle: "or click to browse", isOver: targeted, onBrowse: addViaPanel)
                } else {
                    RoundedRectangle(cornerRadius: Theme.corner, style: .continuous)
                        .strokeBorder(targeted ? Theme.accentBright : Color.white.opacity(0.18),
                                      style: StrokeStyle(lineWidth: targeted ? 2 : 1.2, dash: [6, 5]))
                        .background(RoundedRectangle(cornerRadius: Theme.corner).fill(targeted ? Theme.accent.opacity(0.15) : .clear))
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(shown) { ShelfTile(item: $0) }
                        }
                        .padding(12)
                    }
                }
            }
            .animation(Theme.spring, value: targeted)
            .magneticDrop(of: [.fileURL], label: "", isTargeted: $targeted) { providers in
                for provider in providers {
                    _ = provider.loadObject(ofClass: URL.self) { url, _ in
                        if let url { DispatchQueue.main.async { withAnimation(Theme.spring) { store.add(url) } } }
                    }
                }
                return true
            }
        }
    }

    private var recentScreenshots: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Recent screenshots").font(.system(size: 11, weight: .semibold)).foregroundStyle(Theme.textSecondary)
            if let problem = screenshots.problem {
                Text(problem).font(.system(size: 11)).foregroundStyle(.orange).fixedSize(horizontal: false, vertical: true)
            } else if screenshots.files.isEmpty {
                Text("No screenshots yet. Press ⌘⇧4 and they show up here.").font(.system(size: 11)).foregroundStyle(Theme.textSecondary)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) { ForEach(screenshots.files) { ScreenshotTile(file: $0) } }
                }
            }
        }
        .onAppear { screenshots.start() }
        .onDisappear { screenshots.stop() }
    }

    private func folderChip(_ folder: String?, _ title: String) -> some View {
        Button(title) { store.currentFolder = folder }
            .buttonStyle(MetalPlainStyle()).font(.system(size: 11, weight: .semibold)).foregroundStyle(.white)
            .padding(.horizontal, 8).padding(.vertical, 3)
            .background(Capsule().fill(store.currentFolder == folder ? Theme.accent : Theme.surface))
    }

    private func airDropAll() {
        let urls = store.items.compactMap { $0.resolve() }
        AirDropSender.shared.send(urls)
    }

    private func addViaPanel() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = true
        NSApp.activate(ignoringOtherApps: true)
        if panel.runModal() == .OK { withAnimation(Theme.spring) { panel.urls.forEach(store.add) } }
    }
}

/// The newest screenshots in the folder macOS saves them to, watched while the row is on screen.
@MainActor
final class RecentScreenshotsModel: ObservableObject {
    static let shared = RecentScreenshotsModel()

    @Published private(set) var files: [ScreenshotFile] = []
    @Published private(set) var problem: String?
    private var source: DispatchSourceFileSystemObject?

    func start() {
        guard source == nil else { return }
        let fd = open(Self.folder().path, O_EVTONLY)
        if fd >= 0 {
            let watcher = DispatchSource.makeFileSystemObjectSource(fileDescriptor: fd, eventMask: .write, queue: .main)
            watcher.setEventHandler { [weak self] in Task { @MainActor in self?.refresh() } }
            watcher.setCancelHandler { close(fd) }
            watcher.resume()
            source = watcher
        }
        refresh()
    }

    func stop() {
        source?.cancel()
        source = nil
    }

    func refresh() {
        Task.detached {
            let folder = Self.folder()
            let found: [ScreenshotFile]?
            do { found = RecentScreenshotsLogic.recent(try Self.scan(folder)) } catch { found = nil }
            await MainActor.run {
                if let found {
                    self.files = found
                    self.problem = nil
                } else {
                    self.files = []
                    self.problem = "Notch Apple can't read \((folder.path as NSString).abbreviatingWithTildeInPath). Allow it in System Settings › Privacy & Security › Files and Folders."
                }
            }
        }
    }

    nonisolated private static func folder() -> URL {
        let fm = FileManager.default
        return RecentScreenshotsLogic.folder(location: UserDefaults(suiteName: "com.apple.screencapture")?.string(forKey: "location"),
                                             home: fm.homeDirectoryForCurrentUser) { url in
            var isDir: ObjCBool = false
            return fm.fileExists(atPath: url.path, isDirectory: &isDir) && isDir.boolValue
        }
    }

    nonisolated private static func scan(_ folder: URL) throws -> [ScreenshotFile] {
        try FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: [.creationDateKey], options: [.skipsHiddenFiles])
            .filter { RecentScreenshotsLogic.imageExtensions.contains($0.pathExtension.lowercased()) }
            .map { url in
                let created = (try? url.resourceValues(forKeys: [.creationDateKey]))?.creationDate ?? .distantPast
                let tagged = getxattr(url.path, RecentScreenshotsLogic.screenCaptureAttribute, nil, 0, 0, 0) >= 0
                return ScreenshotFile(url: url, created: created, isScreenCapture: tagged)
            }
    }
}

private struct ScreenshotTile: View {
    let file: ScreenshotFile
    @State private var thumbnail: NSImage?

    var body: some View {
        VStack(spacing: 4) {
            Group {
                if let thumbnail { Image(nsImage: thumbnail).resizable().scaledToFit() }
                else { Image(systemName: "photo").font(.system(size: 22)).foregroundStyle(Theme.accent) }
            }
            .frame(width: 64, height: 44)
            Text(file.created.formatted(date: .omitted, time: .shortened)).font(.system(size: 10)).foregroundStyle(Theme.textSecondary).lineLimit(1)
        }
        .padding(4)
        .background(Color.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 8))
        .onTapGesture(count: 2) { NSWorkspace.shared.open(file.url) }
        .onDrag { NSItemProvider(contentsOf: file.url) ?? NSItemProvider() }
        .contextMenu {
            Button("Open") { NSWorkspace.shared.open(file.url) }
            Button("Reveal in Finder") { NSWorkspace.shared.activateFileViewerSelecting([file.url]) }
            Button("Keep on the Shelf") { withAnimation { FileShelfStore.shared.add(file.url) } }
        }
        .help("\(file.url.lastPathComponent)\nDouble-click to open · drag into any app · right-click for more")
        .accessibilityLabel("Screenshot \(file.url.lastPathComponent)")
        .task {
            let req = QLThumbnailGenerator.Request(fileAt: file.url, size: CGSize(width: 64, height: 44), scale: 2, representationTypes: .thumbnail)
            thumbnail = (try? await QLThumbnailGenerator.shared.generateBestRepresentation(for: req))?.nsImage ?? NSWorkspace.shared.icon(forFile: file.url.path)
        }
    }
}

private struct ShelfTile: View {
    let item: ShelfItem
    @EnvironmentObject private var notchState: NotchState
    @State private var thumbnail: NSImage?

    var body: some View {
        VStack(spacing: 6) {
            Group {
                if let thumbnail { Image(nsImage: thumbnail).resizable().scaledToFit() }
                else { Image(systemName: "doc.fill").font(.system(size: 30)).foregroundStyle(Theme.accent) }
            }
            .frame(width: 64, height: 64)
            Text(item.name).font(.system(size: 11)).foregroundStyle(.white).lineLimit(1).frame(width: 84)
        }
        .padding(6)
        .background(Color.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
        .onTapGesture(count: 2) { FileShelfStore.shared.withAccess(item) { NSWorkspace.shared.open($0) } }
        // Drag back out of the shelf into Finder / Mail / etc.
        .onDrag { NSItemProvider(contentsOf: item.resolve()) ?? NSItemProvider() }
        .contextMenu {
            Button("Open") { FileShelfStore.shared.withAccess(item) { NSWorkspace.shared.open($0) } }
            Button("Reveal in Finder") { FileShelfStore.shared.withAccess(item) { NSWorkspace.shared.activateFileViewerSelecting([$0]) } }
            Menu("Copy as") {
                Button("Path") { if let u = item.resolve() { ShelfCopy.put(u.path) } }
                Button("Path with ~") { if let u = item.resolve() { ShelfCopy.put((u.path as NSString).abbreviatingWithTildeInPath) } }
                Button("Markdown link") { if let u = item.resolve() { ShelfCopy.put("[\(u.lastPathComponent)](\(u.absoluteString))") } }
                Button("File URL") { if let u = item.resolve() { ShelfCopy.put(u.absoluteString) } }
                Button("Base64 data (small files)") { FileShelfStore.shared.withAccess(item) { ShelfCopy.base64($0) } }
            }
            if SettingsManager.shared.convertEnabled {
                Button("Convert…") {
                    if let url = item.resolve() { PremiumRegistry.convertAdd?([url]); notchState.selected = .convert }
                }
            }
            if Entitlements.shared.canUse(.shelfPlus) {
                Menu("Move to folder") {
                    Button("No folder") { FileShelfStore.shared.move(item, to: nil) }
                    ForEach(FileShelfStore.shared.folders, id: \.self) { f in Button(f) { FileShelfStore.shared.move(item, to: f) } }
                }
            }
            Divider()
            Button("Remove from Shelf", role: .destructive) { withAnimation { FileShelfStore.shared.remove(item) } }
        }
        .help("Double-click to open · drag out to use · right-click for more")
        .task { await loadThumbnail() }
    }


    private func loadThumbnail() async {
        guard let url = item.resolve() else { return }
        let ok = url.startAccessingSecurityScopedResource()
        defer { if ok { url.stopAccessingSecurityScopedResource() } }
        let req = QLThumbnailGenerator.Request(fileAt: url, size: CGSize(width: 64, height: 64),
                                               scale: 2, representationTypes: .thumbnail)
        if let rep = try? await QLThumbnailGenerator.shared.generateBestRepresentation(for: req) {
            thumbnail = rep.nsImage
        } else {
            thumbnail = NSWorkspace.shared.icon(forFile: url.path)
        }
    }
}

/// Share sheet (Mail, Messages, AirDrop, Notes…) for the shelf's files.
private struct ShareButton: NSViewRepresentable {
    let urls: [URL]
    func makeNSView(context: Context) -> NSButton {
        let b = NSButton(image: NSImage(systemSymbolName: "square.and.arrow.up", accessibilityDescription: "Share")!, target: context.coordinator, action: #selector(Coordinator.share(_:)))
        b.bezelStyle = .texturedRounded
        b.toolTip = "Share these files"
        return b
    }
    func updateNSView(_ v: NSButton, context: Context) { context.coordinator.urls = urls }
    func makeCoordinator() -> Coordinator { Coordinator(urls: urls) }
    final class Coordinator: NSObject {
        var urls: [URL]
        init(urls: [URL]) { self.urls = urls }
        @objc func share(_ sender: NSButton) {
            NSSharingServicePicker(items: urls).show(relativeTo: sender.bounds, of: sender, preferredEdge: .minY)
        }
    }
}

/// "Copy as" for files on the shelf: the text versions developers and writers keep needing.
@MainActor
enum ShelfCopy {
    static func put(_ text: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
    }
    /// A data: URL with the file's type, for files up to 2 MB (bigger ones would only freeze whatever you paste into).
    static func base64(_ url: URL) {
        guard let size = try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize, size <= 2_000_000, let data = try? Data(contentsOf: url) else { NSSound.beep(); return }
        let mime = UTType(filenameExtension: url.pathExtension)?.preferredMIMEType ?? "application/octet-stream"
        put("data:\(mime);base64,\(data.base64EncodedString())")
    }
}
