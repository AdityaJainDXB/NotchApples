//
//  FeatureHub.swift
//  Notch Apple
//
//  Wires the 1.14 features into the closed notch and runs their light
//  background checks:
//   • registers each feature's "live activity" (timer, recording, download…)
//     with LiveActivityCenter, in priority order;
//   • a 30-second heartbeat for meeting reminders, rain alerts, accessory
//     battery and the mic / camera indicator;
//   • the notchapple:// URL scheme, so Apple Shortcuts (and anything else)
//     can drive the notch.
//
//  Small shared helpers live here too: notifications, paste-into-front-app
//  and media keys.
//

import AppKit
import SwiftUI
import UserNotifications

@MainActor
enum FeatureHub {
    private static var heartbeat: Timer?

    static func start() {
        let center = LiveActivityCenter.shared
        let settings = SettingsManager.shared
        ThermalWatcher.shared.start()
        center.providers = [
            // First, so nothing outranks it: the eye or red hand shown while a paired iPhone watches or controls this Mac.
            { RemoteViewHub.shared.liveActivity },
            { ScreenRecorder.shared.liveActivity },
            { VoiceNotesModel.shared.liveActivity },
            { settings.meetingAlert && Entitlements.shared.canUse(.meetingAlert) ? MeetingWatcher.shared.liveActivity : nil },
            { EventCountdown.shared.liveActivity },
            { settings.timerEnabled ? CountdownTimer.shared.liveActivity : nil },
            { settings.downloadProgress && Entitlements.shared.canUse(.downloadProgress) ? DownloadWatcher.shared.liveActivity : nil },
            { settings.musicActivity && settings.nowPlayingEnabled ? NowPlayingMonitor.shared.liveActivity : nil },
            { settings.devicesEnabled && settings.privacyIndicator ? PrivacyMonitor.shared.liveActivity : nil },
            { ThermalWatcher.shared.liveActivity },
            { (settings.sportsEnabled || settings.liveEnabled) ? ScoresModel.shared.liveActivity : nil },
            { settings.f1Enabled ? F1Model.shared.liveActivity : nil },
            { settings.tennisEnabled ? TennisModel.shared.liveActivity : nil },
            { settings.sportsEnabled ? (SportsModel.shared.liveActivity ?? MoreTeams.shared.rotatingActivity) : nil },
            { MicMute.shared.liveActivity },
            { ExternalActivities.shared.liveActivity },
            { settings.liveEnabled ? FlightWatcher.shared.liveActivity : nil },
            { settings.marketsEnabled ? MarketsModel.shared.liveActivity : nil },
            { settings.toolsEnabled && settings.keepAwakeActivity ? KeepAwake.shared.liveActivity : nil },
            { settings.bambuEnabled ? BambuManager.shared.liveActivity : nil },
            { settings.toolsEnabled ? ClosedLidAwake.shared.liveActivity : nil },
        ]
        DownloadWatcher.shared.setEnabled(settings.downloadProgress && Entitlements.shared.canUse(.downloadProgress))
        registerURLScheme()
        ExternalActivities.shared.start()
        Power.start()
        heartbeat = Power.timer(30) { beat() }
        Power.onChange.append {
            heartbeat?.invalidate()
            heartbeat = Power.timer(30) { beat() }
            // Stop the pollers while idle; the next heartbeat restarts what's needed.
            if Power.isIdle {
                PrivacyMonitor.shared.setRunning(false)
                NotificationMirror.shared.setRunning(false)
                pauseMessenger()
            } else {
                resumeMessenger()
                beat()
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { beat() }
    }

    /// Cheap periodic checks; anything slow runs off the main thread inside each feature.
    private static func beat() {
        let s = SettingsManager.shared
        if s.meetingAlert && s.todayEnabled && Entitlements.shared.canUse(.meetingAlert) { MeetingWatcher.shared.check() }
        EventCountdown.shared.check()
        Insights.shared.pingIfDue()
        if s.rainAlert && s.todayEnabled && Entitlements.shared.canUse(.rainAlert) { RainWatcher.shared.checkIfDue() }
        let meeting = MeetingMode.shared.enabled
        if s.devicesEnabled {
            PrivacyMonitor.shared.setRunning(s.privacyIndicator || meeting)
            if s.accessoryBatteryAlert { DeviceBatteryModel.shared.refreshIfDue(every: 600) }
        } else {
            PrivacyMonitor.shared.setRunning(meeting)
        }
        MeetingMode.shared.refresh()
        NotificationMirror.shared.setRunning(s.alertsEnabled)
        if s.sportsEnabled || s.liveEnabled { ScoresModel.shared.refreshIfDue() }
        if s.f1Enabled { F1Model.shared.refreshIfDue() }
        if s.tennisEnabled { TennisModel.shared.refreshIfDue() }
        WallpaperEngine.shared.apply()         // stops if Pro lapses
        KlickEngine.shared.apply()             // follows the switch and the license (stops if Pro lapses)
        KlickEngine.shared.refreshPermission()
        SideLyrics.shared.apply()
        if s.sportsEnabled { SportsModel.shared.refreshIfDue(); MoreTeams.shared.refreshIfDue() }
        if s.liveEnabled { FlightWatcher.shared.refreshIfDue() }
        if s.marketsEnabled { MarketsModel.shared.refreshIfDue() }
        AIAutomations.shared.checkDue()
        Profiles.shared.evaluate()
        NotesCloudSync.shared.syncNow()
        if s.shelfEnabled { FileShelfStore.shared.pruneExpired() }
        DownloadWatcher.shared.setEnabled(s.downloadProgress && Entitlements.shared.canUse(.downloadProgress))
        LiveActivityCenter.shared.recompute()
    }

    // MARK: Messenger while idle

    /// Nearby discovery keeps Wi-Fi/Bluetooth busy and a room keeps a live connection, so both
    /// pause while the displays sleep (nobody can read messages then) and come back on wake.
    private static var messengerPaused = false

    private static func pauseMessenger() {
        guard !messengerPaused else { return }
        messengerPaused = true
        LocalP2PManager.shared.stop()
        if WebP2PManager.shared.room != nil { WebP2PManager.shared.leave(remember: true) }
    }

    private static func resumeMessenger() {
        guard messengerPaused else { return }
        messengerPaused = false
        let s = SettingsManager.shared
        guard s.messengerEnabled else { return }
        if s.messengerLocalDiscovery { LocalP2PManager.shared.start() }
        if let room = UserDefaults.standard.string(forKey: "messenger.activeRoom") { WebP2PManager.shared.join(room) }
    }

    // MARK: notchapple:// URL scheme

    private static func registerURLScheme() {
        NSAppleEventManager.shared().setEventHandler(URLHandler.shared, andSelector: #selector(URLHandler.handle(_:reply:)),
                                                     forEventClass: AEEventClass(kInternetEventClass), andEventID: AEEventID(kAEGetURL))
    }

    /// notchapple://open/<tab>, toggle, close, hide, show, timer?minutes=5, stopwatch, focus/start, focus/stop,
    /// keepawake?minutes=30, keepawake/off, snippet?name=…, record, screenshot, activate?key=…,
    /// activity?id=…&title=…&text=…&symbol=…&progress=…&color=…&seconds=… and activity/end?id=… (Ultimate),
    /// ask?q=…, palette, grab, ruler, markup, note?text=…, todo?text=…, theme?name=… (Ultimate scripting)
    static func handle(_ url: URL) {
        guard url.scheme == "notchapple" else { return }
        let parts = ([url.host ?? ""] + url.pathComponents.filter { $0 != "/" }).filter { !$0.isEmpty }
        // Links can come from any app or script, so repeated keys keep the first value instead of crashing.
        let query = Dictionary((URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? [])
            .map { ($0.name, $0.value ?? "") }, uniquingKeysWith: { first, _ in first })
        let delegate = AppDelegate.current
        switch parts.first ?? "" {
        case "open":
            let name = parts.dropFirst().first?.lowercased() ?? ""
            let tab = Module.allCases.first { $0.rawValue.lowercased() == name || $0.title.lowercased() == name }
            if let tab, tab.isTab { AppDelegate.showNotch(tab: tab) } else { delegate?.notch?.expand() }
        case "flight":
            // notchapple://flight launches the Plane game; notchapple://flight/pause pauses or resumes it.
            guard SettingsManager.shared.gamesEnabled else { break }
            if parts.dropFirst().first == "pause" { PlaneGameControl.togglePause() } else { PlaneGameControl.launch() }
        case "toggle": delegate?.toggleNotch()
        case "close": delegate?.notch?.closeNotch()
        case "hide": delegate?.notch?.setInvisible(true)
        case "show": delegate?.notch?.setInvisible(false)
        case "timer":
            // Links come from any app or web page: a value that is not a sensible number of minutes must never reach the timer.
            let asked = Double(query["minutes"] ?? "") ?? 5
            let minutes = asked.isFinite ? min(max(asked, 1.0 / 60), 1440) : 5
            if parts.dropFirst().first == "stop" { CountdownTimer.shared.resetTimer() }
            else { CountdownTimer.shared.startTimer(seconds: minutes * 60) }
        case "stopwatch":
            parts.dropFirst().first == "stop" ? CountdownTimer.shared.pauseStopwatch() : CountdownTimer.shared.startStopwatch()
        case "focus":
            // From a Shortcuts Focus automation: notchapple://focus?on=1&profile=Work (with on= or profile=).
            // Without them, notchapple://focus/start and focus/stop drive the focus timer.
            if query["on"] != nil || query["profile"] != nil {
                FocusBridge.handle(query)
            } else {
                parts.dropFirst().first == "stop" ? FocusTimer.shared.pause() : FocusTimer.shared.start()
            }
        case "keepawake":
            if parts.dropFirst().first == "off" { KeepAwake.shared.stop() }
            else { KeepAwake.shared.start(minutes: query["minutes"].flatMap(Int.init).map { min(max($0, 1), 1440) }) }   // (an overflowing value used to trap)
        case "snippet":
            if let name = query["name"], let s = SnippetStore.shared.items.first(where: { $0.title.caseInsensitiveCompare(name) == .orderedSame }),
               URLHandler.confirm("Paste the snippet \u{201C}\(s.title)\u{201D}?", detail: "A link or app asked Notch Apple to paste this snippet into the front app.") {
                PasteHelper.paste(snippet: s.text)
            }
        case "activate":
            // notchapple://activate?key=NTCH-…: fills in Settings → License; the user presses Unlock.
            if let key = query["key"], LicenseKey.looksLikeKey(key) {
                Entitlements.shared.pendingKey = key
                AppDelegate.openSettingsWindow(tab: .license)
            }
        case "profile":
            // notchapple://profile?name=Work (or name=auto), Pro
            if Entitlements.shared.canUse(.profiles), let name = query["name"] {
                let store = Profiles.shared
                store.manual = name.lowercased() == "auto" ? "auto" : (store.profiles.first { $0.name.caseInsensitiveCompare(name) == .orderedSame }?.id.uuidString ?? store.manual)
            }
        // Scripting (Ultimate): see scripts/notch.
        case "ask", "palette", "grab", "ruler", "markup", "note", "todo", "theme", "mic", "dnd":
            guard Entitlements.shared.canUse(.scripting) else {
                Notifier.post(title: "Scripting needs Ultimate", body: Feature.scripting.benefit); return
            }
            switch parts.first ?? "" {
            case "ask":
                AppDelegate.showNotch(tab: .claude)
                // A link can come from any web page, and a question spends your AI allowance and can read the clipboard (/summarize).
                if let q = query["q"], !q.isEmpty,
                   URLHandler.confirm("Send this to your AI provider?", detail: "A link or app asked Notch Apple to send: \(q.prefix(1500))") { ClaudeChatModel.shared.send(q) }
            case "palette": CommandPalette.toggle()
            case "grab":
                // Reads text off the screen: a link must not do that unasked.
                if URLHandler.confirm("Grab text from the screen?", detail: "A link or app asked Notch Apple to do this.") { TextGrab.shared.grab {} }
            case "mic":
                // Muting is harmless; turning the microphone back on asks first.
                if !MicMute.shared.isMuted || URLHandler.confirm("Turn the microphone back on?", detail: "A link or app asked Notch Apple to do this.") { MicMute.shared.toggle() }
            case "dnd": DNDToggle.toggle()
            case "ruler": ScreenRuler.show()
            case "markup":
                if URLHandler.confirm("Capture the screen to mark it up?", detail: "A link or app asked Notch Apple to do this.") { ScreenMarkup.captureAndMarkUp() }
            // Notes and to-dos stay unconfirmed (they are what scripts use them for), but one link cannot add a wall of text that syncs.
            case "note": if let t = query["text"] { NotesStore.shared.add(String(t.prefix(500))) }
            case "todo": if let t = query["text"] { TodoStore.shared.add(String(t.prefix(500))) }
            case "theme":
                if let id = query["id"].flatMap(ThemeID.init(rawValue:)) ?? ThemeID.allCases.first(where: { AppTheme.theme(for: $0).name.lowercased() == query["name"]?.lowercased() }),
                   !id.isPro || Entitlements.shared.canUse(.proThemes) { ThemeManager.shared.setTheme(id) }
            default: break
            }
        case "activity":
            // Live Activities API (Ultimate): notchapple://activity?id=…&text=…, notchapple://activity/end?id=…
            ExternalActivities.shared.handle(query, end: parts.dropFirst().first == "end")
        case "claude-code": ClaudeCodeStatus.shared.handle(query["status"])
        case "record":
            if URLHandler.confirm("Start or stop a screen recording?", detail: "A link or app asked Notch Apple to do this.") { ScreenRecorder.shared.toggle() }
        case "screenshot":
            if URLHandler.confirm("Take a screenshot?", detail: "A link or app asked Notch Apple to do this.") { ScreenCaptureActions.shared.takeScreenshot() }
        default: delegate?.toggleNotch()
        }
    }
}

final class URLHandler: NSObject {
    static let shared = URLHandler()

    /// Links can come from any web page, so actions that capture the screen or type into another app ask first.
    @MainActor static func confirm(_ question: String, detail: String) -> Bool {
        let alert = NSAlert()
        alert.messageText = question
        alert.informativeText = detail
        // Cancel is the first button, so it is the one Return picks: a page can't get an action through by a stray key press.
        alert.addButton(withTitle: "Cancel")
        alert.addButton(withTitle: "Allow")
        NSApp.activate(ignoringOtherApps: true)
        return alert.runModal() == .alertSecondButtonReturn
    }
    @objc func handle(_ event: NSAppleEventDescriptor, reply: NSAppleEventDescriptor) {
        guard let string = event.paramDescriptor(forKeyword: keyDirectObject)?.stringValue, let url = URL(string: string) else { return }
        DispatchQueue.main.async { MainActor.assumeIsolated { FeatureHub.handle(url) } }
    }
}

// MARK: - Power

/// Battery-friendly scheduling. Everything that polls asks here first: nothing polls while the
/// displays are asleep or the user is switched out, and intervals double in Low Power Mode.
@MainActor
enum Power {
    private(set) static var isIdle = false
    private static var observers: [NSObjectProtocol] = []
    /// Called whenever idle / Low Power Mode changes, so pollers can re-tune.
    static var onChange: [() -> Void] = []

    static var lowPower: Bool { ProcessInfo.processInfo.isLowPowerModeEnabled }

    /// `base` seconds, doubled in Low Power Mode.
    static func interval(_ base: TimeInterval) -> TimeInterval { lowPower ? base * 2 : base }

    /// A repeating timer on the main run loop with generous tolerance, so macOS can batch wake-ups.
    static func timer(_ base: TimeInterval, _ block: @escaping () -> Void) -> Timer {
        let t = Timer(timeInterval: interval(base), repeats: true) { _ in MainActor.assumeIsolated { if !isIdle { block() } } }
        t.tolerance = interval(base) * 0.3
        RunLoop.main.add(t, forMode: .common)
        return t
    }

    static func start() {
        guard observers.isEmpty else { return }
        let ws = NSWorkspace.shared.notificationCenter
        let set: (Bool) -> (Notification) -> Void = { idle in { _ in
            MainActor.assumeIsolated {
                guard isIdle != idle else { return }
                isIdle = idle
                onChange.forEach { $0() }
            }
        } }
        for (name, idle) in [(NSWorkspace.screensDidSleepNotification, true), (NSWorkspace.willSleepNotification, true),
                             (NSWorkspace.sessionDidResignActiveNotification, true),
                             (NSWorkspace.screensDidWakeNotification, false), (NSWorkspace.didWakeNotification, false),
                             (NSWorkspace.sessionDidBecomeActiveNotification, false)] {
            observers.append(ws.addObserver(forName: name, object: nil, queue: .main, using: set(idle)))
        }
        observers.append(NotificationCenter.default.addObserver(forName: .NSProcessInfoPowerStateDidChange, object: nil, queue: .main) { _ in
            MainActor.assumeIsolated { onChange.forEach { $0() } }
        })
    }
}

// MARK: - Helpers

enum Notifier {
    static func post(title: String, body: String) {
        let center = UNUserNotificationCenter.current()
        center.getNotificationSettings { settings in
            let send = {
                let content = UNMutableNotificationContent()
                content.title = title
                content.body = body
                center.add(UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil))
            }
            if settings.authorizationStatus == .notDetermined {
                center.requestAuthorization(options: [.alert, .sound]) { ok, _ in if ok { send() } }
            } else {
                send()
            }
        }
    }
}

/// Copies text and pastes it into the app in front (the notch never takes focus from it).
@MainActor
enum PasteHelper {
    /// Pastes a snippet with its variables filled in, leaving the cursor at `{cursor}` if it has one.
    static func paste(snippet template: String) {
        let placed = SnippetCursor.place(template) { SnippetVariables.render($0) }
        paste(placed.text, cursorBack: placed.back)
    }

