//
//  NewYearAnimation.swift
//  Notch Apple
//
//  The New Year pop-up: gold drips out of the notch, counts down 3, 2, 1, bursts into fireworks and becomes the new year, then goes
//  back into the notch. The drawing is js/newyear/scene.js (WebGL), shared with the Windows app; this file only shows it in a
//  see-through, click-through window over the whole screen and decides when (NewYearLogic). Nothing is sent or loaded from anywhere.
//

import AppKit
import WebKit

@MainActor
enum NewYearAnimation {
    static let onKey = "newyear.enabled"
    private static let celebratedKey = "newyear.celebrated"
    static var isOn: Bool { UserDefaults.standard.object(forKey: onKey) as? Bool ?? true }

    private static var panel: NSPanel?
    private static var handler: DoneHandler?
    private static var midnight: Timer?
    private static var observer: NSObjectProtocol?

    private static var allowed: Bool { isOn && !SettingsManager.shared.isNotchHidden && !MeetingMode.shared.active }

    /// Waits for midnight. Called at launch, and again after sleep or a clock change, because a timer set long before can be off.
    static func schedule() {
        if observer == nil {
            observer = NotificationCenter.default.addObserver(forName: .NSSystemClockDidChange, object: nil, queue: .main) { _ in MainActor.assumeIsolated { schedule() } }
        }
        midnight?.invalidate(); midnight = nil
        guard let next = NewYearLogic.nextMidnight(after: Date(), calendar: .gregorianHere) else { return }
        // The window opens a little early, so the page is ready and the burst lands exactly on midnight.
        let fire = next.at.addingTimeInterval(-NewYearLogic.boom - 2.5)
        guard fire > Date() else { return }
        let t = Timer(fire: fire, interval: 0, repeats: false) { _ in
            MainActor.assumeIsolated {
                // After sleep the timer fires late: then the normal "first time in January" rule plays it instead.
                if abs(Date().timeIntervalSince(fire)) < 2, allowed { play(year: next.year, midnight: next.at) }
                schedule()
            }
        }
        t.tolerance = 0
        RunLoop.main.add(t, forMode: .common)
        midnight = t
    }

    /// Plays it if this year has not been celebrated yet. True when it is playing, so the normal hello waits its turn.
    static func playIfDue() -> Bool {
        if panel != nil { return true }
        guard allowed, let year = NewYearLogic.due(now: Date(), celebrated: UserDefaults.standard.integer(forKey: celebratedKey), calendar: .gregorianHere) else { return false }
        return play(year: year)
    }

    /// Settings → Notch Extras → Play it now. In the last weeks of a year it shows the coming one.
    static func playNow() {
        let c = Calendar.gregorianHere.dateComponents([.year, .month], from: Date())
        play(year: (c.year ?? 2027) + ((c.month ?? 1) >= 11 ? 1 : 0), remember: false)
    }

    @discardableResult
    private static func play(year: Int, midnight: Date? = nil, remember: Bool = true) -> Bool {
        close()
        guard let screen = NSScreen.screens.first(where: { $0.safeAreaInsets.top > 0 }) ?? NSScreen.main,
              let page = Bundle.main.url(forResource: "play", withExtension: "html", subdirectory: "newyear") else { return false }
        let notchHeight = max(screen.safeAreaInsets.top, 24)
        let notchWidth: CGFloat = (screen.auxiliaryTopLeftArea?.width).flatMap { l in (screen.auxiliaryTopRightArea?.width).map { screen.frame.width - l - $0 } } ?? 190
        let params: [String: Any] = ["year": year, "name": HelloAnimation.name, "notchWidth": notchWidth, "notchHeight": notchHeight,
                                     "boomAt": midnight.map { $0.timeIntervalSince1970 * 1000 } ?? 0]
        guard let data = try? JSONSerialization.data(withJSONObject: params), let json = String(data: data, encoding: .utf8) else { return false }

        // It counts as celebrated only when it has played to the end: while the screen sleeps the page draws nothing and never says done.
        let done = DoneHandler { if remember { UserDefaults.standard.set(year, forKey: celebratedKey) }; close() }
        let config = WKWebViewConfiguration()
        config.userContentController.addUserScript(WKUserScript(source: "window.NOTCH_NEWYEAR=\(json);", injectionTime: .atDocumentStart, forMainFrameOnly: true))
        config.userContentController.add(done, name: "newyearDone")
        let web = WKWebView(frame: NSRect(origin: .zero, size: screen.frame.size), configuration: config)
        web.setValue(false, forKey: "drawsBackground")
        web.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())

        let p = NSPanel(contentRect: screen.frame, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        p.isOpaque = false; p.backgroundColor = .clear; p.hasShadow = false; p.ignoresMouseEvents = true; p.hidesOnDeactivate = false
        p.level = .screenSaver
        // Not over a film or a game in full screen, unless the notch itself is kept there.
        p.collectionBehavior = NotchPrefs.keepInFullscreen ? [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary, .ignoresCycle] : [.canJoinAllSpaces, .stationary, .ignoresCycle]
        p.contentView = web
        p.setFrame(screen.frame, display: false)
        p.orderFrontRegardless()
        panel = p; handler = done
        // If the page never says it is done, close anyway.
        DispatchQueue.main.asyncAfter(deadline: .now() + NewYearLogic.length + 6) { if panel === p { close() } }
        return true
    }

    static func close() {
        (panel?.contentView as? WKWebView)?.configuration.userContentController.removeScriptMessageHandler(forName: "newyearDone")
        panel?.orderOut(nil)
        panel = nil; handler = nil
    }

    private final class DoneHandler: NSObject, WKScriptMessageHandler {
        let finished: @MainActor () -> Void
        init(_ finished: @escaping @MainActor () -> Void) { self.finished = finished }
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) { Task { @MainActor in finished() } }
    }
}

private extension Calendar {
    /// The year changes on 1 January of the Gregorian calendar, whatever calendar the Mac shows.
    static var gregorianHere: Calendar { var c = Calendar(identifier: .gregorian); c.timeZone = .current; return c }
}
