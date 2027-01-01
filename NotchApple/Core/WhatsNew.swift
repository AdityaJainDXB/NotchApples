//
//  WhatsNew.swift
//  Notch Apple
//
//  Release notes inside the app. After an update the notch opens once on the patch log (PatchLogView); Got it
//  marks that version as seen, so it never nags again.
//
//  Keep this in step with the website's What's New and the GitHub release notes.
//

import SwiftUI

struct ReleaseNote: Identifiable {
    var id: String { version }
    let version: String
    let date: String
    let headline: String
    let items: [String]
}

enum WhatsNew {
    static let releases: [ReleaseNote] = [
        ReleaseNote(version: "2.2.98", date: "1 January 2027", headline: "Happy New Year", items: [
            "- New: a New Year celebration. Gold drips out of the notch, counts down 3, 2, 1, and bursts into fireworks and a golden 2027 with your name, then flows back into the notch. It plays once, the first time you open Notch Apple or your Mac in the first week of January, and live at midnight next time. Turn it off or play it again in Settings → Notch Extras",
            "- Changed: liquid metal looks like real liquid. It now has a surface that bulges and ripples and reflects soft lights, and the outline of the closed notch has the fine coloured edges of polished chrome",
            "- Changed: Music Wall has more depth: a glowing horizon that follows the bass, soft shadows between the blocks, shiny tops, and no flicker in the distance",
            "- Fixed: a damaged spreadsheet or a strange reading from a Bambu printer could crash the app",
            "- Fixed: saved keys, AI connectors and AI tasks are no longer at risk of being overwritten when their file cannot be read"
        ]),
        ReleaseNote(version: "2.2.97", date: "27 December 2026", headline: "Steadier chat rooms, helpers and flights", items: [
            "- Fixed: someone in a chat room could close everyone else's Notch Apple by sending a made-up file size",
            "- Fixed: the app could close by itself when a connected AI tool or the local voice engine quit unexpectedly",
            "- Fixed: removing an iPhone, or switching the iPhone companion off, now ends its live screen view straight away",
            "- Fixed: long Claude answers in the AI tab were cut short after heavy thinking, and a custom Temperature setting made Claude chats fail"
        ]),
        ReleaseNote(version: "2.2.96", date: "25 December 2026", headline: "Smoother notch", items: [
            "- Changed: the notch opens and closes more smoothly on every Mac. Effects that loop (liquid metal, the AI orb) hold still for the moment the notch springs open or shut, hovered liquid metal and the glowing outlines now move at your screen's full refresh rate (120 Hz on ProMotion MacBooks), and resting liquid metal uses less of the graphics chip"
        ]),
        ReleaseNote(version: "2.2.95", date: "25 December 2026", headline: "Gates and delays for your flights", items: [
            "- Added: a flight you track can show its gate, terminal, times and delay, and pinned flights show the gate or delay beside the notch (Pro). It needs your own FlightAware key, which you add in Parcels & Flights; without one it shows height and speed as before",
            "- Fixed: skipping 10 seconds on Netflix in Chrome, Arc, Brave and Edge",
            "- Changed: Settings lists FlightAware among the services the app talks to, if you add a key"
        ]),
        ReleaseNote(version: "2.2.94", date: "25 December 2026", headline: "A tidier Home, simpler snippets", items: [
            "- Fixed: the app could close by itself while starting up",
            "- Changed: Home holds three cards. Clipboard, Now Playing and Notes start in the Non-Necessities tab unless you placed them on Home yourself; to bring one back, remove a card and add it in Edit Home",
            "- Changed: the Dashboard shows up to three kinds of widget, and each profile can have its own",
            "- Changed: the snippet editor fits on one screen, with buttons for the date, time, clipboard and cursor",
            "- Added: Voice Notes can save a note as a file, and shows how sure it is of the words and, when macOS reports it, how far the transcription has got",
            "- Changed: Klick downloads its four extra sounds when you open the tab, so all thirteen are there to try",
            "- Removed: AI personas and the AI tab's microphone and read-aloud buttons. Saved prompts stay, and NotchAI keeps its own voice mode",
            "- Removed: the on-screen ruler and screenshot markup"
        ]),
        ReleaseNote(version: "2.2.93", date: "24 December 2026", headline: "Clearer Markets, Voice Notes and snippets", items: [
            "- Fixed: the daily Claude Code notification names the model you used most today, not this week's; the AI model lists and Token Trail prices are current",
            "- Added: snippet folders, a {cursor} marker, fuzzy search, and a warning before you save something that looks like a password, key or card number",
            "- Added: Quick Add understands repeats, such as \"every Monday\" or \"every 2nd Tuesday\"",
            "- Changed: web search answers cite sources with small raised numbers you can click, instead of a long list at the end",
            "- Added: Notch Apple AI shows how many messages are left today, and running out shows a plain note with a button to use your own key",
            "- Changed: Markets shows when each price is from and says so when it couldn't update; flights show in the air, on the ground, no signal or couldn't check",
            "- Changed: Voice Notes has a waveform, editable transcripts and shorter summaries with tick boxes, and says when Apple's servers do the transcribing",
            "- Changed: Screen Time compares this week with the one before; changing a limit lets it warn you again the same day",
            "- Changed: six themes come first with a preview as you point at them; all the others are under More themes",
            "- Fixed: skipping a focus session no longer counts it as done",
            "- Fixed: browser skip and speed find the right video on more sites",
            "- Changed: the account screen says exactly what syncs, and shows when a save didn't get through"
        ]),
        ReleaseNote(version: "2.2.92", date: "23 December 2026", headline: "Small memory fixes", items: [
            "- Fixed: closing the Flight Simulator no longer leaves parts of the game held in memory",
            "- Fixed: the Browser tab can no longer start a blank page in the background while it is closed"
        ]),
        ReleaseNote(version: "2.2.91", date: "17 December 2026", headline: "Lighter on memory, steadier Do It", items: [
            "- Fixed: with a large Claude Code history, the app no longer reads every changed transcript from the start every five minutes, which used a lot of memory and processor (#154)",
            "- Changed: a Browser page left in a closed notch is let go after 15 minutes and comes back when you open the tab; a closed Racing game is kept for 10 minutes instead of an hour",
            "- Fixed: Do It now notices a ticked box or radio button and keeps the answers you give it, two causes of skipped questions (#153)",
            "- Changed: Do It asks before it closes a window or a tab or quits an app (#146)"
        ]),
        ReleaseNote(version: "2.2.90", date: "13 December 2026", headline: "Plugin fixes", items: [
            "- Fixed: a plugin that leaves a program writing output behind no longer keeps a processor core busy and stops refreshing",
            "- Fixed: a plugin that cannot be stopped no longer closes the app"
        ]),
        ReleaseNote(version: "2.2.89", date: "11 December 2026", headline: "Follow-up fixes", items: [
            "- Fixed: the check that stops an old list of turned-off keys from being replayed no longer depends on your Mac's clock, so a Mac with a wrong date does not lose its Pro or Ultimate key after 72 hours",
            "- Fixed: a plugin that prints and exits quickly no longer shows nothing or a cut-off line",
            "- Fixed: when an update cannot be installed, the notification saying so now actually appears",
            "- Changed: notchapple://grab and notchapple://markup now ask before they read the screen; note and to-do links keep at most 500 characters",
            "- Changed: the iPhone companion server accepts at most 32 connections at once"
        ]),
        ReleaseNote(version: "2.2.88", date: "11 December 2026", headline: "Audit fixes", items: [
            "- Changed: old access codes and old website product keys no longer unlock the app. Anyone who still has one can email notchapples.support@gmail.com with the key and transaction ID to get a signed key",
            "- Added: a Drives card on the Devices tab lists your drives and ejects them; an optional Recent screenshots row on the Shelf (off until you turn it on in the Shelf)",
            "- Fixed: the remote-view eye and the red Controlled hand were missing after launch for Ultimate users",
            "- Fixed: the iCloud notes and to-do sync no longer copies the same files back and forth every minute",
            "- Fixed: F1 live timing keeps going when the notch closes or you change tab while the Big view is open",
            "- Fixed: the Calculator no longer freezes on factor() or a quadratic with a very large number; searching documents in NotchAI no longer crashes on a line with a Turkish İ; a typo in a custom AI address shows an error instead of crashing; a draft reply made only of backticks no longer crashes",
            "- Fixed: Apple Intelligence no longer repeats its whole answer when it rewrites the start of a reply",
            "- Fixed: a failed update now puts your previous app back, and an update that can't move the old app aside leaves it alone instead of nesting the new one inside it",
            "- Fixed: the iPhone companion no longer sends text your password manager marked secret; images copied to the clipboard history no longer stall the notch; an unreadable Friends vault is set aside instead of being overwritten",
            "- Fixed: Messenger and Friends files you receive keep macOS's “downloaded” check, and file names can no longer hide their real extension; a room keeps only its newest 400 messages in memory",
            "- Changed: settings backups, restores and sync no longer carry the AI provider, the custom AI address, the Ollama cloud switch, the SearXNG address or the Humanizer word count",
            "- Changed: plugins run one at a time, are stopped hard if they hang, only open http and https links, and ask before running a run= command; notchapple:// confirmation dialogs now default to Cancel",
            "- Changed: the privacy text, permission descriptions and terms now list every service the app talks to; all sales are final (no refunds except where the law requires one)",
            "- Fixed: the lyrics fallback asks Music or Spotify for the position one request at a time; a replayed old list of turned-off keys is ignored"
        ]),
        ReleaseNote(version: "2.2.87", date: "6 December 2026", headline: "Friends key and Windows fixes", items: [
            "- Fixed: a damaged Friends key no longer gets a different random key on every use, which silently broke signing and decrypting; it now uses one stable key",
            "- Windows: scripts, plugins and the Store app list no longer stall when a command prints a lot of text (the output is now read while it runs)"
        ]),
        ReleaseNote(version: "2.2.86", date: "29 November 2026", headline: "AI freeze fix", items: [
            "- Fixed: a fast AI answer in the AI tab no longer redraws the whole reply for every word, which could freeze the notch (likely fix for issue #135)",
            "- Changed: a notchapple://ask link now asks before it sends a question to your AI provider, and notchapple://mic asks before it turns the microphone back on",
            "- Fixed: opening the notch no longer turns the whole menu bar nearly black; the dimming is now light, so the menu bar stays readable over your wallpaper (issue #142)"
        ]),
        ReleaseNote(version: "2.2.85", date: "28 November 2026", headline: "Security and reliability fixes", items: [
            "- Fixed: the notchapple://record, screenshot and snippet links now ask before they act, so a web page can no longer start a recording, take a screenshot or paste a snippet by itself",
            "- Fixed: the notchapple://focus link from a Shortcuts Focus automation (focus?on=1&profile=Work) now works; it was hidden behind the focus timer link of the same name",
            "- Fixed: a damaged Friends key in storage no longer closes the app; a fresh key is made instead",
            "- Fixed: adding a second passkey to a key now needs one of its existing passkeys to confirm it (the app opens the browser twice)",
            "- Fixed: a Humanizer top-up bought in a different quantity no longer takes the payment total as the number of units; a code redeemed twice at the same moment is no longer added twice (licence server; needs a worker deploy)"
        ]),
        ReleaseNote(version: "2.2.84", date: "22 November 2026", headline: "Stability fixes", items: [
            "- Fixed: a stopped or interrupted AI answer now shows all the text that had arrived, and a late reply from an earlier chat can no longer appear in a new one (issue #135 follow-up)",
            "- Fixed: the calculator could close the app when solving or factoring an equation with very large or awkward fractions; it now falls back to a decimal answer",
            "- Fixed: restoring a settings backup no longer overwrites licence, update-server or other machine-specific settings with the file's values",
            "- Fixed: an admin key with redeemed Humanizer top-up words could overflow the word counter"
        ]),
        ReleaseNote(version: "2.2.83", date: "20 November 2026", headline: "Desert Heat", items: [
            "- New: Desert Heat, an open-world game set in Dubai and Abu Dhabi. Games → Desert Heat → Play full screen. Drive Dubai's real roads from Deira to the Marina (map data © OpenStreetMap contributors), with traffic, traffic lights, the Metro, the landmarks, day and night and weather, then take the E11 into the desert and on to Abu Dhabi and the Yas circuit",
            "- Play as Fareej, a ride-hailing driver, and Fatimah, a junior lawyer, and switch between them at any time (TAB). The story has 29 missions in five acts, with heists you plan yourself and two endings",
            "- On foot and in cars: guns and a wanted level with police, shops you can walk into and buy from, petrol, Salik and speed cameras, a phone with GPS, a bank, a ride-hailing side job, cars to buy and tune at a garage, property and businesses, jet skis and a helicopter",
            "- Online play is built but not switched on yet: the phone's Online app says Coming soon"
        ]),
        ReleaseNote(version: "2.2.82", date: "20 November 2026", headline: "AI reply freeze fix", items: [
            "- Fixed: the notch could freeze while an AI answer was being written, because the chat redrew the whole reply on every word. It now redraws about 8 times a second and always shows the full answer at the end (issue #135; we could not reproduce the freeze, so please tell us if it still happens)"
        ]),
        ReleaseNote(version: "2.2.81", date: "19 November 2026", headline: "Smoother hello animation", items: [
            "- Fixed: the hello animation in the notch was glitchy and slow. Its lettering is now drawn once per frame on the graphics chip instead of being worked out again every frame (issue #131)"
        ]),
        ReleaseNote(version: "2.2.80", date: "18 November 2026", headline: "Racing HUD", items: [
            "- Changed: the Racing HUD has a new broadcast-style look on every track and every car. The timing tower now has a lap line and the gap to the leader (dashes for the leader), whoever holds the fastest lap gets a purple row with a stopwatch, and while a flag is out the tower shows CAUTION with the sector, SAFETY CAR or RED FLAG, then RESUME RACING when racing restarts. The lap panel shows your position out of the field, the lap time and your best lap together. L still switches between the gap to you and the gap to the leader",
            "- New: banners at the top centre for a new fastest lap, track-limit warnings, penalties, flags, a streak of clean laps and the chequered flag. Your engineer's and the commentator's lines also appear as subtitles, so you can follow them with the sound off",
            "- New: the minimap line takes the colours of your sectors (green for your best, yellow for slower, purple while your last lap was the fastest of the race) with a chequered flag at the line on the final lap, and a card with your place, name and the circuit appears when you finish",
            "- Changed: in the F1 Weekend the MFD shows the row you are on as a white bar with arrows round its value, and the telemetry panels, the qualifying screen and the pit panel use the same colours"
        ]),
        ReleaseNote(version: "2.2.79", date: "18 November 2026", headline: "Teleprompter", items: [
            "- New: Teleprompter. Tools → Teleprompter: type or paste a script, press Start, and it scrolls up a reading line at the speed you choose (1 to 10, which is 60 to 240 words a minute). You can change the text size, flip it sideways for a prompter glass, and pause or reset. Your script and settings are saved, and nothing leaves your computer",
        ]),
        ReleaseNote(version: "2.2.78", date: "18 November 2026", headline: "Update reminder fix, Music Wall", items: [
            "- Fixed: the update reminder no longer comes back every time you open Notch Apple after quitting or restarting. After it has been shown, it waits another 4 or 5 opens",
            "- Changed: the music screen with the moving scenes and lyrics is now called Music Wall (it was Voxel Wall), and its scenes are Block Field and Block City",
        ]),
        ReleaseNote(version: "2.2.77", date: "18 November 2026", headline: "Music Wall everywhere, Humanizer top-ups", items: [
            "- Mac: Music Wall on the lock screen. While the music wallpaper is on, a still of the scene becomes your desktop and lock-screen picture; your own picture comes back when you turn it off",
            "- New: Humanizer top-ups arrive. Buying extra words emails you a code; Tools → Humanizer → Redeem a code adds the words (they never run out with the month)",
            "- Mac: the lyrics on the side of your screen now sit on a soft dark panel, so you can read them on a light wallpaper too"
        ]),
        ReleaseNote(version: "2.2.76", date: "17 November 2026", headline: "Music Wall and Three-Card Poker", items: [
            "- Mac: Music Wall. Now Playing → Music Wall shows 3D block worlds that move with your music (Block Field, Spike Field, Infinite Tunnel, Block City), as a screensaver that keeps the Mac awake or as a music wallpaper behind your desktop icons. The lyrics play word by word on top (Soft haze, Clear flow, Edge light), or as whole lines. Choose the colours (Ocean, Ember, Violet, Monochrome or the album's), the audio intensity and speed, or Energy Saver for a silent loop",
            "- New: Three-Card Poker. Games → Poker has a Three-Card Poker table: you against one to three computer players with play-money chips you can see, a hand-rankings panel beside the table, and a scoreboard of wins, losses and draws",
            "- Mac: ⌘E opens the notch, not your messages: if Messenger was the last tab, the notch opens on the first tab instead"
        ]),
        ReleaseNote(version: "2.2.75", date: "17 November 2026", headline: "AI Detector, a better Humanizer, and fixes", items: [
            "- New: AI Detector. Tools → AI Detector shows how strongly a text shows chatbot writing habits, and which ones. It runs on your own computer, sends nothing, and is a guide, not proof",
            "- Better Humanizer. It checks its own rewrite for chatbot habits, fixes the safe ones itself, and makes a second pass on anything left. It shows \"AI habits found: 9 → 1\", and a Write like me box copies your own style.",
            "- Mac: Flight Economy opens inside the notch, with Pop out for its own window",
            "- Fixed: a friend who lost their friend list can add you back. Their request shows again and Accept restores the friendship and the chat",
            "- Fixed: the Translator remembers the languages you chose (it kept going back to Spanish)",
            "- Fixed: with liquid metal on, the closed notch showed two outlines on hover",
            "- Fixed: the notch hid itself on other desktops (Spaces) when the menu bar auto-hides, and could not be clicked there",
            "- Fixed: Settings search showed features it had no switch for",
            "- Windows: Scribble and Rocket League no longer overlap in the Games tab"
        ]),
        ReleaseNote(version: "2.2.74", date: "16 November 2026", headline: "Admin keys", items: [
            "- New: admin keys. A higher key tier with no limits at all: every paid feature unlocked and no word or message caps. Only the owner can issue one, and at most four can be live at a time.",
        ]),
        ReleaseNote(version: "2.2.73", date: "16 November 2026", headline: "Humanizer", items: [
            "- New: Humanizer. Tools → Humanizer rewrites text so it reads like a person wrote it, and every NotchAI reply has a Humanize button (with Show original). Free humanizes up to 500 words at a time and 3,000 a month, Pro 1,000 at a time and 15,000 a month, Ultimate any length and 40,000 a month. The words are counted on your own computer and renew on the 1st. Buying extra words is coming soon",
        ]),
        ReleaseNote(version: "2.2.72", date: "14 November 2026", headline: "Liquid metal, liquid glass buttons, desktop widgets", items: [
            "- New: liquid metal (recommended). Settings → Appearance → Liquid metal gives the open tab, the closed notch and every button a flowing metal look when you point at it or click it, in your theme colour, Purple, Rainbow or Gold. The AI start screen has a new \"Ready when you are\" look. It holds still with Reduce Motion",
            "- New: liquid glass buttons. Settings → Appearance → Liquid glass buttons turns every button into a pane of frosted glass that lights up when you point at it. It works alone or together with liquid metal",
            "- New: liquid metal outliners. Settings → Appearance → Liquid metal outliners outlines only the open tab and whatever you point at with flowing metal, one thing at a time, and the closed notch rim lights up when you point at it or a notification arrives. It is the look of the original prototype",
            "- New: desktop widgets (Ultimate). Clock, To-do and Now Playing as small windows on your desktop that you can drag; they stay under your other windows. Turn them on in Settings → Widget",
            "- New: Humanizer. Tools → Humanizer rewrites text so it reads like a person wrote it, and every NotchAI reply has a Humanize button (with Show original). Free humanizes up to 500 words at a time and 3,000 a month, Pro 1,000 at a time and 15,000 a month, Ultimate any length and 40,000 a month. The words are counted on your own computer and renew on the 1st. Buying extra words is coming soon",
            "- Fixed: Flight Economy opens with your Ultimate key, no code needed",
            "- Fixed: in the F1 game the battery gauge no longer reads 0% on a 4:3 window (the tyre panel was drawn over it), and the telemetry panel no longer shows NaN kW before the race starts",
            "- Fixed: in Racing, cars still on the road when you finish are no longer listed as DNF. The results now wait for them to cross the line (up to 30 seconds), and only a car that really retired shows DNF"
        ]),
        ReleaseNote(version: "2.2.71", date: "14 November 2026", headline: "Racing: the full F1 simulation (opt-in F1 Weekend)", items: [
            "- New: Racing has an F1 Weekend mode for the F1 car (Menu → F1 Weekend → Standard or Sprint). Switch it on and the F1 car is simulated properly: ground effect and porpoising, dirty air, DRS (2025) or active aero (2026), the hybrid power unit and battery, fuel burn, tyre surface and carcass temperatures with graining and blistering, and damage to the wings, floor and sidepods. Pick the 2025 or the 2026 regulations in the menu",
            "- New: race control. Yellow, blue, black-and-white and black flags, the Virtual Safety Car (with a delta timer), the Safety Car (staging at the pit exit, leader catches it at the line, lapped cars may overtake, comes in at the end of the lap), the Medical Car (sent to a crash, stops beside it, returns) and red flags with a restart. You can also drive the Safety Car and the Medical Car yourself",
            "- New: stewards. Track limits (strike 4 is +5 s, strike 5 is +10 s), pit-lane speeding, unsafe release, and drive-through, stop-and-go and time penalties served or added after the race",
            "- New: the weekend. Open it from the menu for practice, qualifying with the 107% rule and 22, 16, 10 knockouts, the Sprint, and the Grand Prix, with 13 dry tyre sets (one Soft kept for Q3), the two-compound rule, a season pool of engine parts with 10 and 5 place grid penalties, and track rubber that builds up and rain that washes away",
            "- New: a race engineer who calls the undercut, the tyres and the fuel, and an MFD for brake bias, differentials and ERS. Nothing is added to the screen until you turn it on: U is the F1 telemetry panel, I the MFD (O, comma, full stop, minus, equals to change it), C cycles race control messages. J is still the steering panel",
            "- Other racing modes and cars are unchanged"
        ]),
        ReleaseNote(version: "2.2.70", date: "12 November 2026", headline: "NotchAI: more voices, drawing, diagrams, and a Windows chat", items: [
            "- New: NotchAI Voice has more engines. Piper (a natural voice) and Whisper (speech to text) run on your Mac once you install them and set their paths in Voice. OpenAI's voice is there too and, like every cloud voice, stays blocked while Local first is on",
            "- New: hands-free talking. Turn it on in Voice and a pause ends your sentence, and NotchAI listens again after it answers. A wake word (\"Hey Notch\") is also there: it is off by default, is recognised on your Mac only, shows when the microphone is open, and is experimental",
            "- New (Pro): draw on your screen. Turn it on in Screen, hold Control and Option and move the pointer to draw, then ask NotchAI to explain what you drew around. NotchAI's own arrows, circles and boxes can use a hand-drawn style",
            "- New: Visual can draw a diagram of boxes and arrows for a topic, and can open your own 3D files (USDZ, OBJ, STL and others) to turn around and click",
            "- New (Pro): Documents takes whole folders, searches inside your files, and reads old Word (.doc) and rich text files",
            "- New (Pro): one-press connectors for Notion, Linear and Sentry that sign in through your browser, GitHub with a token, and more than one account for each",
            "- New (Pro): dictation can draft from the screen. Say what you want written, press Draft from the screen, and NotchAI reads the window you were using and writes it for you to check before it is inserted"
        ]),
        ReleaseNote(version: "2.2.69", date: "12 November 2026", headline: "Lighter in the background, Screen buttons work", items: [
            "- Fixed: the Now Playing helper could be left running after Notch Apple quit or restarted for an update, one more each time, all polling in the background. It now stops with the app, ends by itself if the app is gone, and leftovers from older runs are ended when Notch Apple starts",
            "- Fixed: in NotchAI's Screen section the buttons stayed greyed out until you found the switch. Pressing one now turns Screen awareness on and asks for Screen Recording if it is missing. After you allow it in System Settings, quit and reopen Notch Apple; macOS only applies it after a restart",
        ]),
        ReleaseNote(version: "2.2.68", date: "12 November 2026", headline: "Choose what stays on your screen", items: [
            "- Added: after an update, a one-time card asks \"What should stay on your screen?\". Switch off the features you don't want in the notch; the recommended ones start on, nothing changes until you press a button, and you can change any of it later in Settings → Modules",
            "- Added: in NotchAI you can ask an agent a follow-up question about a task it has finished. It answers in its own chat for that task, using the same model, and the Local first rule still applies",
        ]),
        ReleaseNote(version: "2.2.67", date: "12 November 2026", headline: "Volume and brightness stay after updates", items: [
            "- Fixed: the volume and brightness gauge in the notch kept disappearing after an update, because macOS forgot the Accessibility permission every time. The app is now signed with a fixed certificate, so the permission survives future updates. After installing this one, remove Notch Apple from System Settings → Privacy & Security → Accessibility (the − button), add it again and switch it on. That is needed one last time",
        ]),
        ReleaseNote(version: "2.2.66", date: "12 November 2026", headline: "Up next shows the real day", items: [
            "- Fixed: the Up next list said Tomorrow for every event after today, so a Saturday event seen on Thursday read Tomorrow. It now shows Today, Tomorrow, the weekday name for the next week (for example Saturday), or the date after that",
        ]),
        ReleaseNote(version: "2.2.65", date: "12 November 2026", headline: "Add friends to a group", items: [
            "- Fixed: in a Messenger group chat anyone in the group can now add their own friends, not just whoever made it. Open the group's ⋯ menu (or right-click it) and choose Add friends. Only the person who made the group can rename it or remove people. Everyone in the group needs this update for the new people to show up for them",
        ]),
        ReleaseNote(version: "2.2.64", date: "12 November 2026", headline: "Typing, the time pill and volume", items: [
            "- Fixed: text you type in the notch is easier to see. Fields such as a group name, your friend code and several search boxes showed dark text on the dark notch; they now use your theme's text colour",
            "- Fixed: the date and time pill under the notch now keeps the time up to date, goes away when you move off the notch or open it, and no longer pops up while the notch is closing",
            "- Fixed: changing the volume with the keys, by scrolling on the notch, or with the slider in Audio no longer freezes or stutters. The changes are now merged and written in the background"
        ]),
        ReleaseNote(version: "2.2.63", date: "12 November 2026", headline: "More for NotchAI, and a Report tab", items: [
            "- New: NotchAI chat keeps a history, has Stop and Regenerate, checks your Ollama setup, can start at login and respects Reduce Motion. NotchAI stays local first: cloud and unverified models are refused unless you turn them on",
            "- New (Pro): NotchAI can search the web with no key (DuckDuckGo, your own SearXNG server, or Wikipedia, your choice in Research), read the top pages and answer with citations. Each question says which service it goes to, and nothing is searched until you ask",
            "- New (Pro): NotchAI reads Word, Excel and PowerPoint files as well as PDF, text and images, only reading them and never changing them. Drop files on the NotchAI tab or its window to list them in Documents and summarise them",
            "- New (Pro): draw an area on any screen to read or explain just that area, or ask about the text you have selected in another app. Windows of apps on your exclusion list are blanked out of screen captures",
            "- New: routines run a saved question on a schedule (every N minutes, daily or weekly). They wait for the internet, pause after three failures and ask for approval like any task. Also new in this release: voice and dictation, memory you control, agents (Ultimate), connectors with browser sign-in (Pro), a resizable NotchAI window and simple 3D sketches",
            "- New: Settings has a Report tab. It opens a GitHub issue that already says Mac, your version and your plan; you read it and press Submit yourself",
            "- Fixed: Messenger and game text follows each theme's text colour and is easier to read. Your friend code now sits in the sidebar instead of covering the message bar. New group, Leave group and Remove friend open inside the notch, so choosing people no longer closes it",
            "- Fixed: only Messenger is locked when you take the lock offer. Games and Search had been locked too by an old default; they are unlocked now unless you chose to lock them yourself",
            "- Changed: World Clock is no longer a tab or an option of its own. It lives in Utilities for everyone, and if you used it before, Utilities is switched on for you so you keep it",
            "- Fixed: Utilities has its own icon, NotchAI has its own icon, and the app suggestion no longer covers the page",
            "- Feedback welcome: much of NotchAI is new. It was built without a microphone, a second display or most real services in front of it, so please report anything odd. Computer control through Do It is not in this release"
        ]),
        ReleaseNote(version: "2.2.62", date: "12 November 2026", headline: "Messenger is free", items: [
            "- Changed: Messenger is now free. It moved from Pro to the free tier, so everyone can chat in nearby (Wi-Fi) rooms, encrypted rooms joined by a code, and with friends, with nothing to unlock. If you already have Pro, nothing changes for you.",
        ]),
        ReleaseNote(version: "2.2.61", date: "12 November 2026", headline: "Unblock people in Messenger friends", items: [
            "- Fixed: in Messenger friends you can now unblock people. A new Blocked list in Friends shows who you blocked, each with an Unblock button (also in the Friends settings, next to Unblock all). After unblocking, they can send you a request again, or you can add their friend code. Anyone you blocked before this update shows as \"Someone you blocked (ABCD)\" and can be unblocked the same way",
        ]),
        ReleaseNote(version: "2.2.60", date: "11 November 2026", headline: "NotchAI, a free assistant with a green dot", items: [
            "New: NotchAI, a free assistant tab. Chat with the AI you chose in Settings → AI, with streamed answers, Stop and Clear. It is on by default and can be hidden like any tab",
            "New: an optional green dot that follows your cursor. It is off until you turn it on in NotchAI → Companion. Click it for Quick Ask: one question, one streamed answer, closed by Esc or a click elsewhere. Right-click it to open the NotchAI tab. The dot never calls an AI by itself, so it works with every provider off",
            "New: a Custom provider in Settings → AI for any OpenAI-compatible server (Ollama, LM Studio, vLLM or a proxy): base URL, optional key (kept in the Keychain), model list and Test connection",
            "New: Local first for NotchAI. With \"Allow cloud and unverified models\" off (the default), NotchAI only uses Apple Intelligence or a model that Ollama confirms is installed on this Mac. Cloud providers, Ollama Cloud models and anything that can't be verified are refused before anything is sent, and are never used as a fallback. This switch covers NotchAI only: elsewhere in Notch Apple your chosen provider works as before, except that Ollama Cloud models and unverifiable Ollama or custom servers are refused there too while it is off",
            "New: the model list in Settings → AI says Local, Local network, Cloud or Unverified next to each model",
            "Feedback welcome: NotchAI is new and has had little time on setups with more than one display, so please report anything odd with the dot",
        ]),
        ReleaseNote(version: "2.2.59", date: "11 November 2026", headline: "The 2025 F1 grid in Racing", items: [
            "New: the Racing game's local F1 races now have the 2025 F1 grid: ten teams in their team colours, with driver names on the tower. Online rooms and your own car do not have teams yet",
            "Changed: the race rules moved into tested functions, so they behave the same everywhere",
        ]),
        ReleaseNote(version: "2.2.58", date: "11 November 2026", headline: "Do It: a new engine", items: [
            "Changed: Do It has a new engine, a big change under the hood. It now reads the app's accessibility tree instead of guessing from pixels, tells you the outcome of every step, notices when it is stuck, and retries with backoff",
            "New: Do It has a progress budget instead of the flat 80-step cap. While it is making progress it keeps going; when the budget runs out you get a Continue button",
            "Better: scrolling and menus are more reliable in Do It",
            "Feedback welcome: this engine is new, so please report anything odd in Do It",
        ]),
        ReleaseNote(version: "2.2.57", date: "10 November 2026", headline: "Eagle Ride, and game challenges that notify", items: [
            "New: Eagle Ride in Games. Glide over a valley as an eagle, steer around trees and rocks with ← → or A D (or the mouse), grab gems, and keep three lives. It speeds up the longer you last, and your best score stays on this Mac. It follows the Games Sound switch and pauses when you close the notch",
            "Fix: a game challenge from a friend (Connect Four, Rock Paper Scissors, Battleship, Chess, Checkers, Tic-tac-toe) now arrives like a message. The chat shows \"Sam challenged you to Chess\", it counts as unread, and you get the same notification, which has an Accept button (issue #58)",
        ]),
        ReleaseNote(version: "2.2.56", date: "10 November 2026", headline: "Less clutter, a smarter notch", items: [
            "New: the Utilities tab now holds Mac stats, Shelf, World clock, Purge, Convert and Launcher for real. While it is on, those six leave the tab bar and open from inside Utilities (click a panel's title for the full tool). Files dropped on the notch land on the Shelf there",
            "New: pin the tabs you use most. Right-click a tab to pin it to the bar; every other tab goes in a More menu. Drag tabs to put them in your own order. With nothing pinned, nothing changes",
            "New: the notch can suggest a tab for the app you are in (for example the timer in Zoom, Claude in Xcode, Now Playing in Music). A small chip appears for a few seconds after the notch opens. It only reads which app is in front, never what is in it, and each kind of app can be switched off in Settings → Notch",
            "New: status pulse. The closed notch glows green (done or good), amber (needs you soon) or red (failed or urgent) for the things you choose in Settings → Notch → Status pulse: battery, an event starting in 5 minutes, a timer finishing, internet dropping, a disk almost full, camera or microphone turning on, three wrong unlock codes, an update waiting, a break after 90 minutes, old files on the Shelf, and a copied password. Battery, event soon and your own scripts start on; the rest are off. A script can add pulse=green, amber or red to a live activity. Quiet hours and Reduce Motion are respected",
            "New: the notch opens by itself when you log in and when the Mac wakes. Turn it off in Settings → General",
            "New: FNAF 1 in Games, played from fnaf1.io (so it needs the internet). Ads and trackers are blocked and nothing is kept on your Mac",
            "Changed: Share is now AirDrop for files only. PairDrop (codes, folders and private chat) is gone from the Mac app",
            "Removed: the VPN tab and its Settings page, and the bundled Tunnelblick installer. Your saved profiles stay on disk but nothing uses them",
        ]),
        ReleaseNote(version: "2.2.55", date: "10 November 2026", headline: "One Utilities tab", items: [
            "New: a Utilities tab that puts Mac stats, Shelf, World clock, Purge, Convert and your app Launcher on one screen. Each panel shows what matters at a glance (CPU, memory and battery; what is on your Shelf; the time in your cities; your pinned apps). Tap a panel's title to open the full tool, and drop files straight onto Shelf. It is off by default: turn it on in Settings → Modules & Layout, or accept the offer after updating. Purge and Convert need Ultimate",
        ]),
        ReleaseNote(version: "2.2.54", date: "10 November 2026", headline: "Purge shows what it has freed", items: [
            "New (Ultimate): the Purge tab now shows what Purge has freed so far, for example \"Freed 40 GB in 22 cleans\" and when the last clean was. It reads Purge's own history file on your Mac; nothing is sent anywhere, and Notch Apple still deletes nothing itself",
        ]),
        ReleaseNote(version: "2.2.53", date: "10 November 2026", headline: "The lock is for Messenger only", items: [
            "Fix: the lock offer is now only about Messenger. In 2.2.52 it also locked the AI tab, which was not meant to happen. AI opens as normal again, and if you took the offer, AI is unlocked for you automatically. You can still lock any tab you like in Settings → Authentication",
        ]),
        ReleaseNote(version: "2.2.52", date: "10 November 2026", headline: "Lock your chats, and settings in groups", items: [
            "New: lock your chats. The first time you open Messenger or AI, Notch Apple offers to ask for Touch ID or a code before they open. Choose a 4 to 8 digit code if you prefer; it is kept on your Mac only, and five wrong tries make it wait. Change it any time in Settings → Authentication → Unlock code",
            "New: Settings is easier to scan. The list down the left is now in four groups: the basics, Features, Account and safety, and App",
            "Change: small buttons in the notch are easier to hit (the refresh button in Claude Usage, the habit day dots, the priority menu in Todo and others), and hover and press effects now share one timing",
        ]),
        ReleaseNote(version: "2.2.50", date: "9 November 2026", headline: "Flight Economy opens with your Ultimate key", items: [
            "New: Flight Economy opens with your Ultimate license key. No access code needed, on Mac and Windows; existing Ultimate keys get it too. Pro keys do not open it.",
        ]),
        ReleaseNote(version: "2.2.48", date: "8 November 2026", headline: "A new Games menu, and a private game", items: [
            "New: a new menu for the Games tab. Search the games, filter them (Arcade, Flying & racing, Strategy, Cards & board, Online, Daily), jump back into the last three you played, and pick from a card with a picture for every game. Point at a card to see Play",
            "New: Flight Economy, an airline and cruise-ship business game, is in the menu as a private game. It opens only with an access code that is given out personally: click its locked card, enter the code, and it unlocks on that device and opens in its own window"
        ]),
        ReleaseNote(version: "2.2.46", date: "7 November 2026", headline: "New prices: Pro $5, Ultimate $15", items: [
            "Change: Pro is now $5 and Ultimate $15, each paid once. Upgrading from Pro to Ultimate is $10. In the UAE, card prices are AED 4.40, AED 18 and AED 13.60 to upgrade. Keys you already have are unchanged and keep every update.",
        ]),
        ReleaseNote(version: "2.2.45", date: "7 November 2026", headline: "Clear chat works with an unpinned notch", items: [
            "Fix: with the notch not pinned, pressing Clear chat just closed the notch and deleted nothing, because the confirmation was a separate system window and the notch closes when it loses focus. The confirmation now appears inside the notch, so Clear chat works pinned or not.",
        ]),
        ReleaseNote(version: "2.2.44", date: "7 November 2026", headline: "Clear chat now shows its confirmation", items: [
            "Fix: Clear chat did nothing on the Mac. Choosing Clear chat… in a friend chat or group menu now always shows the confirmation (it was competing with the Remove friend / Leave group confirmation), and clearing then works as described in 2.2.43.",
        ]),
        ReleaseNote(version: "2.2.43", date: "7 November 2026", headline: "Clear chat in Friends", items: [
            "New: Clear chat in Friends. Open the ⋯ menu of a friend chat or a group (or right-click the friend or group) and choose Clear chat…. After you confirm, the whole conversation is deleted for you and, by an encrypted message, for the other person (everyone, in a group): messages, drafts, unread counts, files saved from the chat, half-received files and the notifications already shown. You stay friends and each side keeps one line, \"You cleared this chat\" or \"Sam cleared this chat\". Either person can do it, and if they are offline it is applied when they come online.",
            "Messages sent before the clear are gone and messages sent after it are kept, even when one crosses the clear on its way, so an old message can never come back. Anything still waiting for them on Notch Apple's server for that chat is removed as well.",
            "The honest limits: Notch Apple removes its own copies. It cannot erase screenshots, anything the other person copied or saved outside the app, or a modified app that ignores the request. An older Notch Apple (before 2.2.43) ignores the clear and keeps its history, so both of you need this version.",
        ]),
        ReleaseNote(version: "2.2.42", date: "7 November 2026", headline: "Every Racing track has real elevation", items: [
            "New: every track in Racing now has its own elevation, from real data where there is some. Baku climbs about 34 m through the old town to the castle section (turn 13) and runs back down to the sea front; Spa is 104 m from La Source to the Raidillon crest; the Red Bull Ring, Suzuka, Monaco, Interlagos, COTA, Hungaroring and Barcelona match their published figures. Shanghai, Bahrain, Zandvoort, Monza, Silverstone, Singapore, Montreal and Abu Dhabi were too flat and now follow theirs.",
            "New: the made-up tracks have hills that suit them: a mountain pass over a col, six hairpins up a hillside, a cliff-top coast road, desert dunes, a hilly city, a small kart hill. The Spa, Zandvoort and Monza style tracks follow the real circuits, and Zandvoort's Tarzan and last corner are banked. The speedway oval and the frozen lake stay level.",
            "The roads stay drivable: no slope is steeper than 17%, and the cockpit and chase cameras and the car's grip react to the hills as before.",
        ]),
        ReleaseNote(version: "2.2.41", date: "7 November 2026", headline: "The steering wheel turns on the formation lap and in the countdown", items: [
            "Fix: in the first-person views of Racing, the steering wheel stayed still during the formation lap and the pre-race countdown while the car steered. It now turns the whole time, in every car and every mode.",
        ]),
        ReleaseNote(version: "2.2.40", date: "7 November 2026", headline: "⌃⌥N opens the notch", items: [
            "New: ⌃⌥N opens and closes the notch from anywhere, as the website says. ⌘E still works, and you can change either in Settings → Shortcuts. If you recorded ⌃⌥N as your own notch shortcut, nothing changes.",
        ]),
        ReleaseNote(version: "2.2.39", date: "6 November 2026", headline: "Passkey and authenticator windows wrap their text", items: [
            "Fix: the passkey, authenticator and add-email windows cut their explanation off with \"…\"; they now show all of it.",
        ]),
        ReleaseNote(version: "2.2.38", date: "6 November 2026", headline: "Passkeys: Touch ID to confirm a new device", items: [
            "New: passkeys. In Settings → License → Security (Mac) or Settings → Access (Windows) choose \"Add a passkey\". Your browser opens a small page on our website, you confirm with Touch ID (or Windows Hello, or your device PIN), and the key now has a passkey. It lives in your browser or password manager (iCloud Keychain, Google, 1Password), so it syncs between your devices and the app never holds it.",
            "A second Mac or PC then confirms itself with that passkey: paste the key, choose \"Use a passkey\", approve in the browser, and it carries on by itself. No email code is needed, and a key with a passkey and no email cannot be claimed by someone who only has the key. Email and the authenticator app still work, and you can remove the passkey any time.",
            "Apple's own passkey system needs a paid Apple Developer account, so this one runs through a page on our website and your browser instead.",
        ]),
        ReleaseNote(version: "2.2.37", date: "6 November 2026", headline: "Authenticator setup works", items: [
            "Fix: setting up the authenticator app (Settings → License → Security) did not work for anyone: the box for the 6-digit code was inside the Settings form, which did not take typing. Setting it up, turning it off and adding your email now each open their own window, with a bigger QR code, a setup key to type by hand, and the six-cell code box.",
        ]),
        ReleaseNote(version: "2.2.36", date: "6 November 2026", headline: "GT3-style steering wheel", items: [
            "New: GT3-style steering wheel for the road and GT cars in Racing (First-person view). It is drawn after real sim-racing and GT3 wheels: a flat-topped, flat-bottomed carbon wheel with big rubber grips either side and open spaces between the grip and the plate, two columns of coloured push buttons each side, four rotary dials with coloured rings, your team's colour disc in the middle, a stripe along the bottom, a strip of shift lights, the paddles behind and gloved hands on the grips.",
            "It turns, centres, shakes over kerbs and lights the paddle you press, exactly like the F1 wheel (up to ±270° for GT3 cars). The F1 cars keep their F1 wheel from 2.2.35.",
        ]),
        ReleaseNote(version: "2.2.35", date: "6 November 2026", headline: "A real F1 cockpit and steering wheel", items: [
            "New: a realistic first-person F1 cockpit in Racing (View: Cockpit, or press V). You look out over a thin dark carbon halo and its centre pillar, with the front tyres, the livery-coloured sides of the car, the wing mirrors and a carbon cowl in front of you.",
            "New: a proper F1 steering wheel, drawn after the real ones: a carbon-fibre body with grips either side, a colour screen (speed, gear, position, lap, battery, DRS) under a row of shift lights, push buttons, five rotary dials with colour-coded rings (the big middle one follows your gear), two paddles, and gloved hands that turn with it.",
            "The wheel really turns up to ±180° (360° lock to lock) at low speed and less the faster you go, as a driver turns it. It centres itself when you let go, firmer at speed, and shakes a little over kerbs, on the grass and when the tyres slide. The front tyres turn with it (the inner one a little more), and the paddle you press lights up.",
            "New controls: [ and ] (as well as Q and E) are the down and up paddles in the manual gearbox, with a short lockout so a double tap is one shift. H turns the pit limiter on (80 km/h), K arms launch mode (be on the throttle at lights out for a strong getaway), and J shows a telemetry bar with steering angle, gear, speed and DRS.",
        ]),
        ReleaseNote(version: "2.2.34", date: "6 November 2026", headline: "Night Shift: Custom Night", items: [
            "New: Night Shift Custom Night (a button under the nights on the menu, or press C). Set each toy, Clank, Petunia, Grin and the Conductor, to any level from 0 (asleep) to 20 (relentless) with the arrows or by clicking the bars. They stay at that level all night, with no hourly rise. Random picks levels for you, and 20 mode turns every toy to the maximum.",
            "Beat a custom night with all four toys at 20 and the Custom Night button gets a star. Your levels are remembered, and Again replays the same night.",
        ]),
        ReleaseNote(version: "2.2.33", date: "6 November 2026", headline: "Night Shift: all five nights", items: [
            "New: Night Shift nights 3, 4 and 5. From night 3 the Conductor, a toy train, comes up the east side to the right door, and it only moves while you are not watching it (listen for its whistle). Each night the toys start busier, and night 5 has every toy awake. Survive all five for the whole week.",
            "Each night has its own short briefing, and the game-over tip now tells you how to stop the Conductor.",
            "On the website: card prices in the UAE are now AED 4.40 for Pro, AED 11 for Ultimate and AED 6.60 to upgrade, and students in Dubai can ask for a discount code by emailing notchapples.support@gmail.com.",
        ]),
        ReleaseNote(version: "2.2.32", date: "6 November 2026", headline: "Night Shift: night 2", items: [
            "New: Night Shift night 2. Survive night 1 and night 2 unlocks in the menu (the menu now has a button for each night, with a star on the ones you have survived). On night 2 the toys are livelier from midnight and Grin is awake from the start, so keep checking the Prize Corner.",
            "After 6 AM the next night is one click away, and Enter on the menu plays the next night you haven't survived. Nights 3 to 5 come in an update.",
        ]),
        ReleaseNote(version: "2.2.31", date: "6 November 2026", headline: "Choose your hello, with previews", items: [
            "New: after updating, the notch asks once \"Choose your hello\". Every choice has a picture, and when you point at one the notch plays its animation: the handwritten hello, Notchy, Pomo, Wisp, Mochi, Orbit, Pip, or an F1 greeting",
            "The question stays on screen, even if you close and open the notch, until you pick one or press No thanks, which turns greetings off completely. You can change it or turn it off any time: Settings → Notch Extras on the Mac, Settings → General → Hello from the notch on Windows"
        ]),
        ReleaseNote(version: "2.2.29", date: "6 November 2026", headline: "Night Shift, a new horror game", items: [
            "New game: Night Shift at Tinker's Toy Emporium (Games → Night Shift). You are the night guard in a closed-down toy shop whose wind-up toys wander at night. Watch them on eleven cameras, shut the left or right door when a light shows one outside, and keep the power up until 6 AM. Doors, lights and the cameras all use power, and if it runs out, the Conductor comes.",
            "Four original toys: Clank the tin robot (left door), Petunia the porcelain doll (right door), Grin the jack-in-the-box (it creeps out of its box in the Prize Corner while you are not watching, then sprints for the left door) and the Conductor, a toy train. Night 1 is ready; nights 2 to 5 come in an update.",
            "Controls: Q / A left door and light, E / D right door and light, Space or S cameras (or sweep the mouse over the bar), 1-9, 0 and - pick a camera, ← → or the mouse at the sides to look around, P pause, M sound. Everything can be clicked too.",
        ]),
        ReleaseNote(version: "2.2.28", date: "6 November 2026", headline: "Play it now always plays", items: [
            "Fix: Settings → Notch Extras → \"Play it now\" now always plays the greeting. Before, it did nothing if the notch was hidden, Meeting Mode was on or you had just played it, and the greeting window could end up under the notch. It is now drawn at the same level as the notch, so it shows on top.",
        ]),
        ReleaseNote(version: "2.2.27", date: "6 November 2026", headline: "The menu bar dims when the notch opens", items: [
            "New: when the notch opens, the menu bar of the app you are in (File, Edit, View, Go, Window, Help…) fades down, so the notch no longer sits on top of the last menu names and you can focus on it. Only the menu bar strip dims: your windows are untouched and the menus still work. Switch it off in Settings → Notch Extras → Menu bar.",
        ]),
        ReleaseNote(version: "2.2.26", date: "6 November 2026", headline: "F1 greetings in your team’s colours", items: [
            "New: F1 greetings. In Settings → Notch Extras (Windows: Settings → Hello from the notch) pick \"F1: Lights out\" (five start lights, then the car launches), \"F1: Flying lap\" (the car streaks across the notch past speed lines and a chequered flag) or \"F1: Pit stop\" (the car brakes into its box, the wheel guns spark, the tyres change and it leaves).",
            "New: paint the car as your favourite team: Ferrari red, Mercedes teal, McLaren papaya, Red Bull, Aston Martin, Alpine, Williams, Racing Bulls, Haas, Audi or Cadillac, or Notch Apple purple. On the Mac, \"My favourite F1 team\" uses the team you follow in the F1 tab.",
            "New: every greeting character now has its own scene inside the open notch (a moonlit night for Wisp, a sky for Pip, an orchard for Pomo, a meadow for Mochi, space for Orbit, a soft glow for Notchy), and Notchy has a new look. Mac 2.2.25 was never published, so Mac gets the mascot hellos from 2.2.25 here too.",
            "Fix: online racing is much smoother. The other drivers’ cars no longer jump, freeze or vanish: the game now sends and blends their position 20 times a second, a little behind real time, and carries a car on at its own speed if a packet is late.",
            "Fix: in plane Battle mode the home base (and its \"out of missiles\" message) only worked for the host, so the other players never saw it and could not rearm. Every player now has the base.",
            "New: the old \"home base X km, left or right\" arrow is gone. A tall light pillar now stands over the home base, visible to every player from far away, and glows amber and pulses when you are out of missiles or bombs. Fly low and slow into it to rearm.",
        ]),
        ReleaseNote(version: "2.2.25", date: "6 November 2026", headline: "Mascots say hello from the notch", items: [
            "New: the hello from the notch can be a character instead of the handwriting. When your PC opens, the notch opens and Notchy drops out and waves, Pomo bounces across, Pip flies across, Mochi hops across, Orbit circles round and Wisp drifts across, with your name under them. All six are original drawings",
            "Pick one in Settings → Notch Extras on the Mac, or Settings → General → Hello from the notch on Windows, where it also plays when the PC wakes up (a Windows beta feature). Handwritten hello stays the default"
        ]),
        ReleaseNote(version: "2.2.24", date: "6 November 2026", headline: "Licence names Viraj Singh Chadha", items: [
            "Updated the licence: Viraj Singh Chadha is now named as a collaborator and co-owner. Aditya Jain remains the principal owner with the majority and controlling stake.",
        ]),
        ReleaseNote(version: "2.2.23", date: "6 November 2026", headline: "A nicer code screen and emails", items: [
            "New: the code screen is redesigned: six cells split 3 + 3 that glow blue where you type, in the email setup window, Settings and on Windows.",
            "New: the emails we send (your verification code and the \"your key is locked to your email\" confirmation) now look like Notch Apple: a dark card with the code in six cells, instead of plain text.",
        ]),
        ReleaseNote(version: "2.2.22", date: "6 November 2026", headline: "Gemini model list and a new default model", items: [
            "Fix: on Windows the model list in AI chat showed squashed, unreadable rows, so it was easy to pick the wrong model. It is readable again, and (like the Mac) it only lists Gemini chat models, never image, voice or embedding ones. If one of those was picked earlier, Gemini Do It and chat now use the default instead of failing",
            "New default: everyone who hasn't chosen a Gemini model now gets Gemini 3.5 Flash-Lite (Mac and Windows). A model you picked yourself stays"
        ]),
        ReleaseNote(version: "2.2.21", date: "6 November 2026", headline: "A clearer email box", items: [
            "Fix: the email box no longer shows an example address (you@gmail.com) that people took for text they had to edit. It is empty, with a plain label \"Your email address\" above it, in the email setup window, Settings and on Windows.",
        ]),
        ReleaseNote(version: "2.2.20", date: "6 November 2026", headline: "Confirming a key opens its own window", items: [
            "Fix: when you paste a key in Settings → License (or in the notch) and it asks you to confirm your email, the email and code boxes now work. The confirmation opens in its own window that stays open while you check your email, instead of being squeezed into the Settings form where the boxes could not be typed in.",
            "This is a required update.",
        ]),
        ReleaseNote(version: "2.2.19", date: "6 November 2026", headline: "The email box accepts typing", items: [
            "Fix: in Settings → License, the email box (and the code box) did not accept typing. The email setup window was grabbing the keyboard back every time the app was clicked, so typing in Settings went to the wrong window. It no longer does that, and the email and code boxes are now ready to type in straight away.",
            "This is a required update.",
        ]),
        ReleaseNote(version: "2.2.18", date: "6 November 2026", headline: "Required update shows before the email screen", items: [
            "Fix: a required update now always shows in the notch before the email screen, so a Mac that is waiting to confirm its email still sees \"Update Notch Apple\" and can update. Before, the email screen came first and hid the update.",
            "This is a required update.",
        ]),
        ReleaseNote(version: "2.2.17", date: "6 November 2026", headline: "Email setup no longer gets lost", items: [
            "Fix: setting up your email no longer gets lost. The form is now a window that stays open (it has no close button) while you open your email to find the code, and the notch only points to it. If you do leave, a code you already asked for is remembered for its 10 minutes, so you come back to the code box instead of being asked for your email again. The same on Windows.",
            "Anyone who has not confirmed their email yet is asked to now, and the notch stays locked until they do.",
            "This is a required update.",
        ]),
        ReleaseNote(version: "2.2.16", date: "5 November 2026", headline: "The email gate can't be skipped", items: [
            "Security: the email setup can no longer be skipped. Until a key's email is confirmed, the notch shows only \"Please set up your email\" however it is opened, and it stays that way after a restart or while offline (Windows: a full-window screen with no \"Not now\"). Free features do not need a key and are not affected.",
            "After a correct code, the key's email now gets \"Your Notch Apple key is activated and locked to your email\", naming the device. Only someone who can read that inbox can sign in on a new device: a friend who has the key but not the email gets no code.",
            "Settings → License → Security now says what went wrong instead of a vague \"couldn't reach the server\", and has a Try again button.",
            "This is a required update.",
        ]),
        ReleaseNote(version: "2.2.15", date: "5 November 2026", headline: "Your key belongs to one email", items: [
            "Security: your key now belongs to one email address, so a key that leaks can't be used by anyone else. A Mac or PC that is new to a key must confirm the email once with a 6-digit code sent to it (valid 10 minutes, five tries); after that it is remembered, and opening the app, deactivating and activating again never ask. A wrong address gets the same answer as a right one and no email, so nobody can learn who owns a key. If your key has no email yet, the notch says \"Please set up your email\" when it starts: you add it with a code, and until you do the paid features stay locked (free features never are).",
            "Optional authenticator app: in Settings → License → Security (Windows: Settings → Access) scan a QR code with Google Authenticator, Microsoft Authenticator or 1Password, and a new device can enter the app's code instead of waiting for an email. Turning it off needs a current code.",
            "This is a required update: older versions can't confirm the email, so the notch asks you to update.",
        ]),
        ReleaseNote(version: "2.2.13", date: "5 November 2026", headline: "Scribble: draw and guess", items: [
            "Games: Scribble, a draw-and-guess game like scribble.io. Each turn one player is offered three words, picks one and draws it, and the others type guesses: the faster you guess, the more you score (the drawer scores too). Letters of the word are revealed as time runs out, a guess one letter off says it is close, and a game is three rounds with up to 10 players. Computer players take part at Easy, Normal or Hard: they draw simple pictures and guess honestly, from the length of the word and the letters shown, never from the drawing. Play alone against 0 to 5 computers, or online with a room code (the host can add computers too).",
            "Messenger: Scribble is in the Games menu in friend chats and rooms. In an open room anyone can press Join the game, not only the first person to accept. The word you must draw and your own guesses are encrypted between you and the host, because the relay shows every message to everyone. Windows has Scribble in its Games tab, not yet in chats.",
        ]),
        ReleaseNote(version: "2.2.11", date: "5 November 2026", headline: "Do It does advanced maths", items: [
            "Do It (Ultimate): advanced maths. It can now draw with the pen: handwrite an equation into a handwriting or drawing area (MathType's drawing view, Notes, Freeform), or plot a graph with axes, key points and a smooth curve. It can drag, and zoom in to read small formulas and hit tiny toolbar buttons. It works the problem out first and keeps a scratchpad of the solution, so a long task no longer forgets the answer it worked out, and it checks what it entered by zooming in. It types formulas in text or LaTeX form and Unicode symbols (√ ∫ ∑ π ≤ ², etc.), or clicks an equation editor's templates (fractions, roots, integrals, matrices) and fills in each slot. A task can now take up to 80 steps (it was 40), and long drawings no longer freeze the app, so Stop always works.",
            "Fix: Rocket League in a friend chat or room. The notch now grows taller while a match is showing, so its corners stay rounded and the whole arena fits instead of running off the bottom edge.",
        ]),
        ReleaseNote(version: "2.2.10", date: "5 November 2026", headline: "Rocket League", items: [
            "Games: Rocket League, a side-on car soccer game (the one asked for in issue 52). Drive, jump, dash with a second jump and use boost to knock the ball into the other team's goal. Boost pads on the floor refill your tank, a match is three minutes with a golden goal if it ends level, and the computer plays at Easy, Normal or Hard in 1 v 1 or 2 v 2. Play a friend online with a room code, the same way as Capture the Flag and Racing. A D or the arrows drive, Space or W jump (press again in the air to dash), Shift or X boost.",
            "Messenger: Rocket League is in the Games menu in friend chats and rooms. The invite works like the other games: they press Accept and both of you land in the same online match above the chat, the one who invited playing Blue. Mac only for now in chats; Windows has Rocket League in its Games tab.",
        ]),
        ReleaseNote(version: "2.2.9", date: "5 November 2026", headline: "Token Trail in the Claude Usage tab", items: [
            "Claude Usage (Ultimate): a new Classic | Token Trail switch at the top of the tab. Token Trail is the view from the Token Trail app, built into the notch: lifetime tokens, peak day, longest task and streaks; today, 7 days and 30 days with an API-equivalent value; your 5-hour session with its burn rate and pace; a monthly budget in dollars with a notification at 80% and 100%; a heatmap of every day for a year; top models and projects; the weekdays and hours you work best; your costliest sessions; and insights such as cache hit rate. It reads Claude Code's logs on this Mac (the first read takes a few seconds, later launches use a saved copy). Classic is unchanged and stays the default.",
            "Not in the notch version yet: importing a Claude chat export and the weekly and cumulative charts. The Token Trail app still has them.",
        ]),
        ReleaseNote(version: "2.2.8", date: "5 November 2026", headline: "Chess, Checkers and bigger files", items: [
            "Messenger: Chess and Checkers join the Games menu, in rooms and in friend chats. Chess has check, checkmate, stalemate, castling, en passant, promotion and draws; Checkers has compulsory captures, multi-jumps and kings. Pick a piece and its legal squares light up; the second player sees the board turned round. Mac only for now: Windows cannot play Chess or Checkers yet.",
            "Messenger: bigger files. A file in a friend chat or group can now be up to 2 MB (it was 160 KB), and a file in an anonymous room is sent in pieces up to 2 MB too (before, anything much over 8 KB could silently never arrive). Pieces are paced and retried, and a room tells you when a file did not arrive completely. This needs the updated relay, which is already live. An older app ignores a friend-chat file bigger than 160 KB without telling the sender.",
        ]),
        ReleaseNote(version: "2.2.7", date: "5 November 2026", headline: "Connect Four, Rock Paper Scissors and Battleship", items: [
            "Messenger: more two-player games in rooms and in friend chats. The new Games menu next to the chat invites someone to Connect Four, Rock Paper Scissors (first to two) or Battleship, as well as tic-tac-toe. Rock Paper Scissors picks and Battleship fleets are locked in with a hash first, so nobody can change their pick or lie about a hit: when a Battleship game ends, both fleets are revealed and checked. Mac only for now: Windows cannot play these yet.",
        ]),
        ReleaseNote(version: "2.2.6", date: "5 November 2026", headline: "Tic-tac-toe fits the notch", items: [
            "Messenger: the notch now opens taller while a tic-tac-toe board is showing (in a room or a friend chat), so the board and the chat fit instead of running off the bottom edge. It goes back to normal when you close the board.",
        ]),
        ReleaseNote(version: "2.2.5", date: "5 November 2026", headline: "Tic-tac-toe with your friends", items: [
            "Friends: a Tic-tac-toe button in a friend chat invites that friend to a game, played on a board above the chat with Accept, Rematch and Leave game. The moves are encrypted like messages. Mac only for now: Windows friends cannot play yet.",
        ]),
        ReleaseNote(version: "2.2.4", date: "5 November 2026", headline: "Files and group chats in Friends", items: [
            "Friends: a paperclip next to the message box sends a file to a friend or a group (up to 160 KB, so photos, screenshots and documents; not videos). Files are encrypted like messages and kept encrypted on your Mac. Click one to show it in Finder; it is never opened for you.",
            "Friends: group chats. Tap + next to Groups, name it and tick friends to add (up to 20 people). Each message is encrypted separately for each member. You see messages only from group members who are also your friends, and the group warns you when some members are not. Windows has the same two features (Windows 2.2.4), and they work between Windows and Mac friends.",
        ]),
        ReleaseNote(version: "2.2.3", date: "5 November 2026", headline: "A crash fixed in nearby Messenger", items: [
            "Fix: a crash in nearby (Wi-Fi) Messenger. Apple’s chat networking kept calling back on a connection the app had already let go of, and the app quit. The connection is now held a little longer, and nearby discovery stops five minutes after you leave the Messenger tab instead of straight away (fixes issue 50).",
        ]),
        ReleaseNote(version: "2.2.2", date: "4 November 2026", headline: "Leave button and the right car in the diagram", items: [
            "Racing: a small Leave button on the left edge during a race or session takes you back to the Racing menu (the same as Esc). It is faint until you hover over it. It matters now that a race is kept when you close the notch.",
            "Racing: the tyre and damage diagram (bottom left) now shows the car you are driving. The GT3, the street cars, the supercar, the muscle car, the hatchback, the Safety Car and the Medical Car each get a closed-car shape with glass and their own details (wing, splitter, stripes, light bar), instead of a Formula One car. The Formula One car keeps its open-wheel diagram.",
        ]),
        ReleaseNote(version: "2.2.1", date: "4 November 2026", headline: "A safer autopilot, and Racing keeps its place", items: [
            "Racing: close the notch or switch tab with a race running and it now pauses and mutes, and comes back exactly as you left it (it used to start over). It is let go of after an hour away.",
            "Plane: the autopilot now flies like one. It looks 60 seconds ahead and climbs over mountains or away from the water instead of flying into them (and keeps flying rather than handing you the controls low down), it holds about 80% of the aircraft’s cruise speed instead of crawling at the speed you engaged at, and a resting mouse or a brush of a key no longer switches it off (you have to hold the stick for about a third of a second).",
        ]),
        ReleaseNote(version: "2.2.0", date: "3 November 2026", headline: "Hide the notch with the lid closed", items: [
            "Notch: a new “Built-in display only” choice under Settings → Notch → Displays → Show the notch on. With it, the notch is hidden on every screen while the MacBook lid is closed (for example when you work on an external monitor), and it comes back when the lid opens.",
            "Racing: the announcer now says lap times properly. 1:28.360 was being read as “1 hour 28 minutes 36 seconds”; it now says “1 minute 28 point 3 6 0 seconds”.",
        ]),
        ReleaseNote(version: "2.1.99", date: "3 November 2026", headline: "Racing fixed, and everything from 2.1.98", items: [
            "Fix: Racing crashed as soon as you opened it in 2.1.98 (a crash in the new leaderboard button), which is why 2.1.98 was withdrawn. It opens and plays normally again. Sorry about that.",
            "The friends leaderboard button in Daily Word and Daily Trivia now stays on screen, and your Daily Trivia streak can join a leaderboard too. This includes everything from 2.1.98: Daily Trivia, tic-tac-toe in Messenger rooms and the optional friends leaderboards.",
        ]),
        ReleaseNote(version: "2.1.98", date: "3 November 2026", headline: "Trivia, tic-tac-toe in rooms and friends leaderboards", items: [
            "Daily Trivia (new) in the Games menu: one multiple-choice question a day from a bundled set of 420 (science, history, geography, nature, sport, food, tech and general knowledge), the same for everyone on the same day, with no network. You see the right answer and a short explanation, there is a streak counter and a copyable result, and a Practice mode of five random questions.",
            "Messenger: play tic-tac-toe with someone in a room. Press Play tic-tac-toe in a room, the other person accepts, and you take turns; both apps check every move, and rematch works. Rooms only for now (not Nearby Wi-Fi), and older versions of the app simply ignore the game messages.",
            "Friends leaderboards (optional, off by default) for Racing, Tetris, Plane and Daily Word: share a 6-character board code with friends and see a top 20. Nothing is sent unless you switch sharing on and join a board, and only the game, the score, the name you type and a random id are sent. The leaderboard server is being switched on separately, so until then the panel says it cannot reach the leaderboard.",
        ]),
        ReleaseNote(version: "2.1.97", date: "3 November 2026", headline: "No more beeps in qualifying", items: [
            "Racing: no more Mac error beep during qualifying and the setup lap. The game now claims every key while a session is running (it only did so in the race, the countdown and the formation lap), and the full-screen game window no longer beeps at keys nothing uses.",
        ]),
        ReleaseNote(version: "2.1.96", date: "3 November 2026", headline: "Racing and Plane in full screen", items: [
            "Games: Racing and Plane now have a Full screen button (bottom-right corner of the game). It opens the game in its own window that fills the screen and closes the notch; ⌘W closes the window and ends the game. Plane opens its own copy, so the flight the notch keeps for you is not disturbed.",
        ]),
        ReleaseNote(version: "2.1.95", date: "3 November 2026", headline: "Lock only the tabs you choose", items: [
            "Security: a new “Only lock some tabs” option (off by default) in Settings → Security. With Lock Notch Apple on, you are asked to unlock only when you open one of the tabs you pick (Messages, Search and Games are ticked to start with; you can add Clipboard, Notes, AI, Shelf, Voice notes and Browser). Every other tab opens as normal, and the tab bar stays visible so you can move to one that is not locked. Thanks to ReyanshSingh404 for the idea.",
        ]),
        ReleaseNote(version: "2.1.94", date: "3 November 2026", headline: "The new AI message box, on Windows too", items: [
            "AI tab: the provider picker (shown before you add a key) is now a plain menu too. The old picker was a popover that could crash the app when you moved over its list (fixes the crash reports in issues 43 and 44).",
        ]),
        ReleaseNote(version: "2.1.93", date: "3 November 2026", headline: "A simpler AI message box", items: [
            "AI tab: a new message box. The text sits on top and, under it, drop-down menus for the provider, the model and the effort (Low, Medium, High: how hard it thinks) with Send at the right. The old searchable model popover is gone. Effort adds a line to the instructions every provider gets, so it works on all of them.",
        ]),
        ReleaseNote(version: "2.1.92", date: "2 November 2026", headline: "A steering wheel that turns on the spot", items: [
            "Racing: the first-person steering wheel now turns about its own centre instead of swinging sideways (it used to pivot about the bottom of the rim). Full lock is 180° either way, 270° in the GT3, the wheel eases toward your keys and centres itself smoothly when you let go, and it turns the same at any speed.",
        ]),
        ReleaseNote(version: "2.1.90", date: "2 November 2026", headline: "Safer games and file opening", items: [
            "Cookie Clicker now always uses the built-in game. It no longer loads a third-party website (cookieclicker.eu) when you open the tab, so nothing is contacted and your progress is always the saved one.",
            "Files received in Messenger are saved in a fresh folder under a cleaned-up name and shown in Finder instead of being opened straight away, so a received file can never launch itself or be written outside its folder.",
            "Daily Word can optionally use today's New York Times puzzle (fetched on request from one fixed address, nothing sent about you).",
            "The volume and brightness HUD keeps retrying to take over the media keys until Accessibility is allowed, with no restart needed.",
        ]),
        ReleaseNote(version: "2.1.89", date: "2 November 2026", headline: "Tetris and Daily Word", items: [
            "Tetris (new) in the Games menu: the classic 10×20 well with a 7-piece bag, rotation with wall kicks, hold, a 3-piece preview, a ghost piece, soft and hard drop, line-clear scoring, levels that speed up every 10 lines and a saved best score. Arrows or A/D/S move, Up or W rotates, Space hard-drops, C holds, P pauses. It uses no timers or animation while you are not playing.",
            "Daily Word (new) in the Games menu: a five-letter word puzzle with six guesses and green, yellow and grey feedback. Everyone gets the same word on the same day (no network needed), your result is saved, there is a streak counter and an emoji result to copy, and a Practice mode for extra words.",
        ]),
        ReleaseNote(version: "2.1.88", date: "2 November 2026", headline: "Poker on Windows", items: [
            "Nothing new on the Mac in this version: it matches 2.1.87. (Poker has been on the Mac for a while; this release brings it to Windows.)",
        ]),
        ReleaseNote(version: "2.1.87", date: "2 November 2026", headline: "No more error beep", items: [
            "No more system “bonk” beep in the notch when you press a key nothing uses: in the games (E, Q, G and the other keys a game does not claim) and anywhere else in the notch with no text box focused.",
        ]),
        ReleaseNote(version: "2.1.86", date: "2 November 2026", headline: "Qualifying, clean start and real circuits", items: [
            "Racing: qualifying. Pick Session in the menu: cars leave the pit lane, set an out lap, a push lap and an in lap, and the slowest are knocked out after Q1 and Q2 before the top 10 fight for pole in Q3. There is a timing screen between segments, a live classification and a result screen, then the race starts from the qualifying grid.",
            "Racing: Clean start mode (off by default). Every car starts in the pit lane, drives out on a setup lap to its own grid box, then the formation lap, then the lights.",
            "Racing: manual gearbox. Press G (or pick Manual in the menu): E shifts up, Q shifts down, with a rev limiter and engine braking. DRS moves to X and serving a penalty to C while manual is on.",
            "Racing: real circuits look real. Monaco has a proper tight hairpin, the Fairmont Hotel, a covered tunnel with lit walls and a flash of sun at the exit, and the harbour with yachts. Yas Marina has the big billboards, grandstands, the hotel over the road, the marina and a sunset-to-night sky. Skylines and landmarks for Singapore, Las Vegas, Miami, Suzuka, Spa, Austin and Monza too.",
            "Lighter on the battery: brightness, clipboard and screen-recording checks run less often, the Now Playing helper backs off when nothing is playing, the keyboard-click audio engine sleeps when you stop typing, and nearby Wi-Fi discovery now runs only while the Messenger tab is open (messages from people on your Wi-Fi no longer notify you while the notch is closed).",
        ]),
        ReleaseNote(version: "2.1.85", date: "2 November 2026", headline: "Tyre and brake temperatures", items: [
            "Racing: tyre and brake temperatures are on the car panel (bottom left), one pair per wheel. Tyres warm up with speed, cornering, braking and sliding and cool in the air; the discs heat when you brake and cool on the straights. The best grip is between about 80 and 110 °C: cold or overheated tyres grip a little less, and a disc over 800 °C fades. New tyres from a pit stop start pre-warmed.",
            "Racing: under a yellow flag, the Virtual Safety Car or the Safety Car you now get 8 seconds to slow down before any overtaking or speeding penalty can apply.",
        ]),
        ReleaseNote(version: "2.1.84", date: "2 November 2026", headline: "Park in your own grid box", items: [
            "Racing: no start lights on the formation lap any more; the five lights now appear only once every car is on the grid.",
            "Racing: you park in your grid box however you like. Stop anywhere inside your box, at any angle, and you stay exactly where you stopped (no more snapping or teleporting onto the marks). If you overshoot, reverse back into it.",
        ]),
        ReleaseNote(version: "2.1.83", date: "2 November 2026", headline: "Chess, a B-2 bomber and a satellite switch", items: [
            "Chess (new) in the Games menu: play the computer at four levels (Beginner, Casual, Club, Strong) or a friend online. Online uses a 6-character room code, the same kind the Plane and Racing games use: open a room, share the code, your friend joins. Castling, en passant, promotion, check, checkmate, stalemate and draws are all handled, with a move list, undo against the computer, flip board and resign.",
            "Plane: the B-2 Spirit stealth bomber is in the hangar, a black flying wing with no tail. In Battle it is a new vehicle (24 precision bombs, 8 flares, no guns).",
            "Plane: satellite imagery is now its own switch, off by default. Real terrain gives you the real hills and coast; turn on Satellite imagery (only shown with Real terrain) to paint the real photo over them.",
            "Racing: the Safety Car and the Medical Car now feel hills and banked corners on the formation lap, like every other car (they already did during the race).",
        ]),
        ReleaseNote(version: "2.1.82", date: "2 November 2026", headline: "Friends: your code in view", items: [
            "Friends: your own friend code is now always in view at the bottom right of the Friends screen, with a Copy button and a QR button, so it is easy to share without opening Settings.",
            "Friends: removed the confusing “Paste a QR image” button under the code box. To add someone, type or paste their code (or their notchapple://friend link); to be added, show your code or QR.",
            "Friends now works for everyone: the relay has been updated, so friend codes, requests and chat connect.",
        ]),
        ReleaseNote(version: "2.1.81", date: "2 November 2026", headline: "Control your Mac from your iPhone", items: [
            "Remote control (new, experimental, Ultimate): tap the hand in the iPhone app and the Mac replays your taps, drags, two-finger scrolling and keys. It needs three things on the Mac: Allow remote control (off by default), May control for that iPhone, and Accessibility. A red hand shows beside the notch and a notification appears while it is in use; Stop in Settings → iPhone or Control-Option-Shift-K ends it at once, and it ends if the Mac sleeps or locks.",
            "The iPhone app has a key bar (⌘ shortcuts, arrows, Esc, Tab, typing) and now shows what the notch is showing, alerts such as a low battery, and, only if you switch each on in Settings → iPhone, the Mac's clipboard, newest notes and open to-dos.",
            "Not included: an iPhone Live Activity (it needs a separate widget extension and a paid Apple Developer account for updates when the app is closed). Update the iPhone app too (NotchAppleCompanion.ipa); phones paired before keep working.",
        ]),
        ReleaseNote(version: "2.1.80", date: "2 November 2026", headline: "Watch your Mac from your iPhone", items: [
            "Remote view (new, experimental, Ultimate): the paired iPhone can watch this Mac's screen live. Open the iPhone app and tap Watch this Mac's screen; pinch to zoom, drag to move, pick a display. It is off until you turn on Allow viewing this Mac's screen in Settings → iPhone, needs Screen Recording, shows an eye beside the notch while someone is watching, and has a Stop button. View only: no control yet.",
            "Away from your Wi-Fi: install Tailscale on the Mac and the iPhone, then in the iPhone app choose Connect over Tailscale or by address. Settings → iPhone shows the Mac's Tailscale address and port (47813, changeable). The Mac only accepts connections from your own Wi-Fi or Tailscale, never the public internet, and the pairing code and sealed requests are unchanged.",
            "The iPhone app says clearly when Tailscale is off, the Mac is asleep or the key is wrong. Update the iPhone app too (NotchAppleCompanion.ipa in this release); phones paired before keep working.",
            "Friends: the message when the server isn't ready is clearer and wraps instead of being cut off.",
        ]),
        ReleaseNote(version: "2.1.79", date: "2 November 2026", headline: "Friends: private chat", items: [
            "Friends (new, in Messenger): a third mode for private chat with people you add by a short friend code. Your code is in Settings → Messenger (with a QR). Adding someone sends a request they must accept (or block) before either of you can message, so a code alone never lets a stranger write to you.",
            "Each friend gets a chat with sent, delivered and read, a typing indicator, nicknames, and a safety number to compare out loud. Messages are end-to-end encrypted; if your friend is offline the server keeps only the encrypted message for up to 14 days and deletes it when it arrives. History stays on your Mac.",
            "Notifications: a new message or request shows a count on the Messenger tab and the closed notch's dot, plus a macOS notification (message text can be hidden in Settings → Messenger) that stays quiet while a Focus is on.",
            "Privacy tools: block list, remove friend, rate limits on requests, and Delete all my chat data. Nearby Wi-Fi and anonymous rooms are unchanged.",
            "Needs the new relay: Friends works once the Notch Apple rooms relay has been updated (the project owner deploys it); until then the Friends screen shows that it can't connect. Windows can't use Friends yet, and Mac and Windows friends will be able to talk once it arrives there.",
        ]),
        ReleaseNote(version: "2.1.78", date: "2 November 2026", headline: "Ask a question from the app", items: [
            "Ask a question: Settings → About on the Mac, and the Windows settings, have a new \"Ask a question\" link that opens the website with the Ask box already open.",
            "The website's Ask box now answers questions about Notch Apple that its built-in answers did not cover, using Google Gemini (with Groq as a backup when Gemini is busy), from the Notch Apple docs. It knows far more modules than before. Nothing is sent until a question needs the AI, and the box says so.",
        ]),
        ReleaseNote(version: "2.1.77", date: "1 November 2026", headline: "Banking and hills you can feel", items: [
            "Racing, banking: the banked corners are now banked. La Monumental at the Madring is a steep 24 degree wall, the Hugenholtzbocht (T3) and the last corner (T14) at Zandvoort are about 20 degrees, and T9 at Yas Marina about 10. The outside edge and the barriers rise, the car rolls into the bank and the camera leans with it. A banked corner holds the car far better: it can take La Monumental about a third faster than a flat corner, and the computer drivers do too.",
            "Racing, hills you can feel: the camera now pitches up on a climb and over a crest, and the eye dips in a compression. A crest makes the car light (less grip, weaker brakes) and a dip presses it down (more grip). The computer drivers slow down for corners on a crest. A small readout above the dash shows the climb or drop and the banking.",
            "Racing, shared tracks can carry banking: a track code can now include a bank angle (up to 24 degrees) for each point. Older codes still work.",
        ]),
        ReleaseNote(version: "2.1.76", date: "1 November 2026", headline: "A fairer race", items: [
            "Racing, leaving the track: the rule is stricter and easier to see. Come back in front of a car you were behind, or close on one by more than 10 m while off the track (cutting a corner), and a countdown on screen tells you to give the place back within 10 seconds or take 5 seconds. It now also applies under yellow flags.",
            "Racing: messages now show below the timing tower instead of over it.",
        ]),
        ReleaseNote(version: "2.1.75", date: "1 November 2026", headline: "The lock screen card is gone", items: [
            "Removed the experimental \"Music on the lock screen\" card that came with 2.1.74: it did not show on the lock screen. Everything else is unchanged.",
        ]),
        ReleaseNote(version: "2.1.74", date: "1 November 2026", headline: "Music on the lock screen and a fairer race", items: [
            "Lock screen (new, experimental, off by default): while your Mac is locked and music plays, a card at the top of the screen shows the song, the current lyric line (lyrics need Pro) and the battery. Turn it on in the Now Playing tab, \"Music on the lock screen\".",
            "Racing, new rule: leave the track and come back in front of a car you were behind and you must let it back through within 10 seconds, or take a 5 second time penalty. The computer drivers follow it too.",
        ]),
        ReleaseNote(version: "2.1.73", date: "1 November 2026", headline: "A new racing HUD, cameras and smooth hills", items: [
            "Racing, bumps: the car no longer judders going up or down hills. The road height, slope and curve are now smooth between track samples.",
            "Racing, start: fixed the road disappearing on the grid after the formation lap.",
            "Racing, new look: a broadcast-style timing tower, a sector and lap-time panel, the car condition with four tyre rings, and a dash with the battery, gear, rev lights and speed. Press L to switch the tower between gaps to you and gaps to the leader.",
            "Racing, cameras: a new Halo cam (press V), and the first-person view now has an F1 steering wheel with a screen, shift lights and gloved hands that turn the wheel.",
            "Racing, start lights: the five lights now hang from an overhead gantry, four lamps to a pod.",
            "Racing, pit stops: a PIT LANE panel with your time in the lane and the stop time, and the pit crew in the team colour.",
            "Racing, cars: F1 cars have a front wing with endplates, sidepods, an airbox, a halo and a bigger rear wing, with the tyre compound colour on the sidewall.",
        ]),
        ReleaseNote(version: "2.1.72", date: "1 November 2026", headline: "Real hills on the F1 circuits", items: [
            "Racing, hills: every car now starts on the road (cars used to spawn under it) and no road is steeper than a real one, so tracks drawn with huge height steps (like Mountain Pass) now drive smoothly.",
            "Racing, F1 circuits: new elevation for all the circuits, following the 2026 circuit notes: Spa about 104 m of relief (Eau Rouge to the Raidillon crest climbs 30 m), Red Bull Ring about 65 m, Suzuka, Monaco, COTA and Interlagos about 40 m, Hungaroring about 35 m, Barcelona and Baku about 30 m, Madrid 26 m, with the street circuits and Mexico City flat.",
        ]),
        ReleaseNote(version: "2.1.70", date: "29 October 2026", headline: "Home cards stay on Home", items: [
            "Home cards (Clipboard, Now Playing, Notes and the rest) now start on Home for everyone, and the first-run tour no longer asks where each feature should live. To turn a card into its own tab, go to Settings → Modules, find it under Home widgets and open its … menu → Make its own tab. The same menu can show it closed on Home, move it to Non-Necessities or turn it off.",
        ]),
        ReleaseNote(version: "2.1.69", date: "28 October 2026", headline: "⌥A black screen for everyone", items: [
            "⌥A black screen is now on for everyone and listed first in Settings → Shortcuts & Hotkeys. Press Option+A to turn the screen and keyboard backlight off, and again to bring them back. If Accessibility isn't allowed yet, Settings says so, and ⌥A starts working the moment you allow it, without restarting the app.",
        ]),
        ReleaseNote(version: "2.1.68", date: "28 October 2026", headline: "Smoother hills", items: [
            "Racing, hills: the car no longer shakes on hills. The road height is smoothed along the track, so the slope, tilt and grip no longer jump every few metres.",
        ]),
        ReleaseNote(version: "2.1.67", date: "28 October 2026", headline: "Hills that look right, a real slipstream, and crowds", items: [
            "Racing, hills: the road now rises and falls smoothly on the F1 circuits (no more jumps where the track changed height), with a steepest grade of about 7%.",
            "Racing, hills: the car tilts nose up going uphill and nose down going downhill, so it no longer sinks into the road at crests and dips.",
            "Racing, slipstream: a car tucked in behind another now gets up to 40% less air drag, so the gain builds while you stay close.",
            "Racing, crowds: stands line some straights, and the crowd bobs and cheers when an overtake happens near you.",
        ]),
        ReleaseNote(version: "2.1.63", date: "27 October 2026", headline: "Put the notch anywhere", items: [
            "Move the notch anywhere: Settings → Notch → Adjust placement of notch. Drag the notch where you want it on the screen (it snaps to the top edge and the centre line), then Confirm placement, Reset to top centre or Cancel. It keeps the same shape and way up, and clicking it still slides the panel down out of it.",
            "Fixed: the Mac build of 2.1.62 failed to compile (sending a file in Messenger), so 2.1.62 never came out for Mac. This release includes everything from 2.1.62.",
        ]),
        ReleaseNote(version: "2.1.60", date: "25 October 2026", headline: "Hills and elevation in the 3D view", items: [
            "Racing: tracks now have elevation. The 3D view draws every track with its ups and downs, car physics respond to gravity on slopes (uphill slows you, downhill speeds you up), and the track editor can set a height on any point. Tracks with elevation can be shared with friends.",
        ] as [String]),
        ReleaseNote(version: "2.1.59.2", date: "25 October 2026", headline: "Louder crowd cheers", items: [
            "Racing: the grandstand crowd's cheering sound is louder and reaches full volume instantly (was ramping up over half a second and cutting off), with a third frequency band for a fuller, more crowd-like swell.",
        ]),
        ReleaseNote(version: "2.1.59.1", date: "25 October 2026", headline: "Crowd cheer fix", items: [
            "Racing: the grandstand crowd's cheering sound now plays for the full 2.7 seconds instead of cutting off at 1-2 (the noise buffer wasn't set to loop).",
        ]),
        ReleaseNote(version: "2.1.59", date: "25 October 2026", headline: "Slipstream and grandstands", items: [
            "Racing, slipstream: a car tucked in behind another now gets up to 40% less air drag while close, so the tow builds over a straight instead of giving only a tiny push. The HUD shows when you're in the tow.",
            "Racing, grandstands: three-tier stands along the straights outside the barriers, with a crowd that bobs and cheers when you pass or are passed within 160 metres.",
        ]),
        ReleaseNote(version: "2.1.58", date: "25 October 2026", headline: "A real pit crew, and a boost you can feel", items: [
            "Racing, pit crew: every stop now has a real crew in 3D, seven people per car: four wheel gunners with impact wrenches, a jack man, a tyre carrier and the engineer. The car lifts on its jack, and the wrench, jack and wheel-seat sounds are timed to each wheel. The wheels stay on the car in this version.",
            "Racing, F1 boost: B boosts from the battery, which now gives about 26% more acceleration at 2 seconds and about 12% more top speed, and lasts about twice as long, so you can use it for a real overtake.",
        ]),
        ReleaseNote(version: "2.1.57", date: "25 October 2026", headline: "Boost, DRS, rain and breakdowns, and the formation-lap skip fixed", items: [
            "Racing: skipping the formation lap with N no longer leaves cars steering into the wall (or your view glitching) at lights out.",
            "Racing, F1 cars: B boosts from the battery (a meter above the speed shows what's left; braking recharges it), and E opens DRS when you're within a second of the car ahead from lap 2 (braking closes it). The computer drivers use both. Slipstream is stronger, and the HUD shows when you're in it.",
            "Racing, weather: dry, wet, or changeable (rain can arrive partway through and dry out again). Slicks slide in the rain, so pit for intermediates or wets (Y picks the tyres); your engineer calls it on the radio, and the others pit too.",
            "Racing, things go wrong: in races of 5 laps or more, a puncture can force a pit stop and, rarely, an engine fails and the car is out. Your engineer tells you to box or retire. A big crash into the barrier now ends your race too. Damage no longer paints the car black: it shows in the smoke and in a car that's slower and pulls to one side. Races can now be 10 or 20 laps long.",
        ]),
        ReleaseNote(version: "2.1.54", date: "24 October 2026", headline: "A livelier notch, and smoother racing explained", items: [
            "Smoother, livelier notch: a burst of confetti when you tick off a to-do, buttons that dip with a spring when you press them, three pulsing dots while the AI is thinking and a light that runs round its answer while it's still arriving, your name coming into focus word by word in the hello, and notifications that slide in one after another. All follow the iPhone Duo setting and Reduce Motion.",
            "Racing: when macOS Low Power Mode is on, the Mac's web engine draws the game at 30 frames a second instead of 60; the race now tells you so once (plug in or switch Low Power Mode off for smooth 60). The timing tower no longer covers the tyre line when you drive the Safety Car or the Medical Car.",
        ]),
        ReleaseNote(version: "2.1.53", date: "24 October 2026", headline: "Race engineer: typing on the Mac, and clear reasons when it can't answer", items: [
            "Racing, race engineer fixes: on the Mac, typing a question (Enter in the open radio) now works in the notch: the box gets the keyboard instead of your letters going to the car. When the AI or the voice radio can't answer, the race now says why, for example that the microphone or speech recognition is switched off for Notch Apple in System Settings, or the AI provider's own error (a missing key, a busy model), instead of quietly giving the quick answer. With voice switched off, opening the radio tells you where to switch it on.",
        ]),
        ReleaseNote(version: "2.1.52", date: "24 October 2026", headline: "A race engineer you can ask anything", items: [
            "Racing, a smart race engineer: ask anything on the radio (“what should I do on the formation lap?”, “what's the status of the car?”, “can I make these tyres last?”) by voice, or press Enter in the open radio and type it. The AI you set up in the AI tab answers in a sentence or two on the radio, knowing your race right then: position, gaps and who is around you, tyres and their age, damage, penalties, the flag, laps to go, and whether you're on the formation lap. Without an AI set up, the built-in answers are used as before, and the number keys still give instant answers. Only the question and that race summary are sent, to the AI provider you chose.",
        ]),
        ReleaseNote(version: "2.1.51", date: "24 October 2026", headline: "A live timing tower and tyre compounds", items: [
            "Racing, a live timing tower (like issue #35 asked for the F1 tracker): position, driver, the gap to the car ahead or to the leader (real time gaps, measured where each car passed the same point), the last lap (green when it's that driver's best), the tyre and how many laps it has done, and pit stops. Cars in the pits show PIT, cars out of the race OUT. L switches between the interval, the gap to the leader and hiding the tower.",
            "Racing, tyre compounds: Soft (grippiest, wears fast), Medium and Hard (a bit slower, lasts much longer). Pick your starting tyres in the menu, and press Y to choose the tyres for your next pit stop. The other drivers start on a mix and choose their own at their stops. Your engineer tells you the compound and its age when you ask about tyres, and which set you'll get when you ask about boxing.",
        ]),
        ReleaseNote(version: "2.1.50", date: "24 October 2026", headline: "Talk to your engineer, the Medical Car on foot, and full F1 timing", items: [
            "Racing, talk to your race engineer out loud: the first time you open Racing it asks whether to use the microphone. With it on, open the radio (T, or Space in the Formula One car), say your question (“how are my tyres?”, “should I box?”, “what's the gap?”), and press again to send; the engineer answers with the live numbers. Your words are turned into text on your Mac. Without the microphone the radio works with the number keys, as before. Before your first Formula One race there's a short radio check: send each of the six lines once.",
            "Racing, driving the Medical Car: race control tells you how the driver sounds on the way. At the crash, press F to get out, then pick the right question to ask the driver (only one tells you how they really are), stay with them for 5 to 30 seconds depending on how bad it is, and give your evaluation: red (serious), yellow or green (minor). Then you drive them back to the pits, and the Safety Car asks whether you're finished or going round one more lap. Each step scores.",
            "F1: the timing tower is back with the full data (GitHub issue #35): for the latest session, each driver's tyre and how many laps it has done, gap (to the leader in races, to the fastest lap in practice and qualifying), last and best laps, and pit stops. F1 has locked its own timing archive, so this now comes from OpenF1's free data.",
        ]),
        ReleaseNote(version: "2.1.49", date: "24 October 2026", headline: "All 24 circuits of the 2026 F1 calendar, and a smarter track assistant", items: [
            "Racing: the whole 2026 Formula 1 calendar, 24 real circuits from Australia (Albert Park) to Abu Dhabi (Yas Marina): Shanghai, Suzuka, Bahrain, Jeddah, Miami, Montréal, Monaco, Barcelona, the Red Bull Ring, Silverstone, Spa, the Hungaroring, Zandvoort, Monza, Madrid, Baku, Singapore, Austin, Mexico City, Interlagos, Las Vegas and Lusail. Pick one under “F1 2026” in the menu. Each is the real layout at its real length (from the open f1-circuits map data), with the start on the main straight and the pit lane beside it.",
            "Racing, track assistant: new tracks look like real circuits instead of squares: an irregular loop with straights of different lengths, corners of every size both ways, hairpins with long straights in and out, and the chicanes and corners you asked for. Ask for a real circuit by name (“Yas Marina”, “Silverstone”, “the Monaco GP”) and you get the real layout. When you give a length, it adds only as many features as fit.",
        ]),
        ReleaseNote(version: "2.1.48", date: "24 October 2026", headline: "Formation lap fixes, Medical Car follows the field, retire and car check", items: [
            "Racing, formation lap fixed: your car no longer gets stuck in its grid box a few seconds in, and the grid now follows the road, so the back rows of a big field start on the track instead of in the sand behind it.",
            "Racing, Safety Car and Medical Car: you can drive them straight away, formation lap included. The Medical Car now follows the field round the formation lap and the first lap, a good way back, then goes into the pits (like F1); a car that falls behind it on the formation lap is disqualified. Driving for race control, you hear race control (who has crashed and how far ahead), not a race engineer, and a red pin on the mini map shows where the crash is.",
            "Racing, the radio stays open while you drive: press T (or Space in the Formula One car) and pick 1 to 7; T closes it. New: 7, retire the car, and a green line shows the way into the pit lane and to your box. The engineer and commentator now use the most natural voices on your computer instead of the robotic ones.",
            "Racing, pit stops are timed: arriving crooked in your box, or steering or pressing the gas while the crew works, adds time to the stop.",
            "Racing, after you hit a barrier a car check shows for a minute (tyres and damage, on a little drawing of the car), and your engineer reads it out.",
            "Racing, track designer: a picture of a circuit map now traces properly even with labels, DRS boxes, sector colours and corner numbers on it, at a real track size (15 m wide road, never longer than 8 km).",
        ]),
        ReleaseNote(version: "2.1.47", date: "24 October 2026", headline: "Pictures in the track designer, and a proper formation lap", items: [
            "Racing, track designer: “From a picture” works on the Mac now. The file picker used to open behind the notch, out of reach; it now opens in front of it, and the notch stays open until you have picked a picture.",
            "Racing, formation lap: cars are solid (they can touch and be damaged), the car in front no longer reverses while the queue slows, and every car parks in its own grid box. FIA rules: overtaking on the formation lap brings the black-and-white flag (give the place back); still ahead of a car that started in front of you when you reach your grid box is a 5-second penalty. Taking your own place back after being delayed is allowed.",
        ]),
        ReleaseNote(version: "2.1.46", date: "24 October 2026", headline: "A real F1 start, much harder racing, and talk to your engineer", items: [
            "Racing, a real start: a formation lap behind the pole sitter (no overtaking), every car stops in its own painted grid box, then five red lights come on one a second with a beep each, a random hold of 0.2 to 3 seconds, and lights out. Go before the lights are out and it's a jump start (5-second penalty); after them, your reaction time is shown. N skips the formation lap, and the menu can turn it off.",
            "Racing is much harder: every driver races the same car as you, corners at the real grip limit (downforce included), brakes late, takes a proper racing line (out, apex, out) and defends the inside when you attack. Everyone gets a slipstream behind another car, so passing takes a real move. Hard is properly hard now; Easy and Normal are still there.",
            "Talk to your race engineer: hold T and press 1 to 6 (gaps, tyres, should I box, position and laps to go, pace, damage), and the engineer answers with the live numbers. Where the computer understands speech, you can just ask while holding T.",
            "Recovery cranes: a wrecked or stuck car is lifted over the barrier by a crane and is out of the race (DNF), instead of sitting on the track. Flags stay out until the crane is done. Running into a stopped or wrecked car is no longer your penalty.",
            "Safety Car: nobody can pass the Safety Car, whether the computer or you drive it; cars it hasn't reached yet slow down until it is in front of them. A car in the pit lane under the Safety Car no longer holds up everyone behind it. The Safety Car and Medical Car never get penalties or track-limit warnings, and you can reverse the Safety Car in the pit lane again.",
            "Sound: the engine is quieter and drops under the team radio, so you can hear your engineer. A spin on the start line no longer counts as an extra lap.",
        ]),
        ReleaseNote(version: "2.1.45", date: "23 October 2026", headline: "Watch F1, and live timing as big as you like", items: [
            "F1: a ▶ Watch on F1 TV button opens the official live stream in your browser (it needs an F1 TV subscription), and a new Big view opens the F1 tab in its own window: live timing, the countdown and the standings scale up to whatever size you make it, so you can keep it beside the race or go full screen. Esc closes it.",
        ]),
        ReleaseNote(version: "2.1.44", date: "23 October 2026", headline: "Racing that's different every time, and a real Safety Car", items: [
            "Racing: every race is different now. The rivals' names, cars and grid places are shuffled, and each driver gets their own pace, line, reaction off the line and temperament. They make mistakes at random moments (running wide, locking a wheel, the odd spin), see the car in front (backing off or pulling out to pass) and give room to a car alongside. The pile-up that used to happen in the first seconds of every big race is gone: drivers hold their side of the grid off the line.",
            "Racing, a real Safety Car period: the Safety Car comes onto the track right in front of the leader and waits for them, the field queues up behind it, it stays out for a lap and comes in at the end of the next one, and the race restarts when the leader crosses the line (the leader sets the pace until then). Overtaking the Safety Car itself is a 10-second penalty.",
            "Racing, pit lane: computer cars now follow the pit lane all the way to the exit after their stop, instead of turning into the pit wall.",
        ]),
        ReleaseNote(version: "2.1.43", date: "23 October 2026", headline: "Pit stops that work", items: [
            "Racing, pit stops fixed: stopping in your pit box now always works. Holding the brake used to turn into reverse the moment the car stopped, rolling you back out of the box before the crew could start. Now the crew catches the car as soon as you're in your green box and nearly stopped, holds it until the stop is done, and you can't reverse in the pit lane (as in real racing). The pit lane message also tells you how far away your box is.",
        ]),
        ReleaseNote(version: "2.1.42", date: "23 October 2026", headline: "Meeting mode, and a real crashed car for the Medical Car", items: [
            "Meeting mode: while you're on a call (the camera is on, or the microphone has been in use for 20 seconds), the notch goes quiet. Music, scores, notification flashes and the hello stay away; volume and brightness still show. Beside the notch you see the camera or microphone (crossed out when you're muted) and the minutes left in the calendar meeting you're in, or how long the call has been going. It ends by itself when the call does. On by default; Settings → Notch Extras.",
            "Racing, driving the Medical Car: a crashed car now actually stops at the side of the track, smoking, where the crash happened. Drive up and stop beside it to check on the driver; the yellow flag or Virtual Safety Car stays out until you do (or about 2½ minutes pass), then the car is recovered and racing resumes.",
        ]),
        ReleaseNote(version: "2.1.41", date: "23 October 2026", headline: "Heat warning, keep the notch out of screen shares, Copy as", items: [
            "\"Hot\" beside the notch: when your Mac gets hot enough that macOS starts slowing it down (a long export, a build, a game), a small amber mark shows beside the notch, red when it's critical, and it goes away as the Mac cools. Settings → Notch Extras → Beside the closed notch.",
            "Privacy: a new switch keeps the notch out of screenshots, screen recordings and screen sharing, so a notification, a message or your clipboard in the notch never shows up in a meeting or a video. It's off by default (so your setup screenshots still show the notch).",
            "File shelf: right-click a file → Copy as → path, path with ~, Markdown link, file URL, or Base64 data (files up to 2 MB).",
        ]),
        ReleaseNote(version: "2.1.40", date: "23 October 2026", headline: "Safety Car periods that end properly", items: [
            "Racing, race control: the Safety Car now comes out at the right pace (about 144 km/h), and the period ends when it actually enters the pit lane, with a green-flag restart (it used to stay out until a 2-minute fallback). After a restart the crashed car is recovered so it doesn't keep triggering new flags, the next incident waits a while, and race officials never collide with race cars.",
            "Driving the Safety Car or the Medical Car: the first incident now happens within about 15 seconds of the start (as the Safety Car it always brings you out), instead of after a minute or more.",
        ]),
        ReleaseNote(version: "2.1.39", date: "23 October 2026", headline: "Race control, Safety Car and flags; real-terrain runway fixed", items: [
            "Flying: real terrain fixed. The runway is back (it was hidden under the real ground), and pressing Start while the real ground is still loading now waits for it instead of starting in half-loaded ground. There's also a ↻ Reload terrain button if it ever looks wrong. Heights are measured from the home airfield; land lower than it becomes low ground instead of flooding, and the real sea stays sea.",
            "Racing: race control with real flags. A yellow flag when a car hits the barrier (no overtaking there), the Virtual Safety Car for a wreck on track (everyone slows to a set pace), the Safety Car for a big crash (a silver GT with an orange light bar leads the pack until the track is clear, then comes in for a green-flag restart), a red flag for a huge crash or several wrecks (everyone stops, then the race restarts), a blue flag when the leader is about to lap you, and the Medical Car parks by the wreck. Overtaking under a flag, or going too fast under the VSC, earns a 5-second penalty.",
            "Racing: drive for race control. Choose \"You drive: the Safety Car\" to catch the leader and lead the pack when race control calls it, then pit when it's clear; or \"the Medical Car\" to race to every crash and check on the driver. You score points for each job.",
        ]),
        ReleaseNote(version: "2.1.38", date: "23 October 2026", headline: "Get help without a GitHub account", items: [
            "Get help without a GitHub account: Settings has a \"Get help or report a problem\" link to a new form on the website. No sign-in is needed. Report a problem on Mac or Windows, a flight sim glitch, suggest a feature, ask a question, show your setup, or ask about your licence. Problems and ideas are posted as GitHub issues for you (your email is never shown), questions and setups go to Discussions, and licence questions stay private and are answered by email. GitHub and plain email still work too.",
        ]),
        ReleaseNote(version: "2.1.37", date: "23 October 2026", headline: "Track assistant, 20 new monuments, satellite imagery", items: [
            "Racing: a track assistant in the track designer. Type what you want (\"21 chicanes and 4 hairpins\", \"a fast 5 km circuit\", \"a desert sprint with three hairpins, called Dune Run\") and it builds that track, checks it against the track rules and opens it to preview and edit. \"Another version\" gives a different layout. Or give it a picture of a circuit (📷 From a picture, or drop or paste an image, such as a map of Yas Marina) and it traces the layout into a drivable track.",
            "Flying: 20 more places with their own monuments: Delhi (India Gate, Qutub Minar), Agra (Taj Mahal), Mumbai (Gateway of India), Abu Dhabi (Sheikh Zayed Grand Mosque), Rome (Colosseum), Athens (Parthenon), Moscow (St Basil's), Istanbul (Blue Mosque), Berlin (Brandenburg Gate and TV tower), Rio (Christ the Redeemer), Toronto (CN Tower), Seattle (Space Needle), Kuala Lumpur (Petronas Towers), Singapore (Marina Bay Sands), Shanghai (Oriental Pearl Tower), Beijing (Temple of Heaven), Seoul (N Seoul Tower), Bangkok (Wat Arun), Barcelona (Sagrada Família) and Riyadh (Kingdom Centre).",
            "Real terrain now shows real satellite imagery of the place (Sentinel-2 cloudless by EOX, CC BY 4.0, contains modified Copernicus Sentinel data 2016) on top of its real heights, and trees grow only where the imagery shows forest.",
        ]),
        ReleaseNote(version: "2.1.36", date: "23 October 2026", headline: "Serve penalties in the pits", items: [
            "Racing: serve a time penalty at your pit stop, like in F1. Press Q after getting a penalty: at your next stop the car stands still in the box for the penalty time before the crew goes to work, and the penalty is cleared from your race time. Press Q again to keep it added at the finish instead. Computer drivers serve theirs at their stops too.",
        ]),
        ReleaseNote(version: "2.1.35", date: "23 October 2026", headline: "A pit entrance you can find", items: [
            "Racing: the pit entrance is now easy to find: a \"PIT IN\" board over the entry, a white line peeling off the track into the pit lane with chevrons, a matching line at the exit, and a HUD countdown on the run-up (\"Pit entry on the left in 200 m\"). The pit lane is on the start straight, on the outside of the circuit; drive in there, keep to the limiter and stop in your box (the green one).",
        ]),
        ReleaseNote(version: "2.1.34", date: "23 October 2026", headline: "Realistic guns and new tank models", items: [
            "More realistic guns: one round in four is a glowing tracer (like a real ammunition belt), with a muzzle flash at the gun, a continuous cannon roar while you hold the trigger (a deep growl on the Gunship), a little shake, and dust and sparks where rounds hit the ground. Enemy fighters show a muzzle flash when they open fire on you.",
            "New tank models: sloped front armour, track runs with seven road wheels a side, side skirts, a low turret with a gun mantlet, the commander's cupola and machine gun, smoke launchers, an antenna, a stowage rack, and a longer gun with a fume extractor and muzzle brake. Enemy tanks and your own get the new look.",
        ]),
        ReleaseNote(version: "2.1.33", date: "23 October 2026", headline: "Coins and paint schemes fixed", items: [
            "Fixed: coins and passport stamps now work. You earn them as soon as you've landed and slowed to taxi speed on a runway or helipad; before, the plane had to stop completely, which it hardly ever did.",
            "Fixed: paint schemes now cover the whole plane, including the ailerons, flaps, elevators and rudder, which used to stay white.",
        ]),
        ReleaseNote(version: "2.1.32", date: "23 October 2026", headline: "Real terrain: fly over the real ground of any place", items: [
            "Real terrain (Free Flight): turn on 🛰 Real terrain under \"Where in the world\", then pick a place, type any city or country, or use My location. You fly over that place's real hills, mountains, valleys, coast and sea, with heights above sea level from the free elevation tiles on AWS (SRTM, GMTED and ETOPO1 data), and the home airfield and the other airports are given level ground. The world map shows the real land too.",
            "The flight ceiling is higher with real terrain, so you can fly over real mountains.",
            "Real terrain needs an internet connection the first time a place loads, and it is only used in Free Flight; the other modes keep the home valley they were built for.",
        ]),
        ReleaseNote(version: "2.1.31", date: "23 October 2026", headline: "Pit lane, FIA penalties, real-looking cars, and a Mac-style hello", items: [
            "Hello from the notch, Mac style: the notch now writes \"hello\" in the same flowing handwriting as the Mac's own welcome screen, stroke by stroke, then shows your name.",
            "Racing cars look like real cars: every car has its own body shape, a glass cabin with sloping windscreens, round wheels that turn, headlights and brake lights, and its details (the GT3's splitter and big rear wing, the hot hatch's roof spoiler, the muscle car's bonnet stripe, the supercar's low wedge).",
            "A real pit lane on every circuit: on the start straight, with an entry, a pit wall, an exit and an 80 km/h limiter. Every car has its own pit box; stop in yours for new tyres and repairs (a longer stop if the car is damaged). The engineer calls you in: \"Box, box.\"",
            "Tyres wear, faster when you slide, and worn tyres grip less. The HUD shows how much tyre you have left. Computer drivers pit for tyres and damage too.",
            "FIA-style time penalties, added to your race time: track limits (three warnings, the black-and-white flag, then 5 seconds each time), causing a collision (5 seconds, 10 for a big hit), and speeding into the pit lane (5 seconds). The results show each driver's penalties.",
        ]),
        ReleaseNote(version: "2.1.30", date: "23 October 2026", headline: "A bigger world: far islands, a world map, coins and a passport", items: [
            "A much bigger world: the ocean around the home island now reaches more than three times as far, with six new far islands, each with its own airport: Sunset Key, Volcano Isle, Fjord Point, Eastport, Reef Harbour and Frost Island. They're a long flight across open sea, so check your fuel. Start at any of them from the menu.",
            "World map (Free Flight menu → 🗺 World map): the home island, all eleven airports and where you are.",
            "Coins and a passport: land and stop at an airport in Free Flight to earn coins. The first landing at each airport stamps your passport (+250); after that you earn more the further you flew to get there.",
            "Hangar: paint schemes for your plane (Sunset, Ocean, Forest, Stealth, Gold). They have prices in coins but are all free for now.",
        ]),
        ReleaseNote(version: "2.1.29", date: "23 October 2026", headline: "Sea battle with warships and a carrier", items: [
            "Sea battle: a new Open Sea battlefield, a chain of small islands with enemy warships that sail and fire flak, island towns to bomb, and your own aircraft carrier as the home base. Fly low and slow along its deck to rearm.",
            "More realistic missiles: they drop off the rail for a moment, then the motor lights with a visible flame and thick smoke while it burns, and they slow down after it burns out.",
            "Rearming at the home base is quicker (1.5 seconds) and works from a little higher up.",
        ]),
        ReleaseNote(version: "2.1.28", date: "23 October 2026", headline: "Battle: fly low, bigger battlefields, cities, a home base, and day and night", items: [
            "Battle, flying fixes: in Automatic you are no longer held 200 m up. You can fly right down low, and if you keep pushing the stick down you can fly into the ground. Climbing and diving now answer the stick straight away, and turning is quicker.",
            "Bigger battlefields: about half as big again, so you don't run off the edge so easily.",
            "Wings no longer snap off from pulling G. Only a long, very hard pull far past the limit can break one.",
            "Cities to bomb: every wave has an enemy city with houses, tower blocks and a factory, and you can name the first city yourself (Battle menu → Target city).",
            "Home base: a runway near the start of every front. When you run out of missiles or bombs, the HUD points you home. Fly low and slow down the runway and the ground crew rearms you and patches you up.",
            "More enemies in each wave (more bases, more convoys, more fighters), and enemy fire hurts you less in the Easy and Automatic settings.",
            "Friendly fire: your guns and bombs can now hit your own wingman, so watch where you shoot.",
            "Day and night: a new Day/night cycle setting, on by default. The sun rises and sets, with dawn and dusk colours and a starry night, one full day every 16 minutes. The fixed times of day are still there.",
            "Fixed: trees knocked down or cleared away in a battle kept showing on screen.",
        ]),
        ReleaseNote(version: "2.1.27", date: "23 October 2026", headline: "Formula One: real F1 cars, F1 tracks, team radio, and a hello from the notch", items: [
            "Racing, Formula One: a proper F1 car (nose and front wing, sidepods, halo, helmet, airbox, rear wing and four open wheels that turn), and a lower chase camera behind it. Pick the F1 car and every rival drives one too, for a real F1 grid.",
            "Up to 15 rivals (was 5).",
            "Formula One style tracks: Ardennes GP (in the style of Spa, with La Source, Eau Rouge, the Kemmel straight and the Bus Stop), Dunes GP (Zandvoort style) and Temple of Speed (Monza style).",
            "The first track is now a hairpin oval: two long straights and two tight hairpins, to learn braking and turning.",
            "Team radio and commentary (📻 switch): lights out, position changes, lap times and gaps, fastest laps, the final lap, damage, crashes and the chequered flag, spoken by your Mac's voices.",
            "Hello from the notch: when Notch Apple starts and each time your Mac wakes, an F1 car races across the notch and says hello with your name (it asks your name once; change it or turn it off in Settings → Notch Extras).",
            "Settings → AI shows what Notch Apple AI gives you, and that it comes with Pro ($1 once): no key to set up, ask about your screen, web search, voice, always one shortcut away.",
        ]),
        ReleaseNote(version: "2.1.26", date: "23 October 2026", headline: "Racing: cars sit on the road and barriers are solid", items: [
            "Racing: cars now sit on top of the track in the chase view. The road used to be drawn over the back of a car (and over other cars), which made it look sunk into the tarmac. Cars now have wheels, a shadow and a full underside on the road.",
            "The barriers beside the road are solid for every car, including the computer drivers: nothing gets through them, on any track. Tracks you draw in the designer are now checked so a tight bend or two close sections cannot let the barrier fold over and let cars through.",
        ]),
        ReleaseNote(version: "2.1.25", date: "22 October 2026", headline: "Plane racing with friends", items: [
            "Plane racing with friends: in Time Trial, make a race room and send friends the 6-letter code. Everyone picks a plane, the host starts, and you all fly the same 12 hoops at once. You see the other racers' aircraft with their names, a live standings box shows who is ahead, and the results list everyone's time (or who crashed out).",
        ]),
        ReleaseNote(version: "2.1.24", date: "22 October 2026", headline: "Racing: 12 tracks, 7 cars, cockpit view, crashes and a track designer", items: [
            "Racing is much bigger: 12 premade tracks (Grand Prix, Speedway oval, City streets, Mountain pass, Hairpin hill, Desert run, Coast road, Frozen lake, Kart track and the first three), and a garage of 7 cars: Formula One, GT3 Racer, Supercar V10, Muscle, Hot Hatch, Street GT and Drift King, each with its own top speed, grip, brakes, toughness and gearbox (stats shown in the garage).",
            "Three views, switched with V: chase camera, cockpit (a steering wheel that turns with the front wheels, paddles that flash at each gear change, shift lights, speed and rev dials, a mirror; the F1 car has its halo and wheel display) and the old top-down view.",
            "Real engine sound from each car's revs and cylinders (a V8 rumbles, the V10 and F1 scream), gear changes you can hear, squealing tyres, wind, grass rumble and crash sounds. M or the app's Sound switch turns it all off.",
            "Crash physics: solid barriers you bounce and scrape off, car-to-car impacts that push and spin both cars, damage that slows and pulls the car, sparks, flying bodywork, smoke and flames from a wreck.",
            "Track designer: click to draw a circuit or a sprint, drag points to shape it, pick width, scenery and laps. It checks the road as you draw, then drive it at once, save it to your track list, or share it with a code. Online rooms can race on a drawn track: friends get it automatically.",
            "Fixed: the Hairpin hill track used to cross over itself.",
        ]),
        ReleaseNote(version: "2.1.23", date: "22 October 2026", headline: "Full screen button for every small game", items: [
            "Every small game now has a Full screen button (the little corner arrows on Mac, \"⛶ Full screen\" on Windows): 2048, Snake, Breakout, Memory, Reaction, Cookie Clicker, Runner, Blackjack and Poker open in a big window that fills the screen, easy to see from a distance. Solitaire already had one.",
        ]),
        ReleaseNote(version: "2.1.22", date: "22 October 2026", headline: "Airplane sound switch fixed, World Clock: every country and region", items: [
            "The Sound switch is now always obeyed in the airplane game: with it off, the game's audio engine is shut down completely and checked every frame, so no engine, warning or effect sound can slip through.",
            "World Clock: search by country, state or well-known city, not just the time zone's city name. Type India, Mumbai, Texas, California, Dubai or Queensland and it finds the right time. Every country is listed, and each region with its own time (all of the USA's, Australia's, Russia's, Brazil's, Canada's and so on). The clock shows the name you picked.",
        ]),
        ReleaseNote(version: "2.1.20", date: "22 October 2026", headline: "Sound switch works for the airplane game", items: [
            "The Sound switch in the Games list now also turns the airplane game's sound (engine, warnings, effects) on and off. Before, it only affected the other games.",
        ]),
        ReleaseNote(version: "2.1.19", date: "22 October 2026", headline: "New game: Capture the Flag", items: [
            "New game: Capture the Flag, in the Games tab on Mac and Windows. Two teams fight round walls and crates: steal the other team's flag, carry it home to your own base (your own flag has to be there to score), and be first to 2, 3 or 5 captures or lead when the clock runs out. A flag you drop goes home when your team touches it or after 14 seconds, and whoever carries a flag runs faster and takes less damage.",
            "Play against computer teams (2 to 5 players a side, Easy, Normal or Hard, they attack, defend and chase flag thieves), or online with friends: Quick match joins an open game, or Host a game and share the 6-letter code. Empty places are filled by the computer, and with no connection it plays the computer.",
            "Controls: W A S D move, the mouse aims, click or Space shoots (or the arrow keys to aim without a mouse), M mutes.",
        ]),
        ReleaseNote(version: "2.1.18", date: "22 October 2026", headline: "Racing game: race friends in cars", items: [
            "New Racing game in the Games tab (Mac and Windows): top-down cars on a straight sprint, a curved circuit or a mixed track with straights, a hairpin and a chicane. Pick a Street GT, a Drift King or a Muscle car, and race 0 to 5 computer rivals at Easy, Normal or Hard.",
            "Drive with the arrows or W A S D, brake and reverse with the down key, and tap Space for the handbrake to drift round corners (skid marks and a drift score). Lap times, the best race time and a minimap are kept on your computer.",
            "Race friends online: choose Create room and share the 6-letter code, friends type it under Join, and the host starts the race for everyone (up to 8 drivers). Planes can already race through hoops in Plane's Hoop Rush and Time Trial; racing planes with friends is next.",
        ]),
        ReleaseNote(version: "2.1.17", date: "22 October 2026", headline: "Battle works offline", items: [
            "Battle works offline: with no internet (or when the room server can't be reached) Start now plays a solo Battle on this computer instead of waiting for the network, and you don't need to type a name. The Battle menu says when you are offline. Online games with friends still need the internet.",
        ]),
        ReleaseNote(version: "2.1.16", date: "22 October 2026", headline: "Privacy: choose what shows beside the notch", items: [
            "Privacy: Settings → Extras → Beside the notch lets you choose what appears beside the closed notch: calendar (next event and “Join”), timers and alarms, music, battery and charging, volume and brightness, messages and notifications, and everything else. “Only my calendar” keeps just the countdown to your next class or event, “Nothing” keeps the notch plain, and “Show everything” puts it all back. Nothing a passer-by could read pops up unless you allow it.",
        ]),
        ReleaseNote(version: "2.1.15", date: "22 October 2026", headline: "Solitaire full screen, and Lock on is T again", items: [
            "Solitaire has a Full screen button: it opens the game in its own window that fills the screen, with the cards sized to fit (up to nearly four times bigger). It is the same game, so you carry on where you were, and the green button or Esc brings you back.",
            "The faded square glow round the open notch is gone: it was a soft shadow in your theme colour that the window cut off into a square. The notch itself is unchanged.",
            "Battle: Lock on is the T key again, as before. Chat in online games now opens with / instead.",
        ]),
        ReleaseNote(version: "2.1.14", date: "22 October 2026", headline: "Chat in online Battle", items: [
            "Chat in online Battle: press T to open a chat box and type to the other players. While the box is open your plane flies itself in slow circles around the middle of the field (it slows down first with the air brake), so you don't leave the battlefield; on foot you stand still. Enter sends, Enter on an empty line or Esc closes, and a button in the box hides other players' chat.",
            "Key change: Lock on moves from T to K (the Lock on button shows K), because T is now chat.",
            "Windows: the update helper now breaks away from the app before the app closes, so the installer always runs and the notch reopens (this was 2.1.13).",
        ]),
        ReleaseNote(version: "2.1.13", date: "22 October 2026", headline: "Windows updates that survive", items: [
            "Windows: the update helper now breaks away from the app before the app closes. If the notch was started by a launcher or a task, Windows used to stop the helper when the app quit, so the installer never ran, the notch stayed closed and the old version came back when you reopened it. Now the installer runs, and the notch reopens (as the new version, or the old one if the installer failed, with a log in your Temp folder).",
        ]),
        ReleaseNote(version: "2.1.12", date: "22 October 2026", headline: "Battle is a journey, and a Windows update that always comes back", items: [
            "Battle is now a journey on one continuous map: when you clear a wave the front moves on, and the next enemies are way ahead of you (about 2.6 km further for planes, 1.1 km for people on foot and tanks). The land goes on instead of ending in the sea, the front travels along a long road round the map, and respawns, loot, bases, fighters and the edge warnings all follow the front. In shared battles the host decides where the front is and tells everyone.",
            "Windows: the updater now keeps a log (NotchApple-Update.log in your Temp folder) and, if the app did not start again 15 seconds after the installer finished, starts it itself, so the notch always comes back instead of staying closed. If an update still does not take, download the installer from the website and run it, and send that log.",
            "Windows: T is Lock on in Battle (and the checklist everywhere else) in this version; a Windows app older than 2.0.99 still opens the checklist, which is another reason to update.",
        ]),
        ReleaseNote(version: "2.1.11", date: "22 October 2026", headline: "Online Battle on one team, F1 final classification", items: [
            "Update needed for online Battle: it has a new network version, so everyone must be on 2.1.9 or newer (Windows 2.1.9 or newer) to meet in the airplane game. Older versions sit in their own empty rooms and cannot join.",
            "The open online game is Co-op for everybody (everyone on the green team, no Fight vote), and everyone gets 2 guided missiles per wave. Private games you open yourself can still be Co-op or Fight.",
            "Formula 1: when no session is on, the F1 tab shows the latest final classification (the newest race, sprint or qualifying) with gaps, fastest laps and retirements. Live sessions show the running order.",
        ]),
        ReleaseNote(version: "2.1.10", date: "22 October 2026", headline: "Formula 1: latest final classification", items: [
            "Formula 1: when no session is on, the F1 tab now shows the latest final classification (the newest race, sprint or qualifying) with gaps, fastest laps and retirements, instead of an empty page. Live sessions still show the running order.",
            "Housekeeping: the oldest 20 releases and their tags were removed to keep the list short.",
        ]),
        ReleaseNote(version: "2.1.9", date: "22 October 2026", headline: "Update needed for online Battle: everyone on one team", items: [
            "Online Battle has a new network version: only people on this version or newer can meet each other, so everyone must update Notch Apple to play the airplane game with friends. Older versions now sit in their own empty rooms and cannot join, and a game started on a newer version tells you to update.",
            "The open game is Co-op for everybody: all players are on the same team (green) and the Fight vote is gone from it. Private games you open yourself can still be Co-op or Fight.",
            "Everyone gets guided missiles (2 each wave), and friends on the same code share one game and wave.",
        ]),
        ReleaseNote(version: "2.1.8", date: "22 October 2026", headline: "Formula 1 tab fixed", items: [
            "Formula 1: the F1 tab no longer spins forever. F1 has closed the public live-timing feed the tab was reading, so it now shows the running order from ESPN when a session is on or has finished, and otherwise says plainly that session timing isn't being published. The schedule, standings and favourite-team features are unaffected.",
        ]),
        ReleaseNote(version: "2.1.7", date: "22 October 2026", headline: "Guided missiles for everyone", items: [
            "Guided missiles (G) now work for every player in a shared battle, not only the host. You fly your own missile, and when it explodes the host judges what it hit, so a friend's guided missile can destroy a base for the whole team. Everyone sees the explosion; two missiles come back each wave.",
            "Before, only the host could use them and anyone else got \"Guided missiles are for the host\". On the Online button the first player is the host, so most of your friends had no guided missiles at all.",
        ]),
        ReleaseNote(version: "2.1.6", date: "22 October 2026", headline: "Every percent again, and friends share one wave", items: [
            "The Claude usage pulse on the closed notch is back to one for every new percent. The earlier fix that stopped false ones (wobbling numbers and mixing up accounts) stays, so it only fires when a number really goes above the highest one it already showed.",
            "Friends who use the same code end up in the same game and the same wave: if two players both open a game in one room at the same moment, the one that started later now joins the one already running (same wave, score and battlefield size). Waiting to find an open game is also a little longer (6 seconds) so a slow connection does not open a second game by mistake.",
        ]),
        ReleaseNote(version: "2.1.5", date: "22 October 2026", headline: "Plane game: sound really off", items: [
            "Plane game sound: switching sound off, or closing the notch, now shuts the game's audio engine down completely instead of only muting it, so nothing can still be heard. It starts fresh when sound is wanted again.",
        ]),
        ReleaseNote(version: "2.1.4", date: "21 October 2026", headline: "Claude usage pulse: much less often", items: [
            "The Claude usage pulse on the closed notch (\"5h 96% left, wk 48% left\") no longer keeps coming back. It only appears when a number passes the highest one it has already shown (a reading that wobbles 4, 5, 4, 5 says nothing more), at most once every five minutes, and straight away only when usage is at 75% or more. A window that resets starts the count again.",
        ]),
        ReleaseNote(version: "2.1.3", date: "21 October 2026", headline: "Fewer network messages, new version numbers", items: [
            "Online Battle sends 5 updates a second instead of 10, to keep the shared room relay inside Cloudflare's free daily limits. Movement still looks smooth because other players' vehicles are glided between updates.",
            "Version numbers are tidier: Mac rolls over from 2.0.102 to 2.1.3, and Windows now uses the same number as the Mac (2.1.3, replacing the 1.101.0 style). Updates work as normal.",
        ]),
        ReleaseNote(version: "2.0.102", date: "21 October 2026", headline: "Plane menu: shorter and quieter", items: [
            "The big \"How to play\" card on the Plane menu now shows only until you have started a game once. After that it folds into one \"How to play\" button (and a Hide button to fold it again). The long explanation under Host a game is one short line, and the Full screen button only appears where full screen can work, so you no longer get \"Full screen is not available in this window\".",
        ]),
        ReleaseNote(version: "2.0.101", date: "21 October 2026", headline: "Plane game: the sound really stops", items: [
            "Fixed the plane game's sound that would not stop: the Sound button now silences everything (engine, warnings and spoken calls) and turns it back on properly, and closing the notch, leaving the game or hiding the window stops all sound too, including the spoken warnings that kept going in shared battles that run in the background. The old mute only set a volume that the engine sound then glided back up.",
        ]),
        ReleaseNote(version: "2.0.100", date: "21 October 2026", headline: "Battle: flying trees and wildfire", items: [
            "Battle explosions are now dramatic: a missile, bomb, rocket, shell, grenade or a burning depot throws the trees near its middle into the air (they tumble and some are on fire, and a flaming one can set the ground where it lands alight), and sets trees further out on fire.",
            "Burning trees give off flames and smoke for 9 to 16 seconds and then fall, and fire jumps from tree to tree, so a wildfire can spread through a wood after a missile lands close to it. On foot, standing next to a burning tree hurts.",
            "Every player's game picks the same trees to throw and burn, so the fire looks the same for everyone. Heat vision shows the flames through the smoke.",
        ]),
        ReleaseNote(version: "2.0.99", date: "21 October 2026", headline: "Battle: breakable trees and rolling hills", items: [
            "Trees break when you hit them: a plane's wing or nose, a tank or a van that runs into a tree breaks it (leaves fly and there is a crack), and it is gone from the picture for the rest of the battle. A strong Battle plane slows down but flies on; trees grow back in the next battle.",
            "The battlefields are no longer pancake flat: gentle rolling hills (up to about 40 m high, slopes of 5 to 10 degrees) so there are ridges to hide behind and to fly over, still easy for tanks and soldiers to cross.",
            "Automatic flying with heavy planes (the B-52) banks a little less and rolls back the short way, which fixes a rare tumble into the ground.",
            "In shared battles a broken tree breaks for everyone: when one player breaks a tree it falls on every other player's screen too, and players who join later see the trees that are already down.",
        ]),
        ReleaseNote(version: "2.0.98", date: "21 October 2026", headline: "Battle: a simpler screen", items: [
            "Battle looks simpler in a small window: the weapon buttons shrink to an icon with its key count so they all fit and cover less, the Vote and Leave buttons move to the bottom-left corner and the room text is hidden when there is no space, the radar shows just your height, and ground target labels no longer print on top of each other (two at most).",
        ]),
        ReleaseNote(version: "2.0.97", date: "21 October 2026", headline: "Same Wi-Fi, same private room code", items: [
            "Friends on the same Wi-Fi now get the same private room code. The Battle menu shows it as \"This Wi-Fi\", Host uses it and the Join box is filled in with it. The first to press Host opens the game and the others press Join; if two press Host at once, one joins the other automatically. (The Online button already puts everyone in one open game.)",
            "This needs the licence server update (it works out the code from your public network address and stores nothing). Until that is live, Host gives a random code as before.",
        ]),
        ReleaseNote(version: "2.0.96", date: "21 October 2026", headline: "Battle: friends meet in the same open game", items: [
            "Friends now meet in the same open game even if they picked different battlefields. Online used a separate room for each battlefield, so one friend landed in the \"Green Plains\" room and the other in \"Island Fortress\". There is now one open room: the battlefield is the one the first player picked, and you can vote for another with U. Both of you need this version. To play in a private game instead, use Single player and share its room code.",
        ]),
        ReleaseNote(version: "2.0.95", date: "21 October 2026", headline: "Battle: hold R on foot to respawn", items: [
            "On foot, tap R to reload and hold R for 1.5 seconds to respawn in the same wave (a progress message shows while you hold). Same score, same wave, nothing restarts for anyone else.",
        ]),
        ReleaseNote(version: "2.0.94", date: "21 October 2026", headline: "Battle: open games start as Co-op", items: [
            "Open games now start as Co-op, so a friend who joins is on your team (green) and not an enemy. Before, a game inherited whatever the host had picked last, and if that was Fight every other player was an enemy.",
            "The room bar now says which it is: \"CO-OP: all one team\" or \"FIGHT: players are enemies\", with the room code and how many are playing. Vote with U to switch.",
        ]),
        ReleaseNote(version: "2.0.93", date: "21 October 2026", headline: "Battle: heat vision", items: [
            "New heat vision in Battle (press Y or the Heat vision button): the picture goes grey, smoke, dust and haze disappear, and people, vehicles, aircraft and fires glow white so you can see them through smoke.",
        ]),
        ReleaseNote(version: "2.0.92", date: "21 October 2026", headline: "Flight and Battle: Y levels and clearer readouts", items: [
            "New Y levels: Battle markers for teammates, enemies and your wingman now show their height and how far above (+) or below (-) you they are (for example \"Bob 422 m Y578 (+127)\"), and your own Y is shown under the radar.",
            "In free flight the traffic box shows YOU Y and THEM Y heights.",
            "The airfield and traffic readouts use words (AHEAD, BEHIND, TO THE LEFT, TO THE RIGHT, ABOVE, BELOW, LEVEL) instead of arrows, because an up arrow made it look like the plane was climbing.",
        ]),
        ReleaseNote(version: "2.0.91", date: "21 October 2026", headline: "Claude usage no longer announces rises that did not happen", items: [
            "The closed notch no longer pulses \"usage went up\" when it had not. It compared one Claude account's percentage with another's (or with an unstable order of accounts) and read the difference as a rise; each account is now compared only with its own last reading.",
        ]),
        ReleaseNote(version: "2.0.90", date: "21 October 2026", headline: "Battle: working votes and obvious teammates", items: [
            "Fixed the vote panel: none of its buttons worked, because the panel was being rebuilt many times a second, so a click never landed. Voting for teams, enemies, field and pause works again.",
            "Teammates are now easy to spot: in Co-op they show in bright green with a star, a double green bracket and their name always visible, their plane or soldier is tinted green, their names in the player list are green, and they are big green dots on the radar (with a \"GREEN = YOUR TEAM\" note). In Fight everyone keeps their own colour.",
        ]),
        ReleaseNote(version: "2.0.89", date: "21 October 2026", headline: "Battle: loot, healing and a Fortnite-style soldier", items: [
            "Loot drops: glowing boxes with a tall beam (grey, blue, purple, gold) lie around the battlefield each wave and enemy soldiers drop some when they die. Walk over them to pick up rifle ammo, rockets, grenades, bandages, shield potions and medkits; a rarer colour gives more. The host decides who gets each one, so two players never take the same box.",
            "Healing on foot: H bandage (+15 health up to 75), J shield potion (+50 shield), K medkit (full health). The soldier now has a shield bar over the health bar that soaks up damage first.",
            "Fortnite-style walking: an over-the-shoulder third-person camera by default (first person in the scope), Space jumps, Shift runs, Ctrl or V crouches, and you aim with the cursor. Fire is now click or Enter.",
        ]),
        ReleaseNote(version: "2.0.88", date: "21 October 2026", headline: "Battle: R respawns you instead of restarting", items: [
            "Pressing R in a battle now puts you straight back in your vehicle in the same wave, with the same score and kills. It no longer restarts the whole battle for everyone. On foot, R still reloads: use Respawn in the pause menu.",
        ]),
        ReleaseNote(version: "2.0.87", date: "21 October 2026", headline: "Battle: a growing battlefield", items: [
            "For soldiers, tanks and helicopters the battlefield now starts small (40% of its radius) and grows with every wave until it is the full size at wave 7. A message tells you when it grows; at the edge you get a warning.",
            "The host decides the size and tells everyone each wave, so all players share the same field, and players who join later get the current size. Jets keep the full battlefield.",
            "The landing map shows the current play area as a white circle.",
        ]),
        ReleaseNote(version: "2.0.86", date: "21 October 2026", headline: "Battle: parachute start with a map, and a military van", items: [
            "Soldier battles now start with a parachute jump from the bus: a map shows the battlefield, you click where to land (25 seconds, then it jumps for you), float down and steer a little with W A S D.",
            "A military van waits beside you when you land. Walk up and press E to get in: W/S drive, A/D steer, Shift boost (up to about 115 km/h), E to get out when stopped. Other players see your van, parked or driving.",
        ]),
        ReleaseNote(version: "2.0.85", date: "21 October 2026", headline: "Battle: land a helicopter, get out, and RPGs", items: [
            "New Helicopter vehicle (an Apache): land and stop, press E to step out as a soldier, and press E beside it to climb back in. Other players see it parked. If your soldier is lost you get a new helicopter in the same wave.",
            "Soldiers now carry an RPG: press 2 for the RPG (a big rocket that kills a soldier outright, 4 at a time, 2 more each wave) and 1 for the rifle.",
            "Enemy soldiers carry RPGs too. From wave 3 one in each squad fires rockets at you or your low-flying helicopter, and helicopter waves now include squads on foot.",
        ]),
        ReleaseNote(version: "2.0.84", date: "21 October 2026", headline: "Notch popups follow your accent colour", items: [
            "The calendar countdown (\"French in 10m\"), message popups and Clipboard Link popups beside the closed notch now use the accent colour you chose in Settings → Appearance instead of a fixed teal.",
            "Battle: the lock button (T) now also locks on to ground targets: bases, tanks, guns, trucks and fuel depots.",
            "Battle: new guided missiles (G): you fly the missile with the mouse or arrows while your plane flies itself, then detonate it with Space, a click or G. Two per round; in shared battles for now only the host can use them.",
        ]),
        ReleaseNote(version: "2.0.83", date: "21 October 2026", headline: "Battle: online by default, exact bombs and a lock button", items: [
            "Battle now puts you in an open game: press Start and you join the wave being played, or open one if nobody is there. Single player still opens your own game and shows its room code so others can join any time.",
            "You must type your name before starting; it shows above you and in the player list. Players are labelled before the computer fighters.",
            "In shared battles the game keeps running while the notch is closed. Players can vote to pause the round (press U) and vote again to play on.",
            "Soldier: aim with the cursor. The crosshair follows it and the view turns when the cursor reaches the screen edge; in the scope the cursor turns the view slowly.",
            "Bombs land exactly on the yellow diamond where it was when you pressed B, a quick tap always drops one, and Easy and Automatic snap to a target within 45 m.",
            "New lock button (T): lock on to the fighter nearest your nose and keep it locked until you press T again.",
            "Pro: the plane now turns itself back when it heads out of the battlefield (from about 85% of the radius, earlier when fast).",
            "Mac: Keep Awake (Lid Closed) can switch itself off after a time you type in hours, minutes and seconds (numbers only).",
        ]),
        ReleaseNote(version: "2.0.82", date: "21 October 2026", headline: "Battle: eject works in shared battles", items: [
            "Eject (J) now also works in shared battles with friends, and it always tells you what is stopping it (not in a jet, already on foot, the jet already crashed) instead of doing nothing.",
        ]),
        ReleaseNote(version: "2.0.81", date: "21 October 2026", headline: "Battle: eject, parachute and rifle", items: [
            "Eject: a new button (or J) in the Battle jets. The jet goes down in flames and you float down on a parachute, then fight on foot with the rifle. When the jet is badly damaged or on fire the screen says EJECT: PRESS J. A jet that crashes and stops now lets you climb out and keep fighting on foot. If the pilot is lost on foot, a new jet comes back in the same wave.",
            "Ramming works: flying low into a ground target destroys it (at a cost to your jet), as hitting an enemy fighter already does.",
            "Two small buttons by the ? button turn spoken calls (Pull up, ATC) and TCAS traffic calls on or off while you fly. TCAS is on by default and has its own switch in the pause menu settings (a reply to the Pull up request).",
            "Fixed the vote card in shared battles: clicks on it no longer fire your guns, and U now opens it without the key leaking to the game.",
        ]),
        ReleaseNote(version: "2.0.80", date: "21 October 2026", headline: "Battle: fighters fly like jets", items: [
            "Easy and Automatic fighters now bank into their turns: the jet leans in and levels out instead of snapping left and right, and the turn gets wider at high speed.",
            "Diving is much quicker: the F-16 and F-15 can now go down about three times as fast as they climb, and a hard bank lets the nose sag a little.",
            "Q quick turn now ends after exactly 180°. Airliners respond faster to the controls.",
            "Smoother game: scenery builds faster, sound updates less often, and slow computers draw fewer pixels instead of flying in slow motion.",
        ]),
        ReleaseNote(version: "2.0.79", date: "20 October 2026", headline: "Battle: Soldier on foot, two new planes", items: [
            "New Soldier vehicle: walk, run, strafe and crouch with mouse look, a first- or third-person view (C), and a low-poly soldier avatar.",
            "The rifle has 30-round magazines (R reloads), a 4x and 10x scope on right-click or Z with range marks for bullet drop, a rifle sway that settles when still or crouched, and grenades on G.",
            "Enemy riflemen march at you in squads, stop to shoot and miss a lot. Your rifle does twice their damage. Multiplayer works: other players see your soldier, teammates are green.",
            "New war planes: the Interceptor (fastest, 12 missiles, no bombs) and the Heavy Striker (16 bombs, tough, slow to turn).",
            "The bomb countdown is smaller and no longer covers your plane. In Pro, a plane that leaves the battlefield now turns back by itself.",
        ]),
        ReleaseNote(version: "2.0.78", date: "20 October 2026", headline: "Battle: lock-on, descending and teammates", items: [
            "Fixed planes refusing to go down: the pull-up assist now only steps in when you are about to hit the ground, and diving is faster in Easy and Automatic.",
            "Lock-on is clearer: a box and a filling ring on the target, LOCK: PRESS N when a missile can fire, and the lock stays on while the target is roughly ahead.",
            "Teammates show in bright green with a star; players you are fighting show in red.",
            "New notifications (Notifications add-on) pop up beside the closed notch with the sender or app name.",
        ]),
        ReleaseNote(version: "2.0.77", date: "20 October 2026", headline: "Battle is easier to fly and fight", items: [
            "Easy and Automatic now fly arcade style: quick, smooth turns (about 50°/s in the F-16), steady climbs, no stalls and no snapped wings. Press Q for a quick 180° turn (3 s cooldown). Pro keeps the full flight model.",
            "Enemies miss more and fire shorter bursts from farther away; flak is less accurate and half damage in Easy and Automatic.",
            "Enemy bases now stand in a row straight ahead (500–700 m apart). The battlefields are bigger and the edge is gentler: a warning at 85%, 12 s before any damage, and Easy nudges you back.",
        ]),
        ReleaseNote(version: "2.0.76", date: "19 October 2026", headline: "Shift boost for Battle tanks", items: [
            "Hold Shift while driving a tank in Battle to boost its acceleration and raise its top speed from 13 to 20 m/s. The wave briefing now shows the boost control.",
        ]),
        ReleaseNote(version: "2.0.75", date: "19 October 2026", headline: "Battle, Plane and Games, easier to use", items: [
            "Battle keeps fighter wings sturdy and lets you turn off over-G blackout and stress. The self-destruct button respawns you in the same wave without losing kills or score; the red boundary warning and mouse aim ring stay visible and useful.",
            "Plane can open full screen with the menu button or F11. The Games tab adds play-money Texas Hold’em against the computer.",
            "Claude Usage now scrolls inside smaller windows. The Gemini model picker ignores duplicate models and safely discards stale refreshes.",
        ]),
        ReleaseNote(version: "2.0.74", date: "19 October 2026", headline: "Battle is clearer and sturdier", items: [
            "Battle aircraft no longer lose wings to over-G, overspeed or wingtip scrapes; speed and load are capped, while a hard nose-first crash remains fatal.",
            "Easy and Automatic warn and help pull up near the ground; Pro gets a low-altitude warning. Enemy markers, smoke trails, wave objectives and briefings make the battle easier to read.",
            "Fixed multiplayer wave progression getting stuck on wave 1.",
        ]),
        ReleaseNote(version: "2.0.72", date: "19 October 2026", headline: "Battle with friends", items: [
            "Host a game in Battle and share the 6-letter code, or join a friend's. It works on the same Wi-Fi or far apart, and Mac and Windows can play together.",
            "Co-op against the computer or Fight each other, with a vote (press U) to change the match. If you are shot down you come back after five seconds.",
        ]),
        ReleaseNote(version: "2.0.71", date: "19 October 2026", headline: "Battle: a tank, flat battlefields and Automatic flying", items: [
            "Air War is now Battle: pick a vehicle (fighter, gunship, bomber or a tank you drive), one of three flat battlefields, and Automatic, Easy or Pro controls.",
            "Co-op or Fight, and enemies on or off for target practice. The battle screen is simpler.",
        ]),
        ReleaseNote(version: "2.0.70", date: "19 October 2026", headline: "Plane controls made clear, and the game is kept", items: [
            "Every Plane mode now tells you what to press: a card at the start of each flight (press ? to see it again), a How to play box in the menu and a full list in the Controls tab.",
            "Air War: Space or a click fires, B bombs, N a missile, L flares, with clickable weapon buttons.",
            "The Plane game no longer resets when you close the notch or switch tab: it pauses and picks up where you left off.",
        ]),
        ReleaseNote(version: "2.0.69", date: "19 October 2026", headline: "Air War: bombers, bombs and dogfights", items: [
            "A new Plane mode: bomb tanks, bunkers and AA guns and shoot down enemy fighters in waves, with a computer wingman or against computer aces.",
            "Bombs fall realistically with a bombsight; Enter or click fires the cannon, Z bombs, N a missile, L flares.",
            "New aircraft: the B-52 heavy bomber with tail gunners, and the A-10 gunship.",
        ]),
        ReleaseNote(version: "2.0.68", date: "19 October 2026", headline: "Claude usage animates the closed notch", items: [
            "Every percent your 5-hour or weekly use goes up, the closed notch pulses and shows how much is left of both.",
            "Claude usage refreshes every minute in the background and when the Mac wakes, so it no longer goes stale.",
        ]),
        ReleaseNote(version: "2.0.66", date: "16 October 2026", headline: "Blackjack: no more empty bank", items: [
            "Fixed Blackjack getting stuck at a bank of 0 after losing everything and quitting: the table now refills to 500 chips when you open it, so you can always deal.",
        ]),
        ReleaseNote(version: "2.0.65", date: "14 October 2026", headline: "Smoother, and kinder to Reduce Motion", items: [
            "Reordering modules, the tour, theme choices, Home and Claude usage now settle without a bounce and switch to a quick fade when Reduce Motion is on.",
            "The website responds to a tap straight away, follows Reduce Transparency and Increase Contrast, and the chat panel opens from its button.",
        ]),
        ReleaseNote(version: "2.0.64", date: "14 October 2026", headline: "Printer Status: the printer's camera", items: [
            "Printer Status has a Camera card. For P1 and A1 printers (the A1 mini, for example) Open camera shows the live picture from the printer, over your own network: nothing goes through the internet or any server, and nothing is saved.",
            "The X1, P2 and H2 printers send video this app cannot play yet, so for those the card offers Copy video address to open in VLC (switch on LAN Only Liveview on the printer first).",
            "This is based on what the community has documented and was tested against a simulated printer, not a real one: please tell us how it goes.",
        ]),
        ReleaseNote(version: "2.0.63", date: "14 October 2026", headline: "Printer Status: find your printers again any time", items: [
            "After signing in with your Bambu account, a new Find printers on my account button lists the printers again, using the saved sign-in, so you never have to sign out and in to add one. If you are signed in with nothing added yet, the list appears by itself.",
        ]),
        ReleaseNote(version: "2.0.62", date: "14 October 2026", headline: "Plane: Clean start, and a security pass", items: [
            "Plane: a Clean start switch on the flight simulator's home screen. You spawn on the runway with the battery, beacon and engine off and do the whole start-up yourself (Y battery, O beacon, S throttle idle, I engine, then flaps, gear and brake), with the checklist on screen walking you through it. Off, you spawn ready to roll.",
            "Hardening from a full review: the shared-flying relay is rate-limited and only shows pilots in the same part of the world, other pilots' data is validated, the Bambu sign-in is stricter about redirects, sign-out and retries, and a few smaller fixes.",
        ]),
        ReleaseNote(version: "2.0.61", date: "14 October 2026", headline: "Printer Status: sign in without a password", items: [
            "If you sign in to Bambu with Google, Apple or Facebook, use Email me a code instead: enter the same email and type the six-digit code Bambu sends. No password needed.",
        ]),
        ReleaseNote(version: "2.0.60", date: "14 October 2026", headline: "Printer Status: watch your Bambu printers without LAN Mode", items: [
            "Printer Status can now sign in with your Bambu account instead of LAN Mode, so the Bambu Handy app and the printer's cloud features keep working. Your password goes only to Bambu and is never saved; only the sign-in token Bambu returns is kept, in an owner-only file, and signing out deletes it.",
            "Printers on the account are added with one click. Bambu has no official way to do this, so if it stops working, LAN Mode still does.",
        ]),
        ReleaseNote(version: "2.0.59", date: "14 October 2026", headline: "Printer Status: a clear note about LAN Mode", items: [
            "Printer Status now says plainly that LAN Mode switches off the printer's cloud features (Bambu Handy, remote printing, print history), and that some printers may connect without it, so you can try adding the printer first.",
        ]),
        ReleaseNote(version: "2.0.58", date: "14 October 2026", headline: "Plane: fly with other Notch pilots, a step-by-step procedure, glowing lights at night", items: [
            "Plane: Fly with others (off until you turn it on) shows other Notch pilots in the sky with their callsigns. It sends only your callsign, aircraft and position, with a random id and no account.",
            "Plane: a step-by-step procedure for each phase (before take-off, climb-out, approach, landing roll): the next step is highlighted and each ticks itself off.",
            "Plane: runway, helipad and airfield lights, and your own aircraft's lights, glow properly at night.",
        ]),
        ReleaseNote(version: "2.0.57", date: "14 October 2026", headline: "Plane: messages fit the screen", items: [
            "Plane: the take-off and landing configuration warnings are shorter, and long on-screen messages now wrap instead of running off the edge.",
        ]),
        ReleaseNote(version: "2.0.56", date: "14 October 2026", headline: "Plane: cold-and-dark start, air traffic control, night and fog", items: [
            "Plane: no more apron or gate start: every flight begins on a runway, which ended the glitches on the aprons.",
            "Plane: turn on Cold and dark start in Controls, then run the checklist (shown on screen, T hides it) and start the engine with I.",
            "Plane: air traffic control calls out take-off, approach and landing clearances (spoken, switch in Controls), and the ILS is cleared by the tower.",
            "Plane: choose Dawn, Day, Dusk or Night, and Clear, Haze or Fog, in the weather panel.",
        ]),
        ReleaseNote(version: "2.0.55", date: "14 October 2026", headline: "Plane: ILS approaches, wider taxiways, no more tipping over", items: [
            "Plane: instrument landing system on every runway. Line up with a runway within 30 km and an ILS box shows the runway, distance and the localiser and glideslope needles. Press J and the autopilot flies the approach down to 45 m, with tower calls; gear and flaps stay yours.",
            "Plane: the taxiways at the home airfield are twice as wide, so big jets and fighters no longer drop a wheel onto the grass, and turning on the ground is limited so a fast turn can no longer tip a jet over.",
            "Plane: the autopilot now holds its speed properly.",
        ]),
        ReleaseNote(version: "2.0.54", date: "14 October 2026", headline: "Plane: autopilot, solid aprons and visible wheels on traffic", items: [
            "Plane: an autopilot for fixed-wing aircraft. Press K in the air to hold your heading, height and speed; , and . turn it 5 degrees, [ and ] change height by 50 m, and moving the stick or K hands the controls back.",
            "Plane: the aprons at the new airfields count as paved ground now, like the runway, so the nose wheel no longer sinks in and breaks when you turn sharply there.",
            "Plane: other aircraft show their wheels when they are low.",
        ]),
        ReleaseNote(version: "2.0.53", date: "14 October 2026", headline: "Plane: no more crash on take-off start, ground crew and traffic; your feedback", items: [
            "Plane: fighters (F-15, F-22, Su-27 and others) no longer crash into the runway the moment a flight starts: the start height now matches each model's size, and helicopters stay put on their pad until you lift off.",
            "Plane: airliners start at the gate by default, where the ground crew works (1 refuel, 2 catering, 3 baggage, 4 pushback), and other aircraft cross the sky with markers, traffic call-outs, close calls and mid-air collisions that bring both down. Flap configuration errors are called out.",
            "A feedback card now appears in the open notch about every three to four weeks (Not now skips it), and Settings → Help & Feedback can count this Mac anonymously (off until you say yes).",
        ]),
        ReleaseNote(version: "2.0.52", date: "14 October 2026", headline: "A much bigger Plane map, and a security pass", items: [
            "Plane: four new airfields (Seaside on the coast, and Coral Island, Palm Atoll and Lighthouse Cay on islands in the southern sea), each with a runway, hangar, windsock and helipad. Choose where Free Flight starts, and the screen shows the nearest airfield and which way it is.",
            "Hardening from a full code review: links like notchapple://keepawake can no longer crash the app, a bad read of the saved-keys file can no longer wipe your keys, restored settings backups can't redirect your Home Assistant, and PairDrop files are limited in size and marked as downloaded.",
        ]),
        ReleaseNote(version: "2.0.51", date: "14 October 2026", headline: "Updates work again, and helicopters fly properly", items: [
            "Update checks no longer fail with \"Couldn't reach GitHub\": they read a small file from the website first, so a busy shared network can't use up GitHub's hourly limit.",
            "Helicopters rewritten: the stick leans the helicopter (right goes right, up goes forward), the collective stays where you leave it, hover is steady, the tail rotor is calmer, and the blades are drawn properly.",
            "Helicopters start on a helipad (there is one at the airfield and one on the mountain plateau), with new challenges: Hover steady, On the H, Top of the world.",
            "Fixes the mountain strip challenge never showing when you flew in rather than took off. The Bambu tab is now called Printer Status, with clear setup steps.",
        ]),
        ReleaseNote(version: "2.0.50", date: "13 October 2026", headline: "Bambu Lab printers, and helicopter emergencies", items: [
            "New Bambu Lab tab: watch your 3D printer on your Wi-Fi, with status colours (green printing, yellow paused, blue idle, gray offline), progress, time left and live nozzle and bed temperatures, and it shows beside the notch while a print runs.",
            "A red glow, a notification and a sound if a heater runs too hot or the hotend creeps hot; a soft sound and tap when a print pauses, finishes or fails. The printer's certificate is remembered on first connection and a different one is refused.",
            "Plane: press H in a helicopter for an emergency landing (it levels out and sets down gently), with a helicopter HUD. A Flight Simulator item in the menu-bar menu launches or pauses the game.",
            "Fixes a crash that could happen while a small overlay window resized. The app is now written Notch Apple everywhere.",
        ]),
        ReleaseNote(version: "2.0.49", date: "10 October 2026", headline: "Plane: weather, touchdowns and crashes", items: [
            "New Weather panel in the Plane menu: 0–90 kt crosswind, headwind or tailwind, and turbulence from none to extreme, with presets.",
            "Far more realistic touchdowns: oleo struts, tyre side forces, spin-up smoke, skids and burst tyres, tilting bogies, reverse thrust on X, and a rating for every landing.",
            "Even more realistic crashes: the plane breaks into sections, skips across the ground, burns only when a tank tears, and the report says what broke.",
        ]),
        ReleaseNote(version: "2.0.48", date: "10 October 2026", headline: "Six more fighter jets", items: [
            "Plane: the F-16 Falcon, F-15 Eagle, F/A-18 Hornet, Eurofighter Typhoon, F-22 Raptor and Sukhoi Su-27 join the F-35, each with its own wing, tail and colours, afterburner and retractable gear.",
            "Plane: press F again after the last flap setting and the flaps come back up.",
        ]),
        ReleaseNote(version: "2.0.47", date: "10 October 2026", headline: "Plane Sim: far more realistic", items: [
            "Realistic flying: stalls and spins, wind and turbulence, g-limits, gear that bounces on a hard landing.",
            "Crashes like real life: gear collapse, belly slides, wings shearing off, fireballs, debris and a wreck that tumbles, with a crash report.",
            "A new, bigger island world with mountains, forests, towns and a proper airfield with approach and PAPI lights.",
            "Seven new modern aircraft: SR22, PC-12, Citation, E175, A220, 787 and the F-35. Better models for all planes.",
        ]),
        ReleaseNote(version: "2.0.46", date: "10 October 2026", headline: "Drop zones as cards", items: [
            "The Shelf, Convert and Share drop zones are now cards with an icon, \"Drop a file here\" and \"or click to browse\". As you drag a file near they lean towards it and say \"Bring it closer\", then \"Let go to add it\" when you are over them.",
        ]),
        ReleaseNote(version: "2.0.45", date: "10 October 2026", headline: "Files can reach the notch", items: [
            "Dragging a file no longer slides underneath the notch: while you drag, the notch steps below the dragging layer so it can take the drop (it goes back up when you let go).",
        ]),
        ReleaseNote(version: "2.0.44", date: "10 October 2026", headline: "Drop anywhere on the open notch", items: [
            "A file dropped anywhere on the open notch (not only inside a tab's drop area) goes to the Shelf, or to Convert when that tab is showing.",
        ]),
        ReleaseNote(version: "2.0.43", date: "10 October 2026", headline: "Dragging a file to the notch, for real", items: [
            "Drag any file (from a Finder window or the desktop) to the top centre of the screen and the notch opens for the drop. The 2.0.38 version never fired, because macOS doesn't send mouse events to other apps during a drag; it now watches the pointer instead.",
        ]),
        ReleaseNote(version: "2.0.42", date: "10 October 2026", headline: "Drops work again", items: [
            "Dropping files on the Shelf, Convert and the other drop areas works again (2.0.37's new drop handling stopped them registering).",
        ]),
        ReleaseNote(version: "2.0.41", date: "10 October 2026", headline: "Cassette mode redone, and a pin that holds", items: [
            "Cassette mode: the tape is now the big centre of the Now Playing tab with the controls beside it, and Settings → Extras has a switch so it stays on (or off) until you change it.",
            "A pinned notch now only closes when you close it (Esc, the close button, the shortcut): clicking the desktop, switching apps or swiping no longer closes it.",
        ]),
        ReleaseNote(version: "2.0.40", date: "10 October 2026", headline: "The AI provider picker", items: [
            "The AI tab's provider list is now a searchable picker with a preview of each provider, like the model picker beside it.",
        ]),
        ReleaseNote(version: "2.0.39", date: "10 October 2026", headline: "Cassette mode on the Now Playing tab", items: [
            "The Now Playing tab has a tape button beside Open Player: it swaps the cover for a cassette whose reels turn while it plays.",
        ]),
        ReleaseNote(version: "2.0.38", date: "10 October 2026", headline: "Dragging files to the notch", items: [
            "Dragging a file to the top centre of the screen now opens the notch even when its own drop area is hidden or covered, so the file can be dropped straight onto the Shelf.",
        ]),
        ReleaseNote(version: "2.0.37", date: "10 October 2026", headline: "A nicer feel, and two card games", items: [
            "Drop zones lean towards your file like a magnet: the Shelf, Convert, Share, Launcher, Wallpaper and the AI tab.",
            "Clearing the Shelf or finished to-dos is now press-and-hold, with an Undo that counts down.",
            "AI tab: a searchable model picker with a preview of each model.",
            "Music: cassette mode, a tape whose reels turn while it plays.",
            "Games: Blackjack and Solitaire.",
        ]),
        ReleaseNote(version: "2.0.36", date: "10 October 2026", headline: "A bigger Plane world, and the world leaderboard", items: [
            "Plane: the map is about three times bigger, with plains, ranges and sea. Pick where in the world you fly (Dubai, London, Paris, New York, Tokyo, Sydney, Cairo, San Francisco) or press My location, or type a city or country. Each place has its landmark beside the runway.",
            "Plane: a World leaderboard. Tick 🌍 when you save a score to share your name, plane and score; see everyone's by challenge, all time or this week.",
        ]),
        ReleaseNote(version: "2.0.35", date: "10 October 2026", headline: "Live wallpaper", items: [
            "New Wallpaper tab (Pro): play your own video (up to 60 seconds, up to 4K) or a free NASA clip as your desktop wallpaper, on every display.",
            "It pauses on battery, in Low Power Mode, on sleep or lock, and when windows cover it. The lock screen shows a still from the video.",
        ]),
        ReleaseNote(version: "2.0.34", date: "9 October 2026", headline: "Notch Apple AI, included with Pro", items: [
            "Settings → AI → Notch Apple AI (included): ask without setting up any key. Pro gets 60 messages a day, Ultimate 200. Your own keys still work with no limit.",
        ]),
        ReleaseNote(version: "2.0.33", date: "9 October 2026", headline: "Ultimate modules go private, radar fits", items: [
            "The Ultimate modules (Convert, Smart Home, Claude usage, Do It, Purge) are built into official releases only; nothing changes for you.",
            "Flight Radar's header fits on the Mac: the range is a small menu beside Refresh.",
        ]),
        ReleaseNote(version: "2.0.32", date: "9 October 2026", headline: "A new licence, and premium sounds from the server", items: [
            "Notch Apple's code is now source-available (copyright Aditya Jain): you can read and build it, but not resell it or unlock the paid features without a key. Earlier versions stay MIT.",
            "Four premium Klick sounds (Pro) download from the licence server with your key: Cherry MX Black, Gateron Ink, Alps and Buckling spring.",
            "Clipboard Link now checks your Ultimate key with the server; update both devices to keep linking.",
        ]),
        ReleaseNote(version: "2.0.31", date: "9 October 2026", headline: "Do It, and lyrics on the side of your screen", items: [
            "Do It (Ultimate): tell the AI what to do and it does it on your screen, step by step. Start and Stop, asks before anything risky, Ctrl+Option+Esc stops it from any app.",
            "Now Playing: Lyrics on screen (Pro) floats the synced lyrics along the side of your screen while music plays.",
        ]),
        ReleaseNote(version: "2.0.30", date: "9 October 2026", headline: "GPWS callouts, and games that fit", items: [
            "Plane: the airliners now speak realistic GPWS warnings and radio-altimeter callouts (Sink rate, Terrain, Pull up, Minimums, Retard…). Switch it off in Games → Plane → Controls.",
            "The Games list scrolls and keeps the Sound switch in view, so nothing is cut off in the notch.",
        ]),
        ReleaseNote(version: "2.0.29", date: "9 October 2026", headline: "Flight Radar, Airbus and landing gear", items: [
            "New Flight Radar tab: a round radar of every aircraft around you, live, with callsign, type, height and speed. It uses your location rounded to about 1 km and only asks while the tab is open.",
            "Plane game: Airbus A320, A350 and A380, and a gear lever (G) on the airliners with gear lights, a too-low warning and belly landings if you forget.",
        ]),
        ReleaseNote(version: "2.0.28", date: "9 October 2026", headline: "Plane: a proper cockpit", items: [
            "Round airspeed and altimeter dials that change with the aircraft, plus an engine gauge (rpm or jet N1), fuel and flaps position.",
            "Engines sound like what they are: piston, or a spooling jet. Wind, tyres, stall horn and overspeed warning too.",
            "Tail strikes: rotate too steeply and the tail scrapes, damaging it. Flaps step in notches, you can run out of fuel, and airliners call out Rotate.",
        ]),
        ReleaseNote(version: "2.0.27", date: "9 October 2026", headline: "Updates once a week, if you want", items: [
            "New option: Update at most once a week. Off by default. On, Notch Apple stops announcing every release and asks about the newest update once a week; required security updates still appear straight away.",
            "It is switched on or off in this card, in Settings → Notch and in Settings → Updates.",
        ]),
        ReleaseNote(version: "2.0.26", date: "9 October 2026", headline: "Top bar you choose, ⌘E and ⌘J", items: [
            "The always-there buttons sit in a bordered group, and you choose which to keep (Settings → Notch).",
            "⌘E opens and closes the notch; ⌘J hides and shows it. Swipe up on the top bar closes it.",
            "Tools are tidy tiles you tap to open. Settings opens on the desktop you are on.",
        ]),
        ReleaseNote(version: "2.0.25", date: "9 October 2026", headline: "Klick: a Mechanical sound", items: [
            "Klick has a new Mechanical sound: the classic clacky keyboard, with a sharp click, a hard clack and a crisp release.",
        ]),
        ReleaseNote(version: "2.0.23", date: "9 October 2026", headline: "Coffee button, tidier Tools, Convert drops", items: [
            "New coffee button beside the pin: click it to keep your Mac awake until you click it again.",
            "Tools: the two Keep Awake cards are one, with a switch and the time limits and lid-closed option under Options. Three roomy cards instead of four.",
            "Convert: dragging a file onto the notch now keeps the Convert tab (it used to jump to the Shelf), and a Shelf file has Convert… in its menu.",
        ]),
        ReleaseNote(version: "2.0.22", date: "9 October 2026", headline: "Convert: turn any file into another kind", items: [
            "Convert (Ultimate): drop files and turn them into another kind: PPTX to PDF, HEIC to JPG, Word to PDF, MOV to MP4, Excel to CSV, PDF to pictures and more. Saved next to the original.",
            "Pictures can be combined into one PDF, and Make them all sets the same target for every file.",
        ]),
        ReleaseNote(version: "2.0.21", date: "9 October 2026", headline: "Klick asks for the permission it needs", items: [
            "Klick asks for Input Monitoring as well as Accessibility, and shows which one is missing.",
        ]),
        ReleaseNote(version: "2.0.20", date: "9 October 2026", headline: "Klick, and Plane controls that climb when you go up", items: [
            "Klick (Pro): mechanical keyboard sounds as you type, in any app. Eight sounds, each with its own volume, and an on / off switch.",
            "Plane: cursor up (or ↑) now climbs, the mouse steers inside a small ring so it never runs off the notch, and keys always reach the game.",
        ]),
        ReleaseNote(version: "2.0.19", date: "9 October 2026", headline: "Notch Apple opens again", items: [
            "Fixed a crash at launch in 2.0.17 and 2.0.18.",
        ]),
        ReleaseNote(version: "2.0.18", date: "9 October 2026", headline: "Lid-closed Keep Awake asks only when used", items: [
            "The password prompt appears only when you flip the lid-closed switch, and cancelling doesn't bring it back until you flip it again.",
        ]),
        ReleaseNote(version: "2.0.17", date: "9 October 2026", headline: "Keep Awake with the lid closed", items: [
            "New tool: Keep Awake (Lid Closed) keeps your Mac running with the lid shut. It asks for your password, turns off under 15% battery and when Notch Apple quits.",
        ]),
        ReleaseNote(version: "2.0.16", date: "9 October 2026", headline: "⌥A turns the keyboard light off too", items: [
            "Option+A now takes the keyboard backlight to zero with the screen, and restores both.",
            "Settings has a Reset keyboard brightness button in case the backlight is ever left dark.",
        ]),
        ReleaseNote(version: "2.0.15", date: "9 October 2026", headline: "Edit Home in the notch, AirDrop rebuilt", items: [
            "Tap the sliders button on Home to move, resize, collapse, remove or add widgets without going to Settings.",
            "AirDrop was rebuilt so its picker opens reliably, with an Open AirDrop window fallback.",
            "Scrolling up and down now does the same as scrolling left and right.",
        ]),
        ReleaseNote(version: "2.0.14", date: "9 October 2026", headline: "PairDrop can be found, and talks to Windows", items: [
            "PairDrop now runs from launch, so other devices can send to this Mac without the Share tab being open, and a notification says when something arrives.",
            "The Windows app has a matching PairDrop: Mac and Windows can send files and chat to each other.",
        ]),
        ReleaseNote(version: "2.0.12", date: "8 October 2026", headline: "Plane: crashes, failures and a bigger world", items: [
            "Fixed: the plane kept rolling right when the cursor rested off-centre. The mouse is now a self-centring stick, and hands off the wings level themselves.",
            "Wings tear off when they hit trees, buildings or the ground; big impacts break the plane apart. Engine failures, bird strikes, overspeed, over-G and belly landings.",
            "Hills, forests, snowy mountains, a river canyon, a plateau strip, a wind farm and a town, plus five new challenges.",
        ]),
        ReleaseNote(version: "2.0.11", date: "8 October 2026", headline: "Fly the plane with the mouse", items: [
            "Mouse steering, a bigger Controls tab, and new aircraft: Cessna 172, Piper PA-28 and Boeing 737, 747 and 777.",
            "The notch grows while the Plane game is open.",
        ]),
        ReleaseNote(version: "2.0.9", date: "8 October 2026", headline: "Fly a plane, pan your music", items: [
            "Games → Plane: a 3D flight game. Pick one of four planes and fly Hoop Rush, a Time Trial, a Landing challenge or Free Flight, with challenges and a leaderboard.",
            "Now Playing has a speaker balance slider: slide left for the left speaker, right for the right.",
            "Click the song in Now Playing for a Spotify-style lyrics view with the cover and a progress bar.",
        ]),
        ReleaseNote(version: "2.0.8", date: "8 October 2026", headline: "Tennis sized to your notch", items: [
            "The Tennis tab is laid out from the notch's real width.",
        ]),
        ReleaseNote(version: "2.0.7", date: "8 October 2026", headline: "Tennis fits the notch", items: [
            "The draw and singles/doubles buttons wrap when space is tight, so the week controls and favourite players are never cut off.",
        ]),
        ReleaseNote(version: "2.0.6", date: "8 October 2026", headline: "Required fix: the notch always closes", items: [
            "Pinning no longer keeps the notch open for good: the pin lasts until you close it, so clicking outside closes the notch again.",
            "Every notch screen has a close button, including the lock, update and tour screens. Clicking in Settings closes the notch too.",
            "The hide shortcut is now ⌃⌥O instead of ⌘O, so ⌘O opens files in other apps again.",
            "The Non-Necessities tab no longer shows twice.",
        ]),
        ReleaseNote(version: "2.0.5", date: "8 October 2026", headline: "Tennis in the notch", items: [
            "A new Tennis tab, on for everyone: every ATP and WTA match of the week with live set scores, in Men, Women and Mixed tabs.",
            "Grand Slams are painted red. Step back a week at a time, or jump to any of the last four Grand Slams.",
            "The ATP and WTA top 20, and favourite players: star them and their live score shows beside the notch while they play.",
        ]),
        ReleaseNote(version: "2.0.4", date: "8 October 2026", headline: "Updates ask first", items: [
            "A new version is now a request with Update or Skip for now, and the screen lists what is in it. Only a release marked compulsory forces the update.",
        ]),
        ReleaseNote(version: "2.0.3", date: "8 October 2026", headline: "Connect to Claude renews an expired sign-in", items: [
            "When Claude Code\'s saved sign-in has expired, Connect asks Claude Code to renew it and connects by itself.",
        ]),
        ReleaseNote(version: "2.0.2", date: "8 October 2026", headline: "A To-Do widget, widget Home by default, and Connect to Claude fixed", items: [
            "A To-Do widget on Home with Quick Add built in: type a task and a time, add !!! for high priority. High priority is red and sits at the top.",
            "Home opens as the widget page for everyone, with Clipboard, Now Playing and Notes cards.",
            "Connect to Claude shows progress and errors, keeps the macOS prompt visible, and can sign you in to Claude Code.",
        ]),
        ReleaseNote(version: "2.0.1", date: "8 October 2026", headline: "One clear latest version", items: [
            "A withdrawn 2.0.0 had muddled the version order. 2.0.1 is above every earlier release, so every copy updates normally. Everything from 1.34.0 to 1.34.10 is included.",
        ]),
        ReleaseNote(version: "1.34.10", date: "8 October 2026", headline: "Your day is back on Home", items: [
            "One thing today, pinned notes, countdowns and the full Up next list are back, in a Today card on Home.",
        ]),
        ReleaseNote(version: "1.34.9", date: "7 October 2026", headline: "Out-of-date copies must update", items: [
            "Notch Apple checks for the newest release in the background every 15 minutes, even with update notifications off. A copy that is not the newest must update before it works.",
            "A release can carry a security message that the update screen shows.",
        ]),
        ReleaseNote(version: "1.34.8", date: "7 October 2026", headline: "A required update that can't be dodged", items: [
            "When a release is marked required, Notch Apple remembers it, so blocking the internet afterwards does not lift it.",
            "Until the update is installed: the notch shows only the Update screen, paid features and most shortcuts are off, and notch badges stop.",
        ]),
        ReleaseNote(version: "1.34.7", date: "7 October 2026", headline: "Faster license suspension", items: [
            "A suspended license is noticed within about 10 minutes online (checked at launch, after sleep and every 10 minutes).",
            "A Mac that can't verify its license for 3 days pauses paid features until it is online again.",
        ]),
        ReleaseNote(version: "1.34.6", date: "7 October 2026", headline: "Suspended licenses stop within hours", items: [
            "A suspended or revoked license key is now noticed within hours, with no update needed: Notch Apple checks at launch, after sleep and every hour (at most every 6 hours).",
            "A Mac that has not been able to check for 30 days pauses paid features until it is online again.",
            "A brand-new install starts on the widget Home; people updating keep the Classic page until they choose in Settings → Modules & Layout.",
            "This is a required update: it brings the whole 1.34 set of changes to everyone.",
        ]),
        ReleaseNote(version: "1.34.5", date: "7 October 2026", headline: "Search finds features, and a better Claude usage tab", items: [
            "Settings search now finds features: type \"windows\" and Modules & Layout opens showing only Windows, highlighted, with a button to show everything again.",
            "Claude usage has a new look: a ring for each limit, Opus and Sonnet bars when Claude reports them, and a 30-day chart of your busiest point each day.",
            "Several Claude accounts: if Claude Code is signed in under more than one account, pick which to show and see the others at a glance.",
        ]),
        ReleaseNote(version: "1.34.4", date: "7 October 2026", headline: "Claude usage alerts and a run-out forecast", items: [
            "A notification when your real 5-hour session or week reaches 80% and again at 95% (Claude usage tab, on by default once connected).",
            "A line under each limit tells you when you would hit it at your current pace, if that is before it resets.",
        ]),
        ReleaseNote(version: "1.34.3", date: "7 October 2026", headline: "A notch that closes, and What's New that fits", items: [
            "The notch now closes when you swipe to another desktop or open Settings, instead of staying stuck open.",
            "What's New, the tour and update screens now stay inside the notch's edges instead of running out of space.",
        ]),
        ReleaseNote(version: "1.34.2", date: "7 October 2026", headline: "Claude usage connects again", items: [
            "Claude usage finds Claude Code's newer sign-in and reads your limits even when Anthropic's usage endpoint is off. Press Connect once after updating.",
        ]),
        ReleaseNote(version: "1.34.1", date: "7 October 2026", headline: "Classic Home is back, and PairDrop fixed", items: [
            "Settings → Modules & Layout → Home screen switches between Classic (weather, battery, next events) and Widgets, and you can reorder your Home widgets.",
            "File transfers in PairDrop now complete. 1.34.0 closed the connection after the first piece of every file.",
        ]),
        ReleaseNote(version: "1.34.0", date: "7 October 2026", headline: "A huge update for efficiency and a modular notch", items: [
            "Home replaces Today: Devices, Notifications and Quick Add always there; Clipboard, Now Playing and Quick Notes open on click.",
            "Claude usage as green, yellow and red lights for your 5-hour window and week, with a 5-second notch badge and Pin to Home.",
            "An algebra calculator and the Translator inside Tools; ten rarely-used tabs merged into Non-Necessities, placed your way in Settings → Modules & Layout.",
            "PairDrop rebuilt (any size, folders, progress, confirmed delivery), with private chat and a custom name.",
            "Connect to Claude in the Claude usage tab to see your real session and weekly limits.",
        ]),
        ReleaseNote(version: "1.33.2", date: "7 October 2026", headline: "Updating works from anywhere", items: [
            "Fixed the \"Can't write to …/AppTranslocation/…\" error: if Notch Apple was opened from the DMG or Downloads, the update now installs into Applications.",
        ]),
        ReleaseNote(version: "1.33.1", date: "7 October 2026", headline: "The patch log in the notch, and Gemini that switches model", items: [
            "After an update the notch opens on what changed, with a switch for each new optional feature and a Got it button. No separate window.",
            "If a Gemini request fails before answering, Notch Apple retries on the next Gemini model (up to four) and tells you with a short notice.",
        ]),
        ReleaseNote(version: "1.32.5", date: "7 October 2026", headline: "Option+A, update reminders, and no locked screen", items: [
            "Includes everything from 1.32.1 to 1.32.4, which never built. Option+A blacks out the screen and brings it back; update reminders come every 4th or 5th notch open; a window after updating lets you switch on new features; and the permission screen no longer blocks the notch.",
        ]),
        ReleaseNote(version: "1.32.4", date: "7 October 2026", headline: "No more locked screen", items: [
            "The required-permission screen is gone and the notch always shows your tabs. Turn on Accessibility in Settings → Permissions for the volume gauge, ⌥A and window snapping.",
        ]),
        ReleaseNote(version: "1.32.3", date: "7 October 2026", headline: "Update reminders", items: [
            "While an update is waiting, every 4th or 5th time you open the notch it offers Update or Skip for now. Required updates can't be skipped.",
        ]),
        ReleaseNote(version: "1.32.2", date: "7 October 2026", headline: "Required updates, and choose what to switch on", items: [
            "A release can be marked required: the open notch then shows only an Update now screen until you update. Settings and the menu bar still work.",
            "After updating, a window lists the new optional features with a switch for each, once.",
        ]),
        ReleaseNote(version: "1.32.1", date: "7 October 2026", headline: "Option+A screen blackout, and the Accessibility prompt fixed", items: [
            "Press Option+A to take the screen brightness to zero and again to bring it back. Switch it off in Settings if you type å.",
            "macOS keeps a stale Accessibility entry after each update, so Notch Apple kept asking even when it was switched on. It now clears that entry once per version and asks again, and the setup screen has an \"It's already on: fix it\" button.",
        ]),
        ReleaseNote(version: "1.30.3", date: "6 October 2026", headline: "Add your VPN app, and a required setup step", items: [
            "Your own VPN is now just \"add the app\": click VPN app in the VPN tab and pick Proton VPN, NordVPN, Mullvad, WireGuard or any other app. The power button opens it and turns green when your Mac has a VPN tunnel up. No addresses or passwords.",
            "The Accessibility permission is now a required first step. Until it is on, the open notch shows a short setup screen; the moment it is granted, the volume and brightness gauge starts, with no relaunch.",
        ]),
        ReleaseNote(version: "1.30.2", date: "6 October 2026", headline: "The notch is back at the top, and one pop-up at a time", items: [
            "Fixed the notch sitting below the top of the screen in 1.30.0 and 1.30.1. It is flush with the top edge again, and macOS can no longer push it under the menu bar.",
            "Fixed two volume or brightness pop-ups showing on top of each other: until Accessibility is allowed only the macOS pop-up shows; once it is, only the notch gauge shows.",
        ]),
        ReleaseNote(version: "1.30.1", date: "6 October 2026", headline: "Cookie Clicker unlocks", items: [
            "Cookie Clicker buildings now unlock as you bake: they show as locked goals first and open up as your total baked cookies grows.",
        ]),
        ReleaseNote(version: "1.30.0", date: "6 October 2026", headline: "A huge update", items: [
            "Claude Code status dot: a small dot beside the notch, green for 4 seconds when a Claude Code task finishes and yellow for 4 seconds when it needs your input or finishes with warnings or errors. Set it up in Settings → Notch Extras → Claude Code.",
            "A pin in the notch header keeps the notch open while you drag files in from Finder or the Desktop.",
            "A new VPN page: one big power button to connect or disconnect, a discreet server picker on the right, and your own custom VPNs (IKEv2, OpenVPN, WireGuard). The VPN badge is gone from the header.",
            "AirDrop drops now work anywhere on the AirDrop card, and Share can AirDrop text and code snippets (as text or as a file).",
            "Two new games: Cookie Clicker (click multipliers and auto-clickers, saved progress) and Runner, a fast arcade jumper.",
            "Live scores moved into the Sports tab. The old Live tab is now Parcels & Flights and is off by default.",
            "The notch stays put in full-screen apps, including on Macs without a hardware notch.",
        ]),
        ReleaseNote(version: "1.29.0", date: "6 October 2026", headline: "Lid Fold", items: [
            "Lid Fold folds your desktop like a closing laptop lid: it tilts, frosts and dims, then comes back. It is off by default. Turn it on in Settings → Lid Fold, then try Preview, the timed demo, or press ⌃⌥F to fold and hold.",
            "On a MacBook with a lid-angle sensor, “Follow the lid” folds the desktop as you close the screen and unfolds it as you reopen it. Macs without the sensor can still use Preview, the demo and the hotkey.",
            "A fold is always dismissible: click anywhere, press Esc or the hotkey. Every fold except the lid-following one also ends by itself, and any error, sleep, lock or display change removes it. Without Screen Recording it previews on a plain backdrop and captures nothing.",
            "Settings → About → Acknowledgements credits the open-source projects Lid Fold builds on, with their licences.",
        ]),
        ReleaseNote(version: "1.28.1", date: "5 October 2026", headline: "Smoother window switching", items: [
            "Switching tabs now has the Duo blur-morph too: the new page slides in from the side it sits on in the tab bar, coming into focus out of a blur, while the old page blurs and fades away. The pages overlap while they swap, so nothing jumps.",
        ]),
        ReleaseNote(version: "1.28.0", date: "5 October 2026", headline: "Arrange your tabs by dragging", items: [
            "The welcome tour now asks which tabs you want and lets you put them in order by dragging cards, with no up and down arrows. Click + to add a tab, ✕ to remove one, or drag it up to the exact spot you want. The other cards make room as you drag.",
            "The same drag-and-drop organizer replaces the arrows in Settings → Appearance (“Notch tabs and order”), and it uses the same switches as Settings → Modules, so there is only one list.",
            "The Purge tab is now a small menu: “Free up space” opens Purge, “Review removed apps” opens Purge's leftovers review, and if Purge isn't installed the tab asks whether you want to install it.",
        ]),
        ReleaseNote(version: "1.27.3", date: "5 October 2026", headline: "The Duo animation, done properly", items: [
            "The iPhone Duo open and close animation now works the way the Dynamic Island does: the notch grows out with a soft overshoot while what's inside comes into focus out of a blur, and on closing it blurs away quickly as the notch tucks back in with no bounce.",
        ]),
        ReleaseNote(version: "1.27.2", date: "5 October 2026", headline: "Duo animations and full-screen in Modules", items: [
            "“Use iPhone Duo animations” and “Keep the notch visible in full-screen apps” are now also at the top of Settings → Modules, so the notch's switches are in one place. They're still in Settings → Notch too, and both are on by default.",
        ]),
        ReleaseNote(version: "1.27.1", date: "5 October 2026", headline: "The notch stays visible in full-screen apps", items: [
            "“Keep the notch visible in full-screen apps” is now on by default, so the notch stays where it is when an app goes full screen (including on Macs without a hardware notch, like the base M1). Turn it off in Settings → Notch → Stepping aside if you'd rather it step aside.",
        ]),
        ReleaseNote(version: "1.27.0", date: "5 October 2026", headline: "Tidier Settings, a faster Snake and two new games", items: [
            "Settings is shorter. Permissions and Privacy share one entry, “Privacy & Permissions”: choose it and pick which one to open. Focus timer settings moved into Notch → Focus.",
            "Snake no longer drops or ignores quick taps: turns are queued in order (two per move), keys are read directly, the game runs off the main thread and the board is drawn as one fast canvas.",
            "New games: Breakout (mouse or ← → to move the paddle, three lives, faster levels) and Memory (repeat the pattern of lights, one more each round).",
            "Every game keeps its best score, and there is one Sound switch for all of them in the Games sidebar.",
        ]),
        ReleaseNote(version: "1.26.1", date: "5 October 2026", headline: "Purge instead of our own cleaner", items: [
            "The Ultimate Cache Cleaner tab is now the Purge tab. It opens the Purge app (a separate disk cleaner) from the notch, and links you to it if it isn't installed. Notch Apple no longer scans or deletes anything itself.",
            "Fixed: a two-finger sideways swipe over the tab bar used to scroll the tabs and also switch to the next one. It now only scrolls. If you liked switching by swipe, turn on Settings → Notch → Swipe on the tab bar switches tabs.",
        ]),
        ReleaseNote(version: "1.26.0", date: "5 October 2026", headline: "Duo animations, Cache Cleaner and full-screen notch", items: [
            "iPhone Duo animations (on by default): the panel springs out of the notch, the highlight slides between tabs as one shape and pages scale into place, like the Dynamic Island. Turn them off in Settings → Notch → Use iPhone Duo animations. Reduce Motion always wins.",
            "Ultimate: Cache Cleaner. Scans app caches, Xcode derived data, logs and old temporary files and clears them in one click. (Replaced by the Purge tab in 1.26.1.)",
            "Keep the notch visible in full-screen apps (Settings → Notch → Stepping aside): for Macs without a hardware notch, like the base M1, where the notch used to vanish when an app went full screen.",
            "The welcome tour's tab picker now also offers Translator, Mac Stats and Cache Cleaner, and what you pick there is what Settings → Modules shows.",
        ]),
        ReleaseNote(version: "1.25.0", date: "5 October 2026", headline: "Your own hot corners", items: [
            "Settings → Notch → Hot corners: push the pointer into any screen corner to open a website, an app, a file or folder, run a Shortcut, open Mission Control, or open and close the notch.",
            "Pick a different action for each corner, how long the pointer must rest there, and optionally a key to hold (⌥, ⌘, ⌃ or ⇧) so it never fires by accident.",
            "Works next to macOS's own hot corners. In System Settings → Desktop & Dock → Hot Corners, set a corner to “–” if you give it to Notch Apple. Free for everyone.",
        ]),
        ReleaseNote(version: "1.24.0", date: "4 October 2026", headline: "Notch Apple on your iPhone", items: [
            "Ultimate: the iPhone companion. Send text and links to the notch, see the Mac's battery and music, and control music, timers and Keep Awake. It works over your Wi-Fi with no server, and every message is encrypted.",
            "Get NotchAppleCompanion.ipa from the release and install it with Sideloadly. With a free Apple ID, reinstall it every 7 days. Pair it in Settings → iPhone.",
            "Shortcuts on iPhone: “Send to Mac notch” and “Get Mac status”, including from the share sheet.",
            "Pro: speed (0.5× to 3×) and skip 10 seconds for video and podcasts playing in Safari, Chrome, Arc, Brave or Edge.",
            "Questions about a purchase? Write to notchapples.support@gmail.com.",
        ]),
        ReleaseNote(version: "1.23.1", date: "4 October 2026", headline: "Pro and Ultimate are on sale", items: [
            "Buy Pro ($1) or Ultimate ($5) on the website: your signed key is shown and emailed, and works on up to 3 Macs.",
            "Every future update is included for buyers, 2.0 and beyond. Add an optional tip at checkout if you'd like.",
            "Students can ask for a free Pro promo code.",
        ]),
        ReleaseNote(version: "1.23.0", date: "4 October 2026", headline: "The finishing touches", items: [
            "Peek: rest the pointer on the closed notch for a one-line glance (what's playing, your next event or the weather). Click to open.",
            "Swipe down on the notch to open it (Settings → Notch), and a countdown beside the notch 15 minutes before your next event.",
            "Undo: deleting a note, to-do, clipboard item, shelf file or Home widget shows Undo for a few seconds (⌘Z works too).",
            "Focus: with a Shortcuts automation, the notch stays quiet or steps aside while a Focus is on; with Pro it switches to the matching profile.",
            "AppleScript: tell application \"Notch Apple\" to run notch command \"timer?minutes=5\".",
            "Pro: a Do Not Disturb toggle, send to-dos to Things or Todoist, and drag-and-drop in Home.",
        ]),
        ReleaseNote(version: "1.22.0", date: "4 October 2026", headline: "Trust, and a few more extras", items: [
            "Settings → Privacy: every permission, everywhere Notch Apple can connect to and when, and what it keeps on this Mac, with Delete buttons.",
            "Settings → Help & Feedback: send feedback, and a bug report you read in full before you submit it yourself on GitHub.",
            "Crash reports, off by default: after a crash you can review the report (name and home folder removed) and send it.",
            "Pro: a 12-hour and 7-day forecast for up to six cities, a meeting-time planner in World Clock, mic mute, and top apps by CPU.",
            "Ultimate: the beta channel, priority support, and notes and to-dos synced through iCloud.",
        ]),
        ReleaseNote(version: "1.21.0", date: "4 October 2026", headline: "Make it yours", items: [
            "Pro: Home, a dashboard tab of widgets (clock, weather, battery, next event, Now Playing, timer, to-do, markets) in small, medium or large.",
            "Pro: profiles (Work, Study, Gaming…) that choose your tabs and theme, switching by the app in front or the time of day.",
            "Pro: per-app rules: hide the notch in an app, or have it open on a tab when an app comes forward.",
            "Pro: animation styles and speed, your own open/close sounds and haptic feel, rounded/serif/monospaced text and a menu bar icon.",
            "Ultimate: the plugin SDK. Plugins can show beside the notch (activity: lines), be Home widgets and keep running in the background.",
            "Ultimate: the plugin gallery: install community plugins in one click, after reading their source.",
        ]),
        ReleaseNote(version: "1.20.0", date: "4 October 2026", headline: "Get more done", items: [
            "A To-do list in the Notes tab, saved on this Mac.",
            "Pro: Reminders in To-do (tick them off right there), Markdown preview and #tags for notes.",
            "Pro: the command palette (⌃⌥P): search and run tabs, timers, snippets, saved prompts, apps and Settings, or ask the AI.",
            "Pro: a text expander: give a snippet an abbreviation like ;sig and type it anywhere.",
            "Pro: screenshot markup (arrows, boxes, highlights, text), a screen ruler, and unit and currency conversion in the calculator.",
            "Pro: shelf folders, auto-expiry and a Share button; up to 5,000 clipboard items and apps whose copies are never saved.",
            "Ultimate: a notch command for Terminal and more notchapple:// commands (ask, note, todo, theme, palette…).",
        ]),
        ReleaseNote(version: "1.19.0", date: "4 October 2026", headline: "A smarter assistant", items: [
            "Apple Intelligence as an AI provider: free, private and on this Mac (macOS 26 or newer with Apple Intelligence on).",
            "Pro: web search with sources. Turn on the globe and answers search DuckDuckGo first and cite what they used.",
            "Pro: personas (Tutor, Concise, Code reviewer, Writing coach or your own) and saved prompts.",
            "Pro: slash commands: /summarize, /explain, /eli5, /fix, /translate fr: …, /code, /web, /persona.",
            "Pro: dictate questions and have answers read aloud.",
            "Pro: AI on your clipboard: summarise, fix, translate or explain a copied item; the result is copied back.",
            "Ultimate: AI automations, prompts that run on a schedule (say a morning summary of your calendar), delivered as a notification.",
        ]),
        ReleaseNote(version: "1.18.0", date: "4 October 2026", headline: "More live activities", items: [
            "A soft pulse beside the notch when a video call is about to start, with Join one click away.",
            "Pro: Markets, a watchlist of stocks and crypto with today's change and a chart; pin one beside the notch.",
            "Pro: live flight status in Live (altitude and speed while it's in the air), pinned beside the notch.",
            "Pro: follow up to five more teams in Sports; their live scores take turns beside the notch.",
            "Ultimate: the Live Activities API. Show your own builds, uploads or anything else beside the notch from Terminal, Shortcuts or an app.",
            "Ultimate: two activities at once, one in each ear (say a timer and a live score).",
        ]),
        ReleaseNote(version: "1.17.0", date: "4 October 2026", headline: "A notch that fits how you work", items: [
            "Settings → Notch: hover delay, hide in fullscreen apps, and (optionally) hide while the screen is recorded.",
            "Keyboard control: ⌘1–⌘9 jump to a tab, ⌘[ and ⌘] step through them. Long-press the closed notch for quick actions; swipe on the tab bar to change tabs, swipe up to close.",
            "A four-step welcome for new installs: permissions, your tabs, your look and a quick tour (show it again from Settings → General).",
            "Search in Settings, optional open/close sounds and trackpad haptics, and stronger contrast when Increase Contrast is on.",
            "Pro: resize the open notch with a live preview (or pinch it), edge trigger zones along the top of the screen, tabs per display, remappable gestures, eight new themes and a theme editor with import and export.",
        ]),
        ReleaseNote(version: "1.16.0", date: "4 October 2026", headline: "Free, Pro and Ultimate", items: [
            "Three tiers, each paid once: Free stays complete, Pro is $1 and Ultimate is $5. No subscription, no account, every 1.x update included. See Settings → License → Compare tiers.",
            "AI is free: ask anything and keep asking, with your own free key or Ollama. Asking about your screen (⌃⌥S), selected text, images and PDFs, and AI History are Pro.",
            "Signed product keys, checked on your Mac, offline. They're emailed to you, work on up to 3 Macs, and activate with one click from the checkout page.",
            "Settings → License: your tier, Deactivate this Mac, Lost my key?, Upgrade to Ultimate for $4, and Terms.",
            "Moved to Pro: Launcher, Snippets, Mirror, Focus timer, meeting alerts, download progress, rain alerts, lyrics and automatic sync. Backup, F1, sports, clipboard, window snapping, AirDrop, screenshots, Shortcuts and the world clock stay free.",
            "Already bought Pro? Your key or access code keeps working as Pro. Donors and $2 supporters get Ultimate free; ask on GitHub.",
        ]),
        ReleaseNote(version: "1.15.3", date: "3 October 2026", headline: "Clearer cricket scores", items: [
            "Cricket fixtures show each side's score under its name, LIVE or Result between them, and the match status (\"West Indies require 166 runs\") on its own line instead of squeezed into the score column.",
        ]),
        ReleaseNote(version: "1.15.2", date: "3 October 2026", headline: "Windows, charts and a full view", items: [
            "Capture a single window: hold the capture button and choose Window under the pointer, or make it the default in Settings → AI.",
            "Charts and tables are recognised (\"Looks like a chart or table\") with Explain, Summarize and Extract suggested.",
            "Open full view: the conversation in a resizable window for long answers.",
            "First-run AI setup in the AI tab: pick free Gemini or private Ollama, test it, then try a capture.",
            "Settings → AI → Temperature, and Settings → Appearance → Settings window (System, Light or Dark).",
        ]),
        ReleaseNote(version: "1.15.1", date: "3 October 2026", headline: "Match day, cricket and games", items: [
            "Sports: match alerts (30 minutes before kick-off, plus a flash in the notch on goals and at full time), a league table next to the fixtures, and match details with goalscorers, cards and lineups.",
            "Cricket: India's internationals and the IPL. National teams: the World Cup, qualifiers, Nations League, Euro, Copa América, Asian Cup and friendlies.",
            "If ESPN is down or changes, Sports says it's unavailable instead of showing an empty tab.",
            "Notch Games: 2048, Snake and a reaction test for short breaks (Settings → Modules).",
            "Fixed: an old \"Update available\" notification could stay around after you'd updated.",
        ]),
        ReleaseNote(version: "1.15.0", date: "3 October 2026", headline: "See it, capture it, understand it", items: [
            "Capture anything with ⌃⌥S: drag a box on the display under the pointer (Retina-sharp), take the whole display, or every display.",
            "Paste or drop an image or PDF onto the AI tab, or use the text you copied or selected.",
            "One-click modes: Solve, Explain, Explain simply, Answer only, Hint, Summarize, Translate, Extract text, Rewrite, Code and Ask, with suggestions from a quick on-device look at what you captured.",
            "Answers stream in. Stop keeps what's written, Retry asks again (with a new provider if you switched), Edit resends your question, and follow-ups remember the image.",
            "Readable math instead of raw LaTeX, plus code blocks with Copy and real tables.",
            "History keeps the image, mode and model, with search, reopen-and-continue, export, and a retention setting. It all stays on this Mac.",
            "Settings → AI: Test connection, an images/text-only badge, a Privacy summary and capture defaults. Retired models switch to a current one automatically.",
            "F1: pick a favourite team as well as a driver.",
        ]),
        ReleaseNote(version: "1.14.6", date: "2 October 2026", headline: "Sports", items: [
            "Follow your team (Barcelona by default): next match with a countdown, every competition, recent results and the live score beside the notch.",
            "Fixtures and scores for the big football leagues, the NBA, NFL, MLB and NHL.",
        ]),
        ReleaseNote(version: "1.14.5", date: "2 October 2026", headline: "F1 in the notch", items: [
            "The live running order during every session, then the full classification with gaps, tyres and lap times.",
            "The weekend schedule with a countdown, driver and team standings, and a followed driver beside the notch.",
        ]),
        ReleaseNote(version: "1.14.4", date: "1 October 2026", headline: "Updates that install", items: [
            "The Update button downloads, checks and installs the new version, then relaunches.",
        ]),
        ReleaseNote(version: "1.14.2", date: "1 October 2026", headline: "Get Pro", items: [
            "A product key for $1 in Litecoin (or $2 to cover fees and support the developer), or free with a promo code. Older access codes keep working.",
        ]),
        ReleaseNote(version: "1.14.1", date: "30 September 2026", headline: "Now Playing like the iPhone", items: [
            "Anything playing on your Mac with album art beside the notch and bars that move with the song; Charging with time to full.",
            "Sign in with Google to bring your setup and Pro to any Mac; iCloud sync and backup files.",
        ]),
        ReleaseNote(version: "1.14.0", date: "30 September 2026", headline: "22 new features", items: [
            "Timer, Snippets, Shortcuts, Devices, Live scores, Alerts, Plugins, Voice Notes, Screen Time and Quick Add.",
        ]),
    ]