    /// Steps the typing cursor left in the app in front (arrow key 123).
    static func moveCursorBack(_ steps: Int, source: CGEventSource?) {
        guard steps > 0 else { return }
        // Give the app a moment to take the paste in, and clear ⌘ so ← doesn't jump to the start of the line.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            for _ in 0..<min(steps, 2000) {
                for down in [true, false] {
                    let e = CGEvent(keyboardEventSource: source, virtualKey: 123, keyDown: down)
                    e?.flags = []
                    e?.post(tap: .cghidEventTap)
                }
            }
        }
    }

    static func paste(_ text: String, cursorBack: Int = 0) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
        AppDelegate.current?.notch?.closeNotch()
        // Without Accessibility we can't send ⌘V; the text is still on the clipboard.
        guard AXIsProcessTrusted() else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            let source = CGEventSource(stateID: .combinedSessionState)
            for down in [true, false] {
                let e = CGEvent(keyboardEventSource: source, virtualKey: 9, keyDown: down)   // V
                e?.flags = .maskCommand
                e?.post(tap: .cghidEventTap)
            }
            moveCursorBack(cursorBack, source: source)
        }
    }
}

/// Play / pause / next / previous for whatever app owns the media keys (Music, Spotify, browsers…).
enum MediaControl {
    enum Key: Int32 { case playPause = 16, next = 17, previous = 18 }

    static func send(_ key: Key) {
        for down in [true, false] {
            let flags = NSEvent.ModifierFlags(rawValue: down ? 0xA00 : 0xB00)
            let data1 = Int((key.rawValue << 16) | ((down ? 0xA : 0xB) << 8))
            let event = NSEvent.otherEvent(with: .systemDefined, location: .zero, modifierFlags: flags, timestamp: 0,
                                           windowNumber: 0, context: nil, subtype: 8, data1: data1, data2: -1)
            event?.cgEvent?.post(tap: .cghidEventTap)
        }
    }
}
