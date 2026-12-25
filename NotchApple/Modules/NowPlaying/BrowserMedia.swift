//
//  BrowserMedia.swift
//  Notch Apple
//
//  Pro: control video and audio playing in Safari, Chrome, Arc, Brave or Edge
//  (YouTube, Netflix, podcasts on the web…): speed from 0.5× to 3×, skip
//  10 seconds and play/pause. It runs a tiny script in the front tab through
//  the browser's own AppleScript support, which needs two one-time switches:
//   • Safari: Settings → Advanced → Show features for web developers, then
//     Develop → Allow JavaScript from Apple Events.
//   • Chrome/Arc/Brave/Edge: View → Developer → Allow JavaScript from Apple Events.
//  plus macOS asking once to let Notch Apple control that browser.
//  Apps without scripting (Apple Podcasts, Spotify) can't change speed.
//

import AppKit
import SwiftUI

@MainActor
enum BrowserMedia {
    static let speeds: [Double] = [0.5, 0.75, 1, 1.25, 1.5, 1.75, 2, 2.5, 3]

    /// The browser to talk to: the front app if it's a supported browser, otherwise the first one running.
    private static var browser: (name: String, safari: Bool)? {
        let supported = ["com.apple.Safari": ("Safari", true), "com.google.Chrome": ("Google Chrome", false),
                         "company.thebrowser.Browser": ("Arc", false), "com.brave.Browser": ("Brave Browser", false),
                         "com.microsoft.edgemac": ("Microsoft Edge", false)]
        if let id = NSWorkspace.shared.frontmostApplication?.bundleIdentifier, let b = supported[id] { return (b.0, b.1) }
        for app in NSWorkspace.shared.runningApplications { if let id = app.bundleIdentifier, let b = supported[id] { return (b.0, b.1) } }
        return nil
    }

    /// Finds the player as `m`: also inside web components and same-site frames, preferring what is playing, then the
    /// biggest, so a silent advert or a thumbnail preview isn't picked over the film.
    private static let finder = "const all=[];const walk=r=>{for(const e of r.querySelectorAll('*')){if(e.matches('video,audio'))all.push(e);"
        + "if(e.shadowRoot)walk(e.shadowRoot);if(e.tagName==='IFRAME'){try{if(e.contentDocument)walk(e.contentDocument)}catch(_){}}}};walk(document);"
        + "const size=v=>v.clientWidth*v.clientHeight;all.sort((a,b)=>(a.paused-b.paused)||(size(b)-size(a)));const m=all[0];"

    /// Runs `body` against the playing (or first) video/audio element; returns its result or a reason.
    @discardableResult
    static func run(_ body: String) -> String {
        guard Entitlements.shared.canUse(.browserMedia) else { return "Needs Pro" }
        guard let b = browser else { return "Open Safari, Chrome, Arc, Brave or Edge first" }
        let js = "(()=>{\(finder)if(!m)return 'none';\(body)})()"
        let escaped = js.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"")
        let source = b.safari
            ? "tell application \"Safari\" to do JavaScript \"\(escaped)\" in current tab of front window"
            : "tell application \"\(b.name)\" to execute active tab of front window javascript \"\(escaped)\""
        var error: NSDictionary?
        let result = NSAppleScript(source: source)?.executeAndReturnError(&error)
        if let error {
            let message = error[NSAppleScript.errorMessage] as? String ?? ""
            if message.lowercased().contains("javascript") || message.lowercased().contains("allow") {
                return b.safari ? "Turn on Develop → Allow JavaScript from Apple Events in Safari"
                                : "Turn on View → Developer → Allow JavaScript from Apple Events in \(b.name)"
            }
            return "\(b.name) didn't respond (allow Notch Apple in System Settings → Privacy & Security → Automation)"
        }
        let out = result?.stringValue ?? ""
        return out == "none" ? "No video or audio in the front tab" : out
    }

    static func setSpeed(_ rate: Double) -> String { run("m.playbackRate=\(rate);return m.playbackRate+'×'") }

    /// Netflix stops with an error if a page script moves the video itself, so it goes through Netflix's own player. Safari
    /// lets us call that player. Chrome and the others keep it out of reach, so there it presses Netflix's own 10-second
    /// button, which is only on the page while the controls are showing: "wake" means they were just asked to appear.
    static func skipScript(forward: Bool) -> String {
        "const by=\(forward ? 10 : -10);const n=window.netflix;const p=n&&n.appContext&&n.appContext.state.playerApp.getAPI().videoPlayer;"
            + "if(p){const s=p.getVideoPlayerBySessionId(p.getAllPlayerSessionIds()[0]);s.seek(Math.max(0,s.getCurrentTime()+by*1000));return 'ok'}"
            + "if(location.hostname.endsWith('netflix.com')){const b=document.querySelector(\"[data-uia='control-\(forward ? "forward10" : "back10")']\");"
            + "if(b){b.click();return 'ok'}const t=document.querySelector(\"[data-uia='player']\");"
            + "if(t)t.dispatchEvent(new MouseEvent('pointermove',{bubbles:true,clientX:100+Math.random()*200,clientY:300}));return 'wake'}"
            + "const end=isFinite(m.duration)?m.duration:Infinity;m.currentTime=Math.min(end,Math.max(0,m.currentTime+by));return 'ok'"
    }

    /// Skips 10 seconds either way.
    @discardableResult
    static func skip(forward: Bool) async -> String {
        for _ in 0..<6 {
            let result = run(skipScript(forward: forward))
            if result != "wake" { return result }
            try? await Task.sleep(for: .milliseconds(150))
        }
        return "Couldn't reach Netflix's skip button. Use the arrow keys in its window"
    }
}

/// Under Now Playing: speed and ±10 s for the browser tab (Pro).
struct BrowserMediaBar: View {
    @ObservedObject private var entitlements = Entitlements.shared
    @State private var status: String?

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "safari").foregroundStyle(Theme.textSecondary)
            if entitlements.canUse(.browserMedia) {
                IconButton(systemImage: "gobackward.10", help: "Back 10 seconds in the browser") { Task { status = await BrowserMedia.skip(forward: false) } }
                IconButton(systemImage: "goforward.10", help: "Forward 10 seconds in the browser") { Task { status = await BrowserMedia.skip(forward: true) } }
                Menu {
                    ForEach(BrowserMedia.speeds, id: \.self) { s in Button("\(s.formatted())×") { status = BrowserMedia.setSpeed(s) } }
                } label: { Label(status?.hasSuffix("×") == true ? status! : "Speed", systemImage: "speedometer").font(.system(size: 11)) }
                .menuStyle(.borderlessButton).fixedSize()
                .help("Playback speed for the video or podcast in your browser")
                if let status, !status.hasSuffix("×"), status != "ok" {
                    Text(status).font(.system(size: 10)).foregroundStyle(.orange).lineLimit(2)
                }
            } else {
                TierBadge(tier: .pro)
                Text("Speed and skip for browser video").font(.system(size: 11)).foregroundStyle(Theme.textSecondary)
            }
        }
        .help(Feature.browserMedia.benefit)
    }
}