    static var currentVersion: String { Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "" }

    static var seenVersion: String {
        get { UserDefaults.standard.string(forKey: "whatsNew.seenVersion") ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: "whatsNew.seenVersion") }
    }

    /// True once after updating to a version that has notes.
    static var hasUnseen: Bool {
        !seenVersion.isEmpty && seenVersion != currentVersion && releases.contains { $0.version == currentVersion }
    }

    /// First launch ever: nothing to announce, just remember the version.
    static func noteLaunch() {
        if seenVersion.isEmpty { seenVersion = currentVersion; markOffered() }
    }

    // MARK: Offers after an update

    /// Optional things introduced in a release, offered once after updating. Only free, safe-to-try settings.
    static let offers: [(version: String, items: [NewFeatureOffer])] = [
        ("2.2.55", [
            NewFeatureOffer(id: "utilities", title: "Utilities tab", detail: "Mac stats, Shelf, World clock, Purge, Convert and your Launcher on one screen.", key: Module.utilities.storageKey),
        ]),
        ("2.0.27", [
            NewFeatureOffer(id: "weeklyupdates", title: "Update at most once a week", detail: "Instead of hearing about every release, get one update prompt a week. Required security updates still appear straight away. You can change this in Settings → Notch or Updates.", key: "updates.weekly"),
        ]),
        ("1.31.0", [
            NewFeatureOffer(id: "devtools", title: "Dev Tools tab", detail: "JSON, Base64, JWT, hashes, timestamps, regex and a QR code maker, right in the notch.", key: Module.devTools.storageKey),
            NewFeatureOffer(id: "wellbeing", title: "Wellbeing tab", detail: "Breathing, break reminders and a bedtime nudge.", key: Module.wellbeing.storageKey),
            NewFeatureOffer(id: "claudeflash", title: "Flash the screen when Claude Code needs you", detail: "A brief whole-screen colour flash along with the status dot.", key: "claudeCode.screenFlash"),
        ]),
        ("1.32.1", [
            NewFeatureOffer(id: "blackout", title: "⌥A blacks out the screen", detail: "Press Option+A to take the screen and keyboard brightness to zero and again to bring it back. The key stops typing å while this is on.", key: "ui.brightnessBlackout", defaultOn: true),
        ]),
    ]

    private static var offeredVersion: String {
        get { UserDefaults.standard.string(forKey: "whatsNew.offeredVersion") ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: "whatsNew.offeredVersion") }
    }

    /// Offers newer than the last time the person was asked, up to this version.
    static func pendingOffers() -> [NewFeatureOffer] {
        let last = offeredVersion
        return offers.filter { VersionMath.isNewer($0.version, than: last.isEmpty ? "0" : last) && !VersionMath.isNewer($0.version, than: currentVersion) }
            .flatMap(\.items)
    }

    static func markOffered() { offeredVersion = currentVersion }

    static func markSeen() { seenVersion = currentVersion }
}
