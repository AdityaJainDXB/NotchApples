# Changelog

Every Notch Apple release, newest first. The latest few are also on the [README](README.md#whats-new); each release also has its own page under [Releases](https://github.com/AdityaJainDXB/NotchApples/releases).

> **About old versions:** Mac releases before 1.34.10 and Windows releases before 1.31.0 were removed from the Releases page to keep it short. Their notes stay below, and the code for every version is in the repository's history.

### Mac 2.2.98 · Windows 2.2.98 BETA · 1 January 2027 · Happy New Year

**Mac**

- New: a New Year celebration. Gold drips out of the notch, counts down 3, 2, 1, and bursts into fireworks and a golden 2027 with your name, then flows back into the notch. It plays once, the first time you open Notch Apple or your Mac in the first week of January, and live at midnight next time. Turn it off or play it again in Settings → Notch Extras
- Changed: liquid metal looks like real liquid. It now has a surface that bulges and ripples and reflects soft lights, and the outline of the closed notch has the fine coloured edges of polished chrome
- Changed: Music Wall has more depth: a glowing horizon that follows the bass, soft shadows between the blocks, shiny tops, and no flicker in the distance
- Fixed: a damaged spreadsheet or a strange reading from a Bambu printer could crash the app
- Fixed: saved keys, AI connectors and AI tasks are no longer at risk of being overwritten when their file cannot be read

**Windows**

- New: a New Year celebration. Gold drips out of the notch, counts down 3, 2, 1, and bursts into fireworks and a golden 2027 with your name, then flows back into the notch. It plays once, the first time you open Notch Apple or wake your PC in the first week of January, and live at midnight next time. Turn it off or play it again in Settings
- Changed: Music Wall has more depth: a glowing horizon that follows the bass, soft shadows between the blocks, shiny tops, and no flicker in the distance

### Mac 2.2.97 · Windows 2.2.97 BETA · 27 December 2026 · Steadier chat rooms, helpers and flights

**Mac**

- Fixed: someone in a chat room could close everyone else's Notch Apple by sending a made-up file size
- Fixed: the app could close by itself when a connected AI tool or the local voice engine quit unexpectedly
- Fixed: removing an iPhone, or switching the iPhone companion off, now ends its live screen view straight away
- Fixed: long Claude answers in the AI tab were cut short after heavy thinking, and a custom Temperature setting made Claude chats fail

**Windows**

- Fixed: after you add or remove a FlightAware key, a slow answer from the other flight feed can no longer show up
- Changed: your FlightAware key is never sent on if the server redirects to another site

### Mac 2.2.96 · Windows 2.2.96 BETA · 25 December 2026 · Smoother notch

**Mac**

- Changed: the notch opens and closes more smoothly on every Mac. Effects that loop (liquid metal, the AI orb) hold still for the moment the notch springs open or shut, hovered liquid metal and the glowing outlines now move at your screen's full refresh rate (120 Hz on ProMotion MacBooks), and resting liquid metal uses less of the graphics chip

**Windows**

- Windows has no code changes; it moves to 2.2.96 to stay in step with the Mac

### Mac 2.2.95 · Windows 2.2.95 BETA · 25 December 2026 · Gates and delays for your flights

- Added: a flight you track can show its gate, terminal, times and delay, and pinned flights show the gate or delay beside the notch (Pro). It needs your own FlightAware key, which you add in Parcels & Flights; without one it shows height and speed as before
- Fixed: skipping 10 seconds on Netflix in Chrome, Arc, Brave and Edge
- Changed: Settings lists FlightAware among the services the app talks to, if you add a key
- Windows: Added: a flight you track can show its gate, terminal, times and delay, and a pinned flight shows the gate or delay on the pill (Pro). It needs your own FlightAware key, which you add in Parcels & Flights; without one it shows height and speed as before
- Windows: Fixed: a plane on the ground no longer says "In the air · 0 ft"

### Mac 2.2.94 · Windows 2.2.94 BETA · 25 December 2026 · A tidier Home, simpler snippets

- Fixed: the app could close by itself while starting up
- Changed: Home holds three cards. Clipboard, Now Playing and Notes start in the Non-Necessities tab unless you placed them on Home yourself; to bring one back, remove a card and add it in Edit Home
- Changed: the Dashboard shows up to three kinds of widget, and each profile can have its own
- Changed: the snippet editor fits on one screen, with buttons for the date, time, clipboard and cursor
- Added: Voice Notes can save a note as a file, and shows how sure it is of the words and, when macOS reports it, how far the transcription has got
- Changed: Klick downloads its four extra sounds when you open the tab, so all thirteen are there to try
- Removed: AI personas and the AI tab's microphone and read-aloud buttons. Saved prompts stay, and NotchAI keeps its own voice mode
- Removed: the on-screen ruler and screenshot markup
- Windows: Added: a pasted snippet leaves the typing cursor where you put {cursor}
- Windows: Changed: the snippet editor fits on one screen, with buttons for the date, time, weekday, clipboard and cursor
- Windows: Changed: the Dashboard holds up to three widgets; a bigger one you already made stays as it is until you change it
- Windows: Changed: Klick downloads its four extra sounds when you open the tab, so all thirteen are there to try
- Windows: Removed: AI personas and the AI tab's microphone and read-aloud buttons. Saved prompts stay

### Mac 2.2.93 · Windows 2.2.93 BETA · 24 December 2026 · Clearer Markets, Voice Notes and snippets

- Fixed: the daily Claude Code notification names the model you used most today, not this week's; the AI model lists and Token Trail prices are current
- Added: snippet folders, a {cursor} marker, fuzzy search, and a warning before you save something that looks like a password, key or card number
- Added: Quick Add understands repeats, such as "every Monday" or "every 2nd Tuesday"
- Changed: web search answers cite sources with small raised numbers you can click, instead of a long list at the end
- Added: Notch Apple AI shows how many messages are left today, and running out shows a plain note with a button to use your own key
- Changed: Markets shows when each price is from and says so when it couldn't update; flights show in the air, on the ground, no signal or couldn't check
- Changed: Voice Notes has a waveform, editable transcripts and shorter summaries with tick boxes, and says when Apple's servers do the transcribing
- Changed: Screen Time compares this week with the one before; changing a limit lets it warn you again the same day
- Changed: six themes come first with a preview as you point at them; all the others are under More themes
- Fixed: skipping a focus session no longer counts it as done
- Fixed: browser skip and speed find the right video on more sites
- Changed: the account screen says exactly what syncs, and shows when a save didn't get through
- Windows: Fixed: Quick Add and To-do no longer fail on "tomorrow", "today" or a weekday, and "Room 12" is no longer read as a date
- Windows: Added: Quick Add understands repeats, such as "every Monday" or "every 2nd Tuesday"
- Windows: Added: fuzzy snippet search, and a warning before you save something that looks like a password, key or card number
- Windows: Added: Quick Add reads a time in another zone, such as "3pm EST", and shows it on your clock
- Windows: Added: snippet folders
- Windows: Changed: the AI model list is current

### Mac 2.2.92 · Windows 2.2.92 BETA · 23 December 2026 · Small memory fixes

- Fixed: closing the Flight Simulator no longer leaves parts of the game held in memory
- Fixed: the Browser tab can no longer start a blank page in the background while it is closed

### Mac 2.2.91 · Windows 2.2.91 BETA · 17 December 2026 · Lighter on memory, steadier Do It

- Fixed: with a large Claude Code history, the app no longer reads every changed transcript from the start every five minutes, which used a lot of memory and processor (#154)
- Changed: a Browser page left in a closed notch is let go after 15 minutes and comes back when you open the tab; a closed Racing game is kept for 10 minutes instead of an hour
- Fixed: Do It now notices a ticked box or radio button and keeps the answers you give it, two causes of skipped questions (#153)
- Changed: Do It asks before it closes a window or a tab or quits an app (#146)
- Windows: Fixed: an update download that does not state its size now stops at 400 MB
- Windows: Changed: the app is built on newer versions of its libraries (system readings, file search, media controls, file sharing, printer connection)

### Mac 2.2.90 · 13 December 2026 · Plugin fixes

- Fixed: a plugin that leaves a program writing output behind no longer keeps a processor core busy and stops refreshing
- Fixed: a plugin that cannot be stopped no longer closes the app

### Mac 2.2.89 · Windows 2.2.89 BETA · 11 December 2026 · Follow-up fixes

- Fixed: the check that stops an old list of turned-off keys from being replayed no longer depends on your Mac's clock, so a Mac with a wrong date does not lose its Pro or Ultimate key after 72 hours
- Fixed: a plugin that prints and exits quickly no longer shows nothing or a cut-off line
- Fixed: when an update cannot be installed, the notification saying so now actually appears
- Changed: notchapple://grab and notchapple://markup now ask before they read the screen; note and to-do links keep at most 500 characters
- Changed: the iPhone companion server accepts at most 32 connections at once
- Windows: Fixed: copying a very large image from the clipboard history is refused instead of using all memory
- Windows: Changed: the same server-side fixes as the Mac apply (turned-off keys, free promo codes, IPv6 lock-outs)

### Mac 2.2.88 · Windows 2.2.88 BETA · 11 December 2026 · Audit fixes

- Changed: old access codes and old website product keys no longer unlock the app. Anyone who still has one can email notchapples.support@gmail.com with the key and transaction ID to get a signed key
- Added: a Drives card on the Devices tab lists your drives and ejects them; an optional Recent screenshots row on the Shelf (off until you turn it on in the Shelf)
- Fixed: the remote-view eye and the red Controlled hand were missing after launch for Ultimate users
- Fixed: the iCloud notes and to-do sync no longer copies the same files back and forth every minute
- Fixed: F1 live timing keeps going when the notch closes or you change tab while the Big view is open
- Fixed: the Calculator no longer freezes on factor() or a quadratic with a very large number; searching documents in NotchAI no longer crashes on a line with a Turkish İ; a typo in a custom AI address shows an error instead of crashing; a draft reply made only of backticks no longer crashes
- Fixed: Apple Intelligence no longer repeats its whole answer when it rewrites the start of a reply
- Fixed: a failed update now puts your previous app back, and an update that can't move the old app aside leaves it alone instead of nesting the new one inside it
- Fixed: the iPhone companion no longer sends text your password manager marked secret; images copied to the clipboard history no longer stall the notch; an unreadable Friends vault is set aside instead of being overwritten
- Fixed: Messenger and Friends files you receive keep macOS's “downloaded” check, and file names can no longer hide their real extension; a room keeps only its newest 400 messages in memory
- Changed: settings backups, restores and sync no longer carry the AI provider, the custom AI address, the Ollama cloud switch, the SearXNG address or the Humanizer word count
- Changed: plugins run one at a time, are stopped hard if they hang, only open http and https links, and ask before running a run= command; notchapple:// confirmation dialogs now default to Cancel
- Changed: the privacy text, permission descriptions and terms now list every service the app talks to; all sales are final (no refunds except where the law requires one)
- Fixed: the lyrics fallback asks Music or Spotify for the position one request at a time; a replayed old list of turned-off keys is ignored
- Windows: Fixed: Rock Paper Scissors no longer hangs when a match goes past 11 games, and each pick now uses its own salt
- Windows: Fixed: a room member can no longer inject HTML into other players' notch through Scribble scores or Capture the Flag settings; Markdown links can no longer add HTML attributes
- Windows: Fixed: received file names can no longer hide their real extension with a direction override
- Windows: Fixed: an app whose path contains a % opens correctly, and the Close button on Top processes only accepts plain process names
- Windows: Fixed: converting a PowerPoint no longer closes a PowerPoint you already had open; the updater refuses a download over 400 MB
- Windows: Changed: the self-test mode that unlocked every tab only exists in test builds
- Windows: Changed: old access codes no longer unlock the app; email notchapples.support@gmail.com with your key and transaction ID to get a signed key

### Mac 2.2.87 · Windows 2.2.87 BETA · 6 December 2026 · Friends key and Windows fixes

- Fixed: a damaged Friends key no longer gets a different random key on every use, which silently broke signing and decrypting; it now uses one stable key
- Windows: scripts, plugins and the Store app list no longer stall when a command prints a lot of text (the output is now read while it runs)

### Mac 2.2.86 · Windows 2.2.86 BETA · 29 November 2026 · AI freeze fix

- Fixed: a fast AI answer in the AI tab no longer redraws the whole reply for every word, which could freeze the notch (likely fix for issue #135)
- Changed: a notchapple://ask link now asks before it sends a question to your AI provider, and notchapple://mic asks before it turns the microphone back on
- Fixed: opening the notch no longer turns the whole menu bar nearly black; the dimming is now light, so the menu bar stays readable over your wallpaper (issue #142)
- Windows: a new Lost my key? link under the key field (on a locked tab and in Settings, Access) opens key recovery
- Windows: the Music Wall's sound capture is now released when the PC's audio device changes or fails

### Mac 2.2.85 · 28 November 2026 · Security and reliability fixes

- Fixed: the notchapple://record, screenshot and snippet links now ask before they act, so a web page can no longer start a recording, take a screenshot or paste a snippet by itself
- Fixed: the notchapple://focus link from a Shortcuts Focus automation (focus?on=1&profile=Work) now works; it was hidden behind the focus timer link of the same name
- Fixed: a damaged Friends key in storage no longer closes the app; a fresh key is made instead
- Fixed: adding a second passkey to a key now needs one of its existing passkeys to confirm it (the app opens the browser twice)
- Fixed: a Humanizer top-up bought in a different quantity no longer takes the payment total as the number of units; a code redeemed twice at the same moment is no longer added twice (licence server; needs a worker deploy)

### Mac 2.2.84 · 22 November 2026 · Stability fixes

- Fixed: a stopped or interrupted AI answer now shows all the text that had arrived, and a late reply from an earlier chat can no longer appear in a new one (issue #135 follow-up)
- Fixed: the calculator could close the app when solving or factoring an equation with very large or awkward fractions; it now falls back to a decimal answer
- Fixed: restoring a settings backup no longer overwrites licence, update-server or other machine-specific settings with the file's values
- Fixed: an admin key with redeemed Humanizer top-up words could overflow the word counter
- Windows: no code changes (still 2.2.83)

### Mac 2.2.83 · Windows 2.2.83 BETA · 20 November 2026 · 🌴 Desert Heat

**Mac**

- New: Desert Heat, an open-world game set in Dubai and Abu Dhabi. Games → Desert Heat → Play full screen. Drive Dubai's real roads from Deira to the Marina (map data © OpenStreetMap contributors), with traffic, traffic lights, the Metro, the landmarks, day and night and weather, then take the E11 into the desert and on to Abu Dhabi and the Yas circuit
- Play as Fareej, a ride-hailing driver, and Fatimah, a junior lawyer, and switch between them at any time (TAB). The story has 29 missions in five acts, with heists you plan yourself and two endings
- On foot and in cars: guns and a wanted level with police, shops you can walk into and buy from, petrol, Salik and speed cameras, a phone with GPS, a bank, a ride-hailing side job, cars to buy and tune at a garage, property and businesses, jet skis and a helicopter
- Online play is built but not switched on yet: the phone's Online app says Coming soon
- The game is new: tell us what feels wrong (Feedback in Settings)

**Windows**

- Windows has no code changes; it moves to 2.2.83 to stay in step with the Mac (Desert Heat came to Windows in 2.2.82)

### Mac 2.2.82 · Windows 2.2.82 BETA · 20 November 2026 · AI reply freeze fix (Mac), Desert Heat (Windows)

**Mac**

- Fixed: the notch could freeze while an AI answer was being written, because the chat redrew the whole reply on every word. It now redraws about 8 times a second and always shows the full answer at the end (issue #135; we could not reproduce the freeze, so please tell us if it still happens)

**Windows**

- New: Desert Heat, an open-world game set in Dubai and Abu Dhabi. Games → Desert Heat → Play full screen opens it in its own window. Drive Dubai's real roads (map data © OpenStreetMap contributors) with traffic, the Metro, the landmarks, day and night and weather, then the E11 to the desert, Abu Dhabi and Yas
- Play as Fareej and Fatimah and switch between them (TAB); 29 story missions in five acts, heists you plan, two endings
- Guns and police, shops you can enter, petrol, Salik and speed cameras, a phone with GPS, a bank, ride-hailing jobs, cars and tuning, property, jet skis and a helicopter
- Online play is built but not switched on yet (Coming soon)

### Mac 2.2.81 · Windows 2.2.81 BETA · 19 November 2026 · Smoother hello animation

**Mac**

- Fixed: the hello animation in the notch was glitchy and slow. Its lettering is now drawn once per frame on the graphics chip instead of being worked out again every frame (issue #131)

**Windows**

- Windows has no code changes; it moves to 2.2.81 to stay in step with the Mac

### Mac 2.2.80 · Windows 2.2.80 BETA · 18 November 2026 · 🏁 Racing HUD

**Mac**

- Changed: the Racing HUD has a new broadcast-style look on every track and every car. The timing tower now has a lap line and the gap to the leader (dashes for the leader), whoever holds the fastest lap gets a purple row with a stopwatch, and while a flag is out the tower shows CAUTION with the sector, SAFETY CAR or RED FLAG, then RESUME RACING when racing restarts. The lap panel shows your position out of the field, the lap time and your best lap together. L still switches between the gap to you and the gap to the leader
- New: banners at the top centre for a new fastest lap, track-limit warnings, penalties, flags, a streak of clean laps and the chequered flag. Your engineer's and the commentator's lines also appear as subtitles, so you can follow them with the sound off
- New: the minimap line takes the colours of your sectors (green for your best, yellow for slower, purple while your last lap was the fastest of the race) with a chequered flag at the line on the final lap, and a card with your place, name and the circuit appears when you finish
- Changed: in the F1 Weekend the MFD shows the row you are on as a white bar with arrows round its value, and the telemetry panels, the qualifying screen and the pit panel use the same colours

**Windows**

- Changed: the Racing HUD has a new broadcast-style look on every track and every car. The timing tower now has a lap line and the gap to the leader (dashes for the leader), whoever holds the fastest lap gets a purple row with a stopwatch, and while a flag is out the tower shows CAUTION with the sector, SAFETY CAR or RED FLAG, then RESUME RACING when racing restarts. The lap panel shows your position out of the field, the lap time and your best lap together. L still switches between the gap to you and the gap to the leader
- New: banners at the top centre for a new fastest lap, track-limit warnings, penalties, flags, a streak of clean laps and the chequered flag. Your engineer's and the commentator's lines also appear as subtitles, so you can follow them with the sound off
- New: the minimap line takes the colours of your sectors (green for your best, yellow for slower, purple while your last lap was the fastest of the race) with a chequered flag at the line on the final lap, and a card with your place, name and the circuit appears when you finish
- Changed: in the F1 Weekend the MFD shows the row you are on as a white bar with arrows round its value, and the telemetry panels, the qualifying screen and the pit panel use the same colours

### Mac 2.2.79 · Windows 2.2.79 BETA · 18 November 2026 · 📜 Teleprompter

**Mac**

- New: Teleprompter. Tools → Teleprompter: type or paste a script, press Start, and it scrolls up a reading line at the speed you choose (1 to 10, which is 60 to 240 words a minute). You can change the text size, flip it sideways for a prompter glass, and pause or reset. Your script and settings are saved, and nothing leaves your computer

**Windows**

- New: Teleprompter. Tools → Teleprompter: type or paste a script, press Start, and it scrolls up a reading line at the speed you choose (1 to 10, which is 60 to 240 words a minute). You can change the text size, flip it sideways for a prompter glass, and pause or reset. Your script and settings are saved, and nothing leaves your computer
- Changed: the music screen with the moving scenes and lyrics is now called Music Wall (it was Voxel Wall), and its scenes are Block Field and Block City

### Mac 2.2.78 · Windows 2.2.78 BETA · 18 November 2026 · 🔔 Update reminder fix, Music Wall

**Mac**

- Fixed: the update reminder no longer comes back every time you open Notch Apple after quitting or restarting. After it has been shown, it waits another 4 or 5 opens
- Changed: the music screen with the moving scenes and lyrics is now called Music Wall (it was Voxel Wall), and its scenes are Block Field and Block City

**Windows**

- Changed: the music screen with the moving scenes and lyrics is now called Music Wall (it was Voxel Wall), and its scenes are Block Field and Block City

### Mac 2.2.77 · Windows 2.2.77 · 18 November 2026 · 🧊 Music Wall everywhere, Humanizer top-ups

- New: Music Wall on Windows. Now Playing → Music Wall opens the block worlds full screen (keeps the PC awake; any key ends it), and Music wallpaper puts them behind your desktop icons. They move with what your PC is playing, with the same scenes and colours as the Mac and the lyrics word by word
- Mac: Music Wall on the lock screen. While the music wallpaper is on, a still of the scene becomes your desktop and lock-screen picture; your own picture comes back when you turn it off
- New: Humanizer top-ups arrive. Buying extra words emails you a code; Tools → Humanizer → Redeem a code adds the words (they never run out with the month)
- Mac: the lyrics on the side of your screen now sit on a soft dark panel, so you can read them on a light wallpaper too

### Mac 2.2.76 · Windows 2.2.76 · 17 November 2026 · 🃏 Three-Card Poker

- Mac: Music Wall. Now Playing → Music Wall shows 3D block worlds that move with your music (Block Field, Spike Field, Infinite Tunnel, Block City), as a screensaver that keeps the Mac awake or as a music wallpaper behind your desktop icons. The lyrics play word by word on top (Soft haze, Clear flow, Edge light), or as whole lines. Choose the colours (Ocean, Ember, Violet, Monochrome or the album's), the audio intensity and speed, or Energy Saver for a silent loop
- New: Three-Card Poker. Games → Poker has a Three-Card Poker table: you against one to three computer players with play-money chips you can see, a hand-rankings panel beside the table, and a scoreboard of wins, losses and draws
- Windows: the tab bar looks like the Mac's: up to 12 tabs, the rest under a More button, with bolder icons
- Mac: ⌘E opens the notch, not your messages: if Messenger was the last tab, the notch opens on the first tab instead

### Mac 2.2.75 · Windows 2.2.75 BETA · 17 November 2026 · 🔍 AI Detector, a better Humanizer, and fixes

- New: AI Detector. Tools → AI Detector shows how strongly a text shows chatbot writing habits, and which ones. It runs on your own computer, sends nothing, and is a guide, not proof
- Better Humanizer. It checks its own rewrite for chatbot habits, fixes the safe ones itself, and makes a second pass on anything left. It shows "AI habits found: 9 → 1", and a Write like me box copies your own style.
- Mac: Flight Economy opens inside the notch, with Pop out for its own window
- Fixed: a friend who lost their friend list can add you back. Their request shows again and Accept restores the friendship and the chat
- Fixed: the Translator remembers the languages you chose (it kept going back to Spanish)
- Fixed: with liquid metal on, the closed notch showed two outlines on hover
- Fixed: the notch hid itself on other desktops (Spaces) when the menu bar auto-hides, and could not be clicked there
- Fixed: Settings search showed features it had no switch for
- Windows: Scribble and Rocket League no longer overlap in the Games tab

### Mac 2.2.74 · Windows 2.2.74 BETA · 16 November 2026 · 🔑 Admin keys

**Mac**

- New: admin keys. A higher key tier with no limits at all: every paid feature unlocked and no word or message caps. Only the owner can issue one, and at most four can be live at a time.

**Windows**

- New: admin keys. A higher key tier with no limits at all: every paid feature unlocked and no word or message caps. Only the owner can issue one, and at most four can be live at a time.

### Mac 2.2.73 · Windows 2.2.73 BETA · 16 November 2026 · ✍️ Humanizer

**Mac**

- New: Humanizer. Tools → Humanizer rewrites text so it reads like a person wrote it, and every NotchAI reply has a Humanize button (with Show original). Free humanizes up to 500 words at a time and 3,000 a month, Pro 1,000 at a time and 15,000 a month, Ultimate any length and 40,000 a month. The words are counted on your own computer and renew on the 1st. Buying extra words is coming soon

**Windows**

- New: Humanizer. Tools → Humanizer rewrites text so it reads like a person wrote it, and every AI reply has a Humanize button. Free humanizes up to 500 words at a time and 3,000 a month, Pro 1,000 at a time and 15,000 a month, Ultimate any length and 40,000 a month. The words are counted on your own computer and renew on the 1st. Buying extra words is coming soon

### Mac 2.2.72 · Windows 2.2.72 BETA · 14 November 2026 · Liquid metal, liquid glass buttons, desktop widgets and the F1 simulation

- New: liquid metal (recommended). Settings → Appearance → Liquid metal gives the open tab, the closed notch and every button a flowing metal look when you point at it or click it, in your theme colour, Purple, Rainbow or Gold. The AI start screen has a new "Ready when you are" look. It holds still with Reduce Motion
- New: liquid glass buttons. Settings → Appearance → Liquid glass buttons turns every button into a pane of frosted glass that lights up when you point at it. It works alone or together with liquid metal
- New: liquid metal outliners. Settings → Appearance → Liquid metal outliners outlines only the open tab and whatever you point at with flowing metal, one thing at a time, and the closed notch rim lights up when you point at it or a notification arrives. It is the look of the original prototype
- New: desktop widgets (Ultimate). Clock, To-do and Now Playing as small windows on your desktop that you can drag; they stay under your other windows. Turn them on in Settings → Widget
- New: Humanizer. Tools → Humanizer rewrites text so it reads like a person wrote it, and every NotchAI reply has a Humanize button (with Show original). Free humanizes up to 500 words at a time and 3,000 a month, Pro 1,000 at a time and 15,000 a month, Ultimate any length and 40,000 a month. The words are counted on your own computer and renew on the 1st. Buying extra words is coming soon
- Fixed: Flight Economy opens with your Ultimate key, no code needed
- Fixed: in the F1 game the battery gauge no longer reads 0% on a 4:3 window (the tyre panel was drawn over it), and the telemetry panel no longer shows NaN kW before the race starts
- Fixed: in Racing, cars still on the road when you finish are no longer listed as DNF. The results now wait for them to cross the line (up to 30 seconds), and only a car that really retired shows DNF

### Mac 2.2.71 · Windows 2.2.71 BETA · 14 November 2026 · Racing: the full F1 simulation (opt-in F1 Weekend)

- New: Racing has an F1 Weekend mode for the F1 car (Menu → F1 Weekend → Standard or Sprint). Switch it on and the F1 car is simulated properly: ground effect and porpoising, dirty air, DRS (2025) or active aero (2026), the hybrid power unit and battery, fuel burn, tyre surface and carcass temperatures with graining and blistering, and damage to the wings, floor and sidepods. Pick the 2025 or the 2026 regulations in the menu
- New: race control. Yellow, blue, black-and-white and black flags, the Virtual Safety Car (with a delta timer), the Safety Car (staging at the pit exit, leader catches it at the line, lapped cars may overtake, comes in at the end of the lap), the Medical Car (sent to a crash, stops beside it, returns) and red flags with a restart. You can also drive the Safety Car and the Medical Car yourself
- New: stewards. Track limits (strike 4 is +5 s, strike 5 is +10 s), pit-lane speeding, unsafe release, and drive-through, stop-and-go and time penalties served or added after the race
- New: the weekend. Open it from the menu for practice, qualifying with the 107% rule and 22, 16, 10 knockouts, the Sprint, and the Grand Prix, with 13 dry tyre sets (one Soft kept for Q3), the two-compound rule, a season pool of engine parts with 10 and 5 place grid penalties, and track rubber that builds up and rain that washes away
- New: a race engineer who calls the undercut, the tyres and the fuel, and an MFD for brake bias, differentials and ERS. Nothing is added to the screen until you turn it on: U is the F1 telemetry panel, I the MFD (O, comma, full stop, minus, equals to change it), C cycles race control messages. J is still the steering panel
- Other racing modes and cars are unchanged

### Mac 2.2.70 · Windows 2.2.70 BETA · 12 November 2026 · NotchAI: more voices, drawing, diagrams, and a Windows chat

**Mac**

- New: NotchAI Voice has more engines. Piper (a natural voice) and Whisper (speech to text) run on your Mac once you install them and set their paths in Voice. OpenAI's voice is there too and, like every cloud voice, stays blocked while Local first is on
- New: hands-free talking. Turn it on in Voice and a pause ends your sentence, and NotchAI listens again after it answers. A wake word ("Hey Notch") is also there: it is off by default, is recognised on your Mac only, shows when the microphone is open, and is experimental
- New (Pro): draw on your screen. Turn it on in Screen, hold Control and Option and move the pointer to draw, then ask NotchAI to explain what you drew around. NotchAI's own arrows, circles and boxes can use a hand-drawn style
- New: Visual can draw a diagram of boxes and arrows for a topic, and can open your own 3D files (USDZ, OBJ, STL and others) to turn around and click
- New (Pro): Documents takes whole folders, searches inside your files, and reads old Word (.doc) and rich text files
- New (Pro): one-press connectors for Notion, Linear and Sentry that sign in through your browser, GitHub with a token, and more than one account for each
- New (Pro): dictation can draft from the screen. Say what you want written, press Draft from the screen, and NotchAI reads the window you were using and writes it for you to check before it is inserted

**Windows**

- New: a NotchAI tab (beta). It is a chat that stays on this PC: with Local first on, it only uses a model Ollama has installed here and refuses anything else before it is sent. It has Stop, Regenerate, New chat and can read answers aloud. Voice questions, screen reading, files and agents are on the Mac only for now

### Mac 2.2.69 · Windows 2.2.69 BETA · 12 November 2026 · 🪶 Lighter in the background, Screen buttons work

**Mac**

- Fixed: the Now Playing helper could be left running after Notch Apple quit or restarted for an update, one more each time, all polling in the background. It now stops with the app, ends by itself if the app is gone, and leftovers from older runs are ended when Notch Apple starts
- Fixed: in NotchAI's Screen section the buttons stayed greyed out until you found the switch. Pressing one now turns Screen awareness on and asks for Screen Recording if it is missing. After you allow it in System Settings, quit and reopen Notch Apple; macOS only applies it after a restart

**Windows**

- No Windows changes in this release. It keeps the same version number as the Mac app

### Mac 2.2.68 · Windows 2.2.68 BETA · 12 November 2026 · 🧭 Choose what stays on your screen

**Mac**

- Added: after an update, a one-time card asks "What should stay on your screen?". Switch off the features you don't want in the notch; the recommended ones start on, nothing changes until you press a button, and you can change any of it later in Settings → Modules
- Added: in NotchAI you can ask an agent a follow-up question about a task it has finished. It answers in its own chat for that task, using the same model, and the Local first rule still applies

**Windows**

- No Windows changes in this release. It keeps the same version number as the Mac app

**Website**

- A new homepage (the old one is at /classic.html), and the claims about the free VPN are gone, because the VPN was retired in Mac 2.0.52 and Windows 1.55.0

### Mac 2.2.67 · Windows 2.2.67 BETA · 12 November 2026 · 🔊 Volume and brightness stay after updates

**Mac**

- Fixed: the volume and brightness gauge in the notch kept disappearing after an update, because macOS forgot the Accessibility permission every time. The app is now signed with a fixed certificate, so the permission survives future updates. After installing this one, remove Notch Apple from System Settings → Privacy & Security → Accessibility (the − button), add it again and switch it on. That is needed one last time

**Windows**

- No Windows changes in this release. It keeps the same version number as the Mac app

### Mac 2.2.66 · Windows 2.2.66 BETA · 12 November 2026 · 📅 Up next shows the real day

**Mac**

- Fixed: the Up next list said Tomorrow for every event after today, so a Saturday event seen on Thursday read Tomorrow. It now shows Today, Tomorrow, the weekday name for the next week (for example Saturday), or the date after that

**Windows**

- No Windows changes in this release; Windows already shows the real day. It keeps the same version number as the Mac app

### Mac 2.2.65 · Windows 2.2.65 BETA · 12 November 2026 · 👥 Add friends to a group

**Mac**

- Fixed: in a Messenger group chat anyone in the group can now add their own friends, not just whoever made it. Open the group's ⋯ menu (or right-click it) and choose Add friends. Only the person who made the group can rename it or remove people. Everyone in the group needs this update for the new people to show up for them

**Windows**

- Fixed: in a Messenger group chat anyone in the group can now add their own friends, not just whoever made it. Open the group's ⋯ menu (or right-click it) and choose Add friends. Only the person who made the group can rename it or remove people. Everyone in the group needs this update for the new people to show up for them

### Mac 2.2.64 · Windows 2.2.64 BETA · 12 November 2026 · Typing, the time pill and volume

**Mac**

- Fixed: text you type in the notch is easier to see. Fields such as a group name, your friend code and several search boxes showed dark text on the dark notch; they now use your theme's text colour
- Fixed: the date and time pill under the notch now keeps the time up to date, goes away when you move off the notch or open it, and no longer pops up while the notch is closing
- Fixed: changing the volume with the keys, by scrolling on the notch, or with the slider in Audio no longer freezes or stutters. The changes are now merged and written in the background

**Windows**

- No changes for Windows in this version

### Mac 2.2.63 · Windows 2.2.63 BETA · 12 November 2026 · More for NotchAI, and a Report tab

**Mac**

- New: NotchAI chat keeps a history, has Stop and Regenerate, checks your Ollama setup, can start at login and respects Reduce Motion. NotchAI stays local first: cloud and unverified models are refused unless you turn them on
- New (Pro): NotchAI can search the web with no key (DuckDuckGo, your own SearXNG server, or Wikipedia, your choice in Research), read the top pages and answer with citations. Each question says which service it goes to, and nothing is searched until you ask
- New (Pro): NotchAI reads Word, Excel and PowerPoint files as well as PDF, text and images, only reading them and never changing them. Drop files on the NotchAI tab or its window to list them in Documents and summarise them
- New (Pro): draw an area on any screen to read or explain just that area, or ask about the text you have selected in another app. Windows of apps on your exclusion list are blanked out of screen captures
- New: routines run a saved question on a schedule (every N minutes, daily or weekly). They wait for the internet, pause after three failures and ask for approval like any task. Also new in this release: voice and dictation, memory you control, agents (Ultimate), connectors with browser sign-in (Pro), a resizable NotchAI window and simple 3D sketches
- New: Settings has a Report tab. It opens a GitHub issue that already says Mac, your version and your plan; you read it and press Submit yourself
- Fixed: Messenger and game text follows each theme's text colour and is easier to read. Your friend code now sits in the sidebar instead of covering the message bar. New group, Leave group and Remove friend open inside the notch, so choosing people no longer closes it
- Fixed: only Messenger is locked when you take the lock offer. Games and Search had been locked too by an old default; they are unlocked now unless you chose to lock them yourself
- Changed: World Clock is no longer a tab or an option of its own. It lives in Utilities for everyone, and if you used it before, Utilities is switched on for you so you keep it
- Fixed: Utilities has its own icon, NotchAI has its own icon, and the app suggestion no longer covers the page
- Feedback welcome: much of NotchAI is new. It was built without a microphone, a second display or most real services in front of it, so please report anything odd. Computer control through Do It is not in this release

**Windows**

- Fixed: typing in the Settings search box now shows your text
- New: Settings search works like the Mac's. It finds panes by keywords and features by name, and Enter opens a feature first
- Changed: the Browser opens pages inside the notch, which grows to fit, and a page no longer closes the notch when you click it. There is an Own window button if you prefer the old way
- Changed: the notch opens at the Mac's size (740 by 420), and Small is a little smaller
- New: Settings has a Report tab that opens a GitHub issue saying Windows, your version and your plan
- Changed: World Clock is no longer a tab or an option of its own. It lives in Utilities for everyone, and if you used it before, Utilities is switched on for you so you keep it
- Fixed: two missing styles in the printer tab (spacing and note text)

### Mac 2.2.62 · Windows 2.2.62 BETA · 12 November 2026 · 💬 Messenger is free

**Mac and Windows**

- Changed: Messenger is now free. It moved from Pro to the free tier, so everyone can chat in nearby (Wi-Fi) rooms, encrypted rooms joined by a code, and with friends, with nothing to unlock. If you already have Pro, nothing changes for you.

### Mac 2.2.61 · Windows 2.2.61 BETA · 12 November 2026 · 🚫 Unblock people in Messenger friends

**Mac**

- Fixed: in Messenger friends you can now unblock people. A new Blocked list in Friends shows who you blocked, each with an Unblock button (also in the Friends settings, next to Unblock all). After unblocking, they can send you a request again, or you can add their friend code. Anyone you blocked before this update shows as "Someone you blocked (ABCD)" and can be unblocked the same way

**Windows**

- Fixed: in Messenger friends you can now unblock people. A new Blocked list in Friends shows who you blocked, each with an Unblock button (also in the Friends settings, next to Unblock all). After unblocking, they can send you a request again, or you can add their friend code. Anyone you blocked before this update shows as "Someone you blocked (ABCD)" and can be unblocked the same way

### Mac 2.2.60 · Windows 2.2.60 BETA · 11 November 2026 · ✨ NotchAI, a free assistant with a green dot

**Mac**

- New: NotchAI, a free assistant tab. Chat with the AI you chose in Settings → AI, with streamed answers, Stop and Clear. It is on by default and can be hidden like any tab
- New: an optional green dot that follows your cursor. It is off until you turn it on in NotchAI → Companion. Click it for Quick Ask: one question, one streamed answer, closed by Esc or a click elsewhere. Right-click it to open the NotchAI tab. The dot never calls an AI by itself, so it works with every provider off
- New: a Custom provider in Settings → AI for any OpenAI-compatible server (Ollama, LM Studio, vLLM or a proxy): base URL, optional key (kept in the Keychain), model list and Test connection
- New: Local first for NotchAI. With "Allow cloud and unverified models" off (the default), NotchAI only uses Apple Intelligence or a model that Ollama confirms is installed on this Mac. Cloud providers, Ollama Cloud models and anything that can't be verified are refused before anything is sent, and are never used as a fallback. This switch covers NotchAI only: elsewhere in Notch Apple your chosen provider works as before, except that Ollama Cloud models and unverifiable Ollama or custom servers are refused there too while it is off
- New: the model list in Settings → AI says Local, Local network, Cloud or Unverified next to each model
- Feedback welcome: NotchAI is new and has had little time on setups with more than one display, so please report anything odd with the dot

**Windows**

- No changes in this release. The Windows app moves to 2.2.60 only to stay in step with the Mac, which gets NotchAI (Mac only for now)

### Mac 2.2.59 · Windows 2.2.59 BETA · 11 November 2026 · 🏎️ The 2025 F1 grid in Racing

**Mac**

- New: the Racing game's local F1 races now have the 2025 F1 grid: ten teams in their team colours, with driver names on the tower. Online rooms and your own car do not have teams yet
- Changed: the race rules moved into tested functions, so they behave the same everywhere

**Windows**

- New: the Racing game's local F1 races now have the 2025 F1 grid: ten teams in their team colours, with driver names on the tower. Online rooms and your own car do not have teams yet
- Changed: the race rules moved into tested functions, so they behave the same everywhere

### Mac 2.2.58 · Windows 2.2.58 BETA · 11 November 2026 · 🤖 Do It: a new engine

**Mac**

- Changed: Do It has a new engine, a big change under the hood. It now reads the app's accessibility tree instead of guessing from pixels, tells you the outcome of every step, notices when it is stuck, and retries with backoff
- New: Do It has a progress budget instead of the flat 80-step cap. While it is making progress it keeps going; when the budget runs out you get a Continue button
- Better: scrolling and menus are more reliable in Do It
- Feedback welcome: this engine is new, so please report anything odd in Do It

**Windows**

- Changed: Do It has a new engine, a big change under the hood. On Windows it now reads the UI through Windows UI Automation, tells you the outcome of every step, notices when it is stuck, and retries with backoff
- New: Do It has a progress budget instead of the flat 80-step cap; when it runs out you get a Continue button
- New: Do It detects an elevated (administrator) window it cannot control and tells you, instead of failing silently
- Better: scrolling and menus are more reliable in Do It
- Real-world runs of the new engine on Windows are still limited, so feedback is very welcome

### Mac 2.2.57 · Windows 2.2.57 BETA · 10 November 2026 · 🦅 Eagle Ride, and game challenges that notify

**Mac**

- New: Eagle Ride in Games. Glide over a valley as an eagle, steer around trees and rocks with ← → or A D (or the mouse), grab gems, and keep three lives. It speeds up the longer you last, and your best score stays on this Mac. It follows the Games Sound switch and pauses when you close the notch
- Fix: a game challenge from a friend (Connect Four, Rock Paper Scissors, Battleship, Chess, Checkers, Tic-tac-toe) now arrives like a message. The chat shows "Sam challenged you to Chess", it counts as unread, and you get the same notification, which has an Accept button (issue #58)

**Windows**

- New: Eagle Ride in Games. Glide over a valley as an eagle, steer around trees and rocks with ← → or A D (or the mouse), grab gems, and keep three lives. It speeds up the longer you last, and your best score stays on this PC. Sound is off until you press M, and it pauses when you switch away
- Fix: a game challenge from a friend (Connect Four, Rock Paper Scissors, Battleship, Chess, Checkers, Tic-tac-toe) now arrives like a message. The chat shows "Sam challenged you to Chess", it counts as unread, and you get the same notification; open the chat and press Accept (issue #58)

### Mac 2.2.56 · Windows 2.2.56 BETA · 10 November 2026 · 🧰 Less clutter, a smarter notch

**Mac**

- New: the Utilities tab now holds Mac stats, Shelf, World clock, Purge, Convert and Launcher for real. While it is on, those six leave the tab bar and open from inside Utilities (click a panel's title for the full tool). Files dropped on the notch land on the Shelf there
- New: pin the tabs you use most. Right-click a tab to pin it to the bar; every other tab goes in a More menu. Drag tabs to put them in your own order. With nothing pinned, nothing changes
- New: the notch can suggest a tab for the app you are in (for example the timer in Zoom, Claude in Xcode, Now Playing in Music). A small chip appears for a few seconds after the notch opens. It only reads which app is in front, never what is in it, and each kind of app can be switched off in Settings → Notch
- New: status pulse. The closed notch glows green (done or good), amber (needs you soon) or red (failed or urgent) for the things you choose in Settings → Notch → Status pulse: battery, an event starting in 5 minutes, a timer finishing, internet dropping, a disk almost full, camera or microphone turning on, three wrong unlock codes, an update waiting, a break after 90 minutes, old files on the Shelf, and a copied password. Battery, event soon and your own scripts start on; the rest are off. A script can add pulse=green, amber or red to a live activity. Quiet hours and Reduce Motion are respected
- New: the notch opens by itself when you log in and when the Mac wakes. Turn it off in Settings → General
- New: FNAF 1 in Games, played from fnaf1.io (so it needs the internet). Ads and trackers are blocked and nothing is kept on your Mac
- Changed: Share is now AirDrop for files only. PairDrop (codes, folders and private chat) is gone from the Mac app
- Removed: the VPN tab and its Settings page, and the bundled Tunnelblick installer. Your saved profiles stay on disk but nothing uses them

**Windows**

- New: a Utilities tab with PC stats, Shelf, World clock, Launcher and Convert on one screen. While it is on, those leave the tab bar and open from inside it. Turn it on in Settings → Tabs
- New: lock Messenger with Windows Hello or a 4 to 8 digit code. It is offered the first time Messenger opens, and you can change it any time in Settings → Security. Only Messenger is locked
- Removed: the VPN tab

### Mac 2.2.55 · 10 November 2026 · 🧰 One Utilities tab

- New: a Utilities tab that puts Mac stats, Shelf, World clock, Purge, Convert and your app Launcher on one screen. Each panel shows what matters at a glance (CPU, memory and battery; what is on your Shelf; the time in your cities; your pinned apps). Tap a panel's title to open the full tool, and drop files straight onto Shelf. It is off by default: turn it on in Settings → Modules & Layout, or accept the offer after updating. Purge and Convert need Ultimate

### Mac 2.2.54 · 10 November 2026 · 🧹 Purge shows what it has freed

- New (Ultimate): the Purge tab now shows what Purge has freed so far, for example "Freed 40 GB in 22 cleans" and when the last clean was. It reads Purge's own history file on your Mac; nothing is sent anywhere, and Notch Apple still deletes nothing itself

### Mac 2.2.53 · 10 November 2026 · 🔒 The lock is for Messenger only

- Fix: the lock offer is now only about Messenger. In 2.2.52 it also locked the AI tab, which was not meant to happen. AI opens as normal again, and if you took the offer, AI is unlocked for you automatically. You can still lock any tab you like in Settings → Authentication

### Mac 2.2.52 · Windows 2.2.51 BETA · 10 November 2026 · 🔒 Lock your chats, and settings in groups

- New (Mac): lock your chats. The first time you open Messenger or AI, Notch Apple offers to ask for Touch ID or a code before they open. Choose a 4 to 8 digit code if you prefer; it is kept on your Mac only, and five wrong tries make it wait. Change it any time in Settings → Authentication → Unlock code
- New (Mac): Settings is easier to scan. The list down the left is now in four groups: the basics, Features, Account and safety, and App
- New (Windows): a search box at the top of Settings. Type a word and it shows the panes and the settings that match, and opens the first one with the row highlighted
- Change: small buttons in the notch are easier to hit (the refresh button in Claude Usage, the habit day dots, the priority menu in Todo and others), and hover and press effects now share one timing

### Windows 2.2.49 BETA · 9 November 2026 · 🔧 Updater fixes

- Fix: the automatic update no longer opens a black terminal window. The helper that installs the update was started with two options that cancel each other out, so Windows showed its console
- New: if an update does not install, Notch Apple now says so the next time it starts (a notification, and a box in Settings → Updates with what happened). The box has Run the installer, which opens the installer in its own window, and Open the download page, so nobody has to uninstall and reinstall
- Note: PCs that still have an older version run the older updater for this one update. If it fails there, use the installer from the download page once; updates after that use the fixed one

### Mac 2.2.50 · Windows 2.2.50 BETA · 9 November 2026 · ✈️ Flight Economy opens with your Ultimate key

- New: Flight Economy opens with your Ultimate license key. No access code needed, on Mac and Windows; existing Ultimate keys get it too. Pro keys do not open it.

### Mac 2.2.48 · Windows 2.2.48 BETA · 8 November 2026 · 🎮 A new Games menu, and a private game

- New: a new menu for the Games tab. Search the games, filter them (Arcade, Flying & racing, Strategy, Cards & board, Online, Daily), jump back into the last three you played, and pick from a card with a picture for every game. Point at a card to see Play
- New: Flight Economy, an airline and cruise-ship business game, is in the menu as a private game. It opens only with an access code that is given out personally: click its locked card, enter the code, and it unlocks on that device and opens in its own window

### Mac 2.2.46 · Windows 2.2.46 BETA · 7 November 2026 · 💳 New prices: Pro $5, Ultimate $15

- Change: Pro is now $5 and Ultimate $15, each paid once. Upgrading from Pro to Ultimate is $10. In the UAE, card prices are AED 4.40, AED 18 and AED 13.60 to upgrade. Keys you already have are unchanged and keep every update.

### Mac 2.2.45 · Windows 2.2.45 BETA · 7 November 2026 · 🧹 Clear chat works with an unpinned notch

- Fix: with the notch not pinned, pressing Clear chat just closed the notch and deleted nothing, because the confirmation was a separate system window and the notch closes when it loses focus. The confirmation now appears inside the notch, so Clear chat works pinned or not.
- Windows: no change in this version (its confirmation already appears inside the app). The Windows app has not been tested on real Windows hardware.

### Mac 2.2.44 · Windows 2.2.44 BETA · 7 November 2026 · 🧹 Clear chat now shows its confirmation

- Fix: Clear chat did nothing on the Mac. Choosing Clear chat… in a friend chat or group menu now always shows the confirmation (it was competing with the Remove friend / Leave group confirmation), and clearing then works as described in 2.2.43.
- Windows: no change in this version (the fix is in the Mac app); Clear chat from 2.2.43 stays as it was. The Windows app has not been tested on real Windows hardware.

### Mac 2.2.43 · Windows 2.2.43 BETA · 7 November 2026 · 🧹 Clear chat in Friends

- New: **Clear chat** in Friends. Open the ⋯ menu of a friend chat or a group (or right-click the friend or group) and choose Clear chat…. After you confirm, the whole conversation is deleted for you and, by an encrypted message, for the other person (everyone, in a group): messages, drafts, unread counts, files saved from the chat, half-received files, and (on Mac) the notifications already shown. You stay friends and each side keeps one line, "You cleared this chat" or "Sam cleared this chat". Either person can do it, with no approval from the other, and if they are offline it is applied when they come online.
- Messages sent before the clear are gone and messages sent after it are kept, even when one crosses the clear on its way, so an old message can never come back. Anything still waiting for them on Notch Apple's server for that chat is removed as well.
- The honest limits: Notch Apple removes its own copies. It cannot erase screenshots, anything the other person copied or saved outside the app, or a modified app that ignores the request. An older Notch Apple (before 2.2.43) ignores the clear and keeps its history, so both of you need this version. Windows cannot take back a notification it has already shown.
- Needs the relay update to remove messages still queued on the server; without it the clear still works, applied when the other app next connects. Games in progress are not part of the history and are left alone. The Windows app has not been tested on real Windows hardware.

### Mac 2.2.42 · Windows 2.2.42 BETA · 7 November 2026 · ⛰️ Every Racing track has real elevation

- New: every track in Racing now has its own elevation, from real data where there is some. Baku climbs about 34 m through the old town to the castle section (turn 13) and runs back down to the sea front; Spa is 104 m from La Source to the Raidillon crest; the Red Bull Ring, Suzuka, Monaco, Interlagos, COTA, Hungaroring and Barcelona match their published figures. Shanghai, Bahrain, Zandvoort, Monza, Silverstone, Singapore, Montreal and Abu Dhabi were too flat and now follow theirs.
- New: the made-up tracks have hills that suit them: a mountain pass over a col, six hairpins up a hillside, a cliff-top coast road, desert dunes, a hilly city, a small kart hill. The Spa, Zandvoort and Monza style tracks follow the real circuits, and Zandvoort's Tarzan and last corner are banked. The speedway oval and the frozen lake stay level.
- The roads stay drivable: no slope is steeper than 17%, and the cockpit and chase cameras and the car's grip react to the hills as before.

### Mac 2.2.41 · Windows 2.2.41 BETA · 7 November 2026 · 🏎️ The steering wheel turns on the formation lap and in the countdown

- Fix: in the first-person views of Racing, the steering wheel stayed still during the formation lap and the pre-race countdown while the car steered. It now turns the whole time, in every car and every mode.

### Mac 2.2.40 · 7 November 2026 · ⌨️ ⌃⌥N opens the notch

- New: ⌃⌥N opens and closes the notch from anywhere, as the website says. ⌘E still works, and you can change either in Settings → Shortcuts. If you recorded ⌃⌥N as your own notch shortcut, nothing changes.

### Mac 2.2.39 · 6 November 2026 · 🪟 Passkey and authenticator windows wrap their text

- Fix: the passkey, authenticator and add-email windows cut their explanation off with "…"; they now show all of it.

### Mac 2.2.38 · Windows 2.2.38 BETA · 6 November 2026 · 🗝️ Passkeys: Touch ID to confirm a new device

- New: passkeys. In Settings → License → Security (Mac) or Settings → Access (Windows) choose "Add a passkey". Your browser opens a small page on our website, you confirm with Touch ID (or Windows Hello, or your device PIN), and the key now has a passkey. It lives in your browser or password manager (iCloud Keychain, Google, 1Password), so it syncs between your devices and the app never holds it.
- A second Mac or PC then confirms itself with that passkey: paste the key, choose "Use a passkey", approve in the browser, and it carries on by itself. No email code is needed, and a key with a passkey and no email cannot be claimed by someone who only has the key. Email and the authenticator app still work, and you can remove the passkey any time.
- Apple's own passkey system needs a paid Apple Developer account, so this one runs through a page on our website and your browser instead.

### Mac 2.2.37 · 6 November 2026 · 🔐 Authenticator setup works

- Fix: setting up the authenticator app (Settings → License → Security) did not work for anyone: the box for the 6-digit code was inside the Settings form, which did not take typing. Setting it up, turning it off and adding your email now each open their own window, with a bigger QR code, a setup key to type by hand, and the six-cell code box.

### Mac 2.2.36 · Windows 2.2.36 BETA · 6 November 2026 · 🏎️ GT3-style steering wheel

- New: GT3-style steering wheel for the road and GT cars in Racing (First-person view). It is drawn after real sim-racing and GT3 wheels: a flat-topped, flat-bottomed carbon wheel with big rubber grips either side and open spaces between the grip and the plate, two columns of coloured push buttons each side, four rotary dials with coloured rings, your team's colour disc in the middle, a stripe along the bottom, a strip of shift lights, the paddles behind and gloved hands on the grips.
- It turns, centres, shakes over kerbs and lights the paddle you press, exactly like the F1 wheel (up to ±270° for GT3 cars). The F1 cars keep their F1 wheel from 2.2.35.

### Mac 2.2.35 · Windows 2.2.35 BETA · 6 November 2026 · 🏎️ A real F1 cockpit and steering wheel

- New: a realistic first-person F1 cockpit in Racing (View: Cockpit, or press V). You look out over a thin dark carbon halo and its centre pillar, with the front tyres, the livery-coloured sides of the car, the wing mirrors and a carbon cowl in front of you.
- New: a proper F1 steering wheel, drawn after the real ones: a carbon-fibre body with grips either side, a colour screen (speed, gear, position, lap, battery, DRS) under a row of shift lights, push buttons, five rotary dials with colour-coded rings (the big middle one follows your gear), two paddles, and gloved hands that turn with it.
- The wheel really turns up to ±180° (360° lock to lock) at low speed and less the faster you go, as a driver turns it. It centres itself when you let go, firmer at speed, and shakes a little over kerbs, on the grass and when the tyres slide. The front tyres turn with it (the inner one a little more), and the paddle you press lights up.
- New controls: [ and ] (as well as Q and E) are the down and up paddles in the manual gearbox, with a short lockout so a double tap is one shift. H turns the pit limiter on (80 km/h), K arms launch mode (be on the throttle at lights out for a strong getaway), and J shows a telemetry bar with steering angle, gear, speed and DRS.

### Mac 2.2.34 · Windows 2.2.34 BETA · 6 November 2026 · 🔦 Night Shift: Custom Night

- New: Night Shift Custom Night (a button under the nights on the menu, or press C). Set each toy, Clank, Petunia, Grin and the Conductor, to any level from 0 (asleep) to 20 (relentless) with the arrows or by clicking the bars. They stay at that level all night, with no hourly rise. Random picks levels for you, and 20 mode turns every toy to the maximum.
- Beat a custom night with all four toys at 20 and the Custom Night button gets a star. Your levels are remembered, and Again replays the same night.

### Mac 2.2.33 · Windows 2.2.33 BETA · 6 November 2026 · 🔦 Night Shift: all five nights

- New: Night Shift nights 3, 4 and 5. From night 3 the Conductor, a toy train, comes up the east side to the right door, and it only moves while you are not watching it (listen for its whistle). Each night the toys start busier, and night 5 has every toy awake. Survive all five for the whole week.
- Each night has its own short briefing, and the game-over tip now tells you how to stop the Conductor.
- On the website: card prices in the UAE are now AED 4.40 for Pro, AED 11 for Ultimate and AED 6.60 to upgrade, and students in Dubai can ask for a discount code by emailing notchapples.support@gmail.com.

### Mac 2.2.32 · Windows 2.2.32 BETA · 6 November 2026 · 🔦 Night Shift: night 2

- New: Night Shift night 2. Survive night 1 and night 2 unlocks in the menu (the menu now has a button for each night, with a star on the ones you have survived). On night 2 the toys are livelier from midnight and Grin is awake from the start, so keep checking the Prize Corner.
- After 6 AM the next night is one click away, and Enter on the menu plays the next night you haven't survived. Nights 3 to 5 come in an update.

### Mac 2.2.31 · Windows 2.2.31 BETA · 6 November 2026 · 👋 Choose your hello, with previews

- New: after updating, the notch asks once "Choose your hello". Every choice has a picture, and when you point at one the notch plays its animation: the handwritten hello, Notchy, Pomo, Wisp, Mochi, Orbit, Pip, or an F1 greeting
- The question stays on screen, even if you close and open the notch, until you pick one or press No thanks, which turns greetings off completely. You can change it or turn it off any time: Settings → Notch Extras on the Mac, Settings → General → Hello from the notch on Windows

### Mac 2.2.29 · Windows 2.2.30 BETA · 6 November 2026 · 🔦 Night Shift, a new horror game

- New game: Night Shift at Tinker's Toy Emporium (Games → Night Shift). You are the night guard in a closed-down toy shop whose wind-up toys wander at night. Watch them on eleven cameras, shut the left or right door when a light shows one outside, and keep the power up until 6 AM. Doors, lights and the cameras all use power, and if it runs out, the Conductor comes.
- Four original toys: Clank the tin robot (left door), Petunia the porcelain doll (right door), Grin the jack-in-the-box (it creeps out of its box in the Prize Corner while you are not watching, then sprints for the left door) and the Conductor, a toy train. Night 1 is ready; nights 2 to 5 come in an update.
- Controls: Q / A left door and light, E / D right door and light, Space or S cameras (or sweep the mouse over the bar), 1-9, 0 and - pick a camera, ← → or the mouse at the sides to look around, P pause, M sound. Everything can be clicked too.

### Mac 2.2.28 · 6 November 2026 · ▶️ Play it now always plays

- Fix: Settings → Notch Extras → "Play it now" now always plays the greeting. Before, it did nothing if the notch was hidden, Meeting Mode was on or you had just played it, and the greeting window could end up under the notch. It is now drawn at the same level as the notch, so it shows on top.

### Mac 2.2.27 · 6 November 2026 · 🪟 The menu bar dims when the notch opens

- New: when the notch opens, the menu bar of the app you are in (File, Edit, View, Go, Window, Help…) fades down, so the notch no longer sits on top of the last menu names and you can focus on it. Only the menu bar strip dims: your windows are untouched and the menus still work. Switch it off in Settings → Notch Extras → Menu bar.

### Mac 2.2.26 · Windows 2.2.26 BETA · 6 November 2026 · 🏎️ F1 greetings in your team’s colours

- New: F1 greetings. In Settings → Notch Extras (Windows: Settings → Hello from the notch) pick "F1: Lights out" (five start lights, then the car launches), "F1: Flying lap" (the car streaks across the notch past speed lines and a chequered flag) or "F1: Pit stop" (the car brakes into its box, the wheel guns spark, the tyres change and it leaves).
- New: paint the car as your favourite team: Ferrari red, Mercedes teal, McLaren papaya, Red Bull, Aston Martin, Alpine, Williams, Racing Bulls, Haas, Audi or Cadillac, or Notch Apple purple. On the Mac, "My favourite F1 team" uses the team you follow in the F1 tab.
- New: every greeting character now has its own scene inside the open notch (a moonlit night for Wisp, a sky for Pip, an orchard for Pomo, a meadow for Mochi, space for Orbit, a soft glow for Notchy), and Notchy has a new look. Mac 2.2.25 was never published, so Mac gets the mascot hellos from 2.2.25 here too.
- Fix: online racing is much smoother. The other drivers’ cars no longer jump, freeze or vanish: the game now sends and blends their position 20 times a second, a little behind real time, and carries a car on at its own speed if a packet is late.
- Fix: in plane Battle mode the home base (and its "out of missiles" message) only worked for the host, so the other players never saw it and could not rearm. Every player now has the base.
- New: the old "home base X km, left or right" arrow is gone. A tall light pillar now stands over the home base, visible to every player from far away, and glows amber and pulses when you are out of missiles or bombs. Fly low and slow into it to rearm.

### Mac 2.2.25 · Windows 2.2.25 BETA · 6 November 2026 · 👋 Mascots say hello from the notch

- New: the hello from the notch can be a character instead of the handwriting. When your PC opens, the notch opens and Notchy drops out and waves, Pomo bounces across, Pip flies across, Mochi hops across, Orbit circles round and Wisp drifts across, with your name under them. All six are original drawings
- Pick one in Settings → Notch Extras on the Mac, or Settings → General → Hello from the notch on Windows, where it also plays when the PC wakes up (a Windows beta feature). Handwritten hello stays the default

### Mac 2.2.24 · Windows 2.2.24 BETA · 6 November 2026 · 📄 Licence names Viraj Singh Chadha

- Updated the licence: Viraj Singh Chadha is now named as a collaborator and co-owner. Aditya Jain remains the principal owner with the majority and controlling stake.

### Mac 2.2.23 · Windows 2.2.23 BETA · 6 November 2026 · ✨ A nicer code screen and emails

- New: the code screen is redesigned: six cells split 3 + 3 that glow blue where you type, in the email setup window, Settings and on Windows.
- New: the emails we send (your verification code and the "your key is locked to your email" confirmation) now look like Notch Apple: a dark card with the code in six cells, instead of plain text.

### Mac 2.2.22 · Windows 2.2.22 BETA · 6 November 2026 · 🔧 Gemini model list and a new default model

- Fix: on Windows the model list in AI chat showed squashed, unreadable rows, so it was easy to pick the wrong model. It is readable again, and (like the Mac) it only lists Gemini chat models, never image, voice or embedding ones. If one of those was picked earlier, Gemini Do It and chat now use the default instead of failing
- New default: everyone who hasn't chosen a Gemini model now gets Gemini 3.5 Flash-Lite (Mac and Windows). A model you picked yourself stays

### Mac 2.2.21 · Windows 2.2.21 BETA · 6 November 2026 · ✉️ A clearer email box

- Fix: the email box no longer shows an example address (you@gmail.com) that people took for text they had to edit. It is empty, with a plain label "Your email address" above it, in the email setup window, Settings and on Windows.

### Mac 2.2.20 · 6 November 2026 · ⌨️ Confirming a key opens its own window

- Fix: when you paste a key in Settings → License (or in the notch) and it asks you to confirm your email, the email and code boxes now work. The confirmation opens in its own window that stays open while you check your email, instead of being squeezed into the Settings form where the boxes could not be typed in.
- This is a required update.

### Mac 2.2.19 · 6 November 2026 · ⌨️ The email box accepts typing

- Fix: in Settings → License, the email box (and the code box) did not accept typing. The email setup window was grabbing the keyboard back every time the app was clicked, so typing in Settings went to the wrong window. It no longer does that, and the email and code boxes are now ready to type in straight away.
- This is a required update.

### Mac 2.2.18 · 6 November 2026 · 🔧 Required update shows before the email screen

- Fix: a required update now always shows in the notch before the email screen, so a Mac that is waiting to confirm its email still sees "Update Notch Apple" and can update. Before, the email screen came first and hid the update.
- This is a required update.

### Mac 2.2.17 · Windows 2.2.17 BETA · 6 November 2026 · ✉️ Email setup no longer gets lost

- Fix: setting up your email no longer gets lost. The form is now a window that stays open (it has no close button) while you open your email to find the code, and the notch only points to it. If you do leave, a code you already asked for is remembered for its 10 minutes, so you come back to the code box instead of being asked for your email again. The same on Windows.
- Anyone who has not confirmed their email yet is asked to now, and the notch stays locked until they do.
- This is a required update.

### Mac 2.2.16 · Windows 2.2.16 BETA · 5 November 2026 · 🔒 The email gate can't be skipped

- Security: the email setup can no longer be skipped. Until a key's email is confirmed, the notch shows only "Please set up your email" however it is opened, and it stays that way after a restart or while offline (Windows: a full-window screen with no "Not now"). Free features do not need a key and are not affected.
- After a correct code, the key's email now gets "Your Notch Apple key is activated and locked to your email", naming the device. Only someone who can read that inbox can sign in on a new device: a friend who has the key but not the email gets no code.
- Settings → License → Security now says what went wrong instead of a vague "couldn't reach the server", and has a Try again button.
- This is a required update.

### Mac 2.2.15 · Windows 2.2.15 BETA · 5 November 2026 · 🔐 Keys belong to one email

- Security: your key now belongs to one email address, so a key that leaks can't be used by anyone else. A Mac or PC that is new to a key must confirm the email once with a 6-digit code sent to it (valid 10 minutes, five tries); after that it is remembered, and opening the app, deactivating and activating again never ask. A wrong address gets the same answer as a right one and no email, so nobody can learn who owns a key. If your key has no email yet, the notch says "Please set up your email" when it starts: you add it with a code, and until you do the paid features stay locked (free features never are).
- Optional authenticator app: in Settings → License → Security (Windows: Settings → Access) scan a QR code with Google Authenticator, Microsoft Authenticator or 1Password, and a new device can enter the app's code instead of waiting for an email. Turning it off needs a current code.
- This is a required update: older versions can't confirm the email, so the notch asks you to update.

### Windows 2.2.14 BETA · 5 November 2026 · 🚀 Rocket League and Scribble in Windows chats

- Messenger: Rocket League and Scribble in Windows friend chats and rooms, from the Games menu next to the chat. The invite works like the other games, and when it is accepted the live game opens in the chat itself, already in the same online room as the other player, who can be on Windows or Mac. The one who invited hosts and plays Blue in Rocket League; in a room, Scribble offers a Join the game button to anyone who is not one of the two players. The window opens taller (at least 900 by 720) while a live game is showing, and leaving the game, switching chat or leaving the tab ends it. Untested on real Windows hardware.

### Mac 2.2.13 · Windows 2.2.13 BETA · 5 November 2026 · ✏️ Scribble: draw and guess

- Games: Scribble, a draw-and-guess game like scribble.io. Each turn one player is offered three words, picks one and draws it, and the others type guesses: the faster you guess, the more you score (the drawer scores too). Letters of the word are revealed as time runs out, a guess one letter off says it is close, and a game is three rounds with up to 10 players. Computer players take part at Easy, Normal or Hard: they draw simple pictures and guess honestly, from the length of the word and the letters shown, never from the drawing. Play alone against 0 to 5 computers, or online with a room code (the host can add computers too).
- Messenger: Scribble is in the Games menu in friend chats and rooms. In an open room anyone can press Join the game, not only the first person to accept. The word you must draw and your own guesses are encrypted between you and the host, because the relay shows every message to everyone. Windows has Scribble in its Games tab, not yet in chats.
- Windows: Games: Scribble, a draw-and-guess game, against computer players (Easy, Normal, Hard) or friends online with a room code. Plays against the Mac app's Scribble. Not yet in Windows friend chats and rooms. Untested on real Windows hardware.

### Windows 2.2.12 BETA · 5 November 2026 · ✍️ Do It draws and zooms on Windows

- Do It (Ultimate): advanced maths on Windows, the same as the Mac's 2.2.11. It can draw with the pen (handwrite an equation into a handwriting or drawing area such as MathType's drawing view, OneNote or Paint, or plot a graph with axes, key points and a smooth curve), drag, and zoom in to read small formulas and hit tiny toolbar buttons. It works the problem out first and keeps a scratchpad of the solution so a long task does not forget it, checks what it entered by zooming in, types formulas in text or LaTeX form and Unicode symbols, or clicks an equation editor's templates. A task can now take up to 80 steps (it was 40). Stop lets go of the mouse button at once, even in the middle of a stroke. Untested on real Windows hardware.

### Mac 2.2.11 · 5 November 2026 · ✍️ Do It does advanced maths

- Do It (Ultimate): advanced maths. It can now draw with the pen: handwrite an equation into a handwriting or drawing area (MathType's drawing view, Notes, Freeform), or plot a graph with axes, key points and a smooth curve. It can drag, and zoom in to read small formulas and hit tiny toolbar buttons. It works the problem out first and keeps a scratchpad of the solution, so a long task no longer forgets the answer it worked out, and it checks what it entered by zooming in. It types formulas in text or LaTeX form and Unicode symbols (√ ∫ ∑ π ≤ ², etc.), or clicks an equation editor's templates (fractions, roots, integrals, matrices) and fills in each slot. A task can now take up to 80 steps (it was 40), and long drawings no longer freeze the app, so Stop always works.
- Fix: Rocket League in a friend chat or room. The notch now grows taller while a match is showing, so its corners stay rounded and the whole arena fits instead of running off the bottom edge.

### Mac 2.2.10 · Windows 2.2.10 BETA · 5 November 2026 · 🚀 Rocket League

- Games: Rocket League, a side-on car soccer game (the one asked for in issue 52). Drive, jump, dash with a second jump and use boost to knock the ball into the other team's goal. Boost pads on the floor refill your tank, a match is three minutes with a golden goal if it ends level, and the computer plays at Easy, Normal or Hard in 1 v 1 or 2 v 2. Play a friend online with a room code, the same way as Capture the Flag and Racing. A D or the arrows drive, Space or W jump (press again in the air to dash), Shift or X boost.
- Messenger: Rocket League is in the Games menu in friend chats and rooms. The invite works like the other games: they press Accept and both of you land in the same online match above the chat, the one who invited playing Blue. Mac only for now in chats; Windows has Rocket League in its Games tab.
- Windows: Games: Rocket League, side-on car soccer with boost, a dash and boost pads, against computer players (Easy, Normal, Hard; 1 v 1 or 2 v 2) or a friend online with a room code. Plays against the Mac app's Rocket League. Not yet in Windows friend chats. Untested on real Windows hardware.
- Windows: Messenger: Chess and Checkers in rooms and Friends chats (the same rules and messages as the Mac, so Windows and Mac players can play each other), and files up to 2 MB in Friends chats and rooms (it was 160 KB), sent in paced pieces and put back together on the other side. Untested on real Windows hardware.

### Mac 2.2.9 · 5 November 2026 · 📈 Token Trail in the Claude Usage tab

- Claude Usage (Ultimate): a new Classic | Token Trail switch at the top of the tab. Token Trail is the view from the Token Trail app, built into the notch: lifetime tokens, peak day, longest task and streaks; today, 7 days and 30 days with an API-equivalent value; your 5-hour session with its burn rate and pace; a monthly budget in dollars with a notification at 80% and 100%; a heatmap of every day for a year; top models and projects; the weekdays and hours you work best; your costliest sessions; and insights such as cache hit rate. It reads Claude Code's logs on this Mac (the first read takes a few seconds, later launches use a saved copy). Classic is unchanged and stays the default.
- Not in the notch version yet: importing a Claude chat export and the weekly and cumulative charts. The Token Trail app still has them.

### Mac 2.2.8 · Windows 2.2.8 BETA · 5 November 2026 · ♟️ Chess, Checkers and bigger files

- Messenger: Chess and Checkers join the Games menu, in rooms and in friend chats. Chess has check, checkmate, stalemate, castling, en passant, promotion and draws; Checkers has compulsory captures, multi-jumps and kings. Pick a piece and its legal squares light up; the second player sees the board turned round. Mac only for now: Windows cannot play Chess or Checkers yet.
- Messenger: bigger files. A file in a friend chat or group can now be up to 2 MB (it was 160 KB), and a file in an anonymous room is sent in pieces up to 2 MB too (before, anything much over 8 KB could silently never arrive). Pieces are paced and retried, and a room tells you when a file did not arrive completely. This needs the updated relay, which is already live. An older app ignores a friend-chat file bigger than 160 KB without telling the sender.
- Windows: Messenger: Connect Four, Rock Paper Scissors and Battleship in rooms and in Friends chats, and tic-tac-toe in Friends chats, from the Games menu next to the chat. Rock Paper Scissors picks and Battleship fleets are locked in with a hash first and checked at the end, so cheating shows. The notch grows to at least 800 by 600 while a board is showing.
- Windows: Plays against the Mac app (2.2.7 and 2.2.8) with the same messages. Windows cannot play Chess or Checkers yet, and its file limit is still 160 KB, so it ignores bigger files from Mac friends. Both are coming. Untested on real Windows hardware.

### Mac 2.2.7 · 5 November 2026 · 🎮 Connect Four, Rock Paper Scissors and Battleship

- Messenger: more two-player games in rooms and in friend chats. The new Games menu next to the chat invites someone to Connect Four, Rock Paper Scissors (first to two) or Battleship, as well as tic-tac-toe. Rock Paper Scissors picks and Battleship fleets are locked in with a hash first, so nobody can change their pick or lie about a hit: when a Battleship game ends, both fleets are revealed and checked. Mac only for now: Windows cannot play these yet.

### Mac 2.2.6 · 5 November 2026 · 🎮 Tic-tac-toe fits the notch

- Messenger: the notch now opens taller while a tic-tac-toe board is showing (in a room or a friend chat), so the board and the chat fit instead of running off the bottom edge. It goes back to normal when you close the board.

### Mac 2.2.5 · 5 November 2026 · 🎮 Tic-tac-toe with your friends

- Friends: a Tic-tac-toe button in a friend chat invites that friend to a game, played on a board above the chat with Accept, Rematch and Leave game. The moves are encrypted like messages. Mac only for now: Windows friends cannot play yet.

### Mac 2.2.4 · Windows 2.2.4 BETA · 5 November 2026 · 💬 Files and group chats in Friends

- Friends: a paperclip next to the message box sends a file to a friend or a group (up to 160 KB, so photos, screenshots and documents; not videos). Files are encrypted like messages and kept encrypted on your Mac. Click one to show it in Finder; it is never opened for you.
- Friends: group chats. Tap + next to Groups, name it and tick friends to add (up to 20 people). Each message is encrypted separately for each member. You see messages only from group members who are also your friends, and the group warns you when some members are not. Windows has the same two features, and they work between Windows and Mac friends.

### Mac 2.2.3 · 5 November 2026 · 🛠️ A crash fixed in nearby Messenger

- Fix: a crash in nearby (Wi-Fi) Messenger. Apple’s chat networking kept calling back on a connection the app had already let go of, and the app quit. The connection is now held a little longer, and nearby discovery stops five minutes after you leave the Messenger tab instead of straight away (fixes issue 50).

### Mac 2.2.2 · Windows 2.2.2 BETA · 4 November 2026 · 🏎️ Leave button and the right car in the diagram

- Racing: a small Leave button on the left edge during a race or session takes you back to the Racing menu (the same as Esc). It is faint until you hover over it. It matters now that a race is kept when you close the notch.
- Racing: the tyre and damage diagram (bottom left) now shows the car you are driving. The GT3, the street cars, the supercar, the muscle car, the hatchback, the Safety Car and the Medical Car each get a closed-car shape with glass and their own details (wing, splitter, stripes, light bar), instead of a Formula One car. The Formula One car keeps its open-wheel diagram.
- Same as the Mac, except the race is not kept when you change game (that is Mac only). Untested on real Windows hardware.

### Mac 2.2.1 · Windows 2.2.1 BETA · 4 November 2026 · ✈️ A safer autopilot, and Racing keeps its place

- Racing: close the notch or switch tab with a race running and it now pauses and mutes, and comes back exactly as you left it (it used to start over). It is let go of after an hour away.
- Plane: the autopilot now flies like one. It looks 60 seconds ahead and climbs over mountains or away from the water instead of flying into them (and keeps flying rather than handing you the controls low down), it holds about 80% of the aircraft’s cruise speed instead of crawling at the speed you engaged at, and a resting mouse or a brush of a key no longer switches it off (you have to hold the stick for about a third of a second).
- The autopilot fix is the same as on the Mac. (Racing keeping its place when the notch closes is Mac only.) Untested on real Windows hardware.

### Mac 2.2.0 · Windows 2.2.0 BETA · 3 November 2026 · 🖥️ Hide the notch with the lid closed

- Notch: a new “Built-in display only” choice under Settings → Notch → Displays → Show the notch on. With it, the notch is hidden on every screen while the MacBook lid is closed (for example when you work on an external monitor), and it comes back when the lid opens.
- Racing: the announcer now says lap times properly. 1:28.360 was being read as “1 hour 28 minutes 36 seconds”; it now says “1 minute 28 point 3 6 0 seconds”.
- The Racing announcer fix is the same as on the Mac. (The notch display choice is Mac only.) Untested on real Windows hardware.

### Mac 2.1.99 · Windows 2.1.99 BETA · 3 November 2026 · 🏁 Racing fixed, and everything from 2.1.98

- Fix: Racing crashed as soon as you opened it in 2.1.98 (a crash in the new leaderboard button), which is why 2.1.98 was withdrawn. It opens and plays normally again. Sorry about that.
- The friends leaderboard button in Daily Word and Daily Trivia now stays on screen, and your Daily Trivia streak can join a leaderboard too. This includes everything from 2.1.98: Daily Trivia, tic-tac-toe in Messenger rooms and the optional friends leaderboards.
- Same fixes as the Mac. Untested on real Windows hardware.

### Mac 2.1.98 · Windows 2.1.98 BETA · 3 November 2026 · ❓ Trivia, tic-tac-toe in rooms and friends leaderboards

- Daily Trivia (new) in the Games menu: one multiple-choice question a day from a bundled set of 420 (science, history, geography, nature, sport, food, tech and general knowledge), the same for everyone on the same day, with no network. You see the right answer and a short explanation, there is a streak counter and a copyable result, and a Practice mode of five random questions.
- Messenger: play tic-tac-toe with someone in a room. Press Play tic-tac-toe in a room, the other person accepts, and you take turns; both apps check every move, and rematch works. Rooms only for now (not Nearby Wi-Fi), and older versions of the app simply ignore the game messages.
- Friends leaderboards (optional, off by default) for Racing, Tetris, Plane and Daily Word: share a 6-character board code with friends and see a top 20. Nothing is sent unless you switch sharing on and join a board, and only the game, the score, the name you type and a random id are sent. The leaderboard server is being switched on separately, so until then the panel says it cannot reach the leaderboard.
- Same as the Mac. Untested on real Windows hardware.

### Mac 2.1.97 · Windows 2.1.97 BETA · 3 November 2026 · 🔇 No more beeps in qualifying

- Racing: no more Mac error beep during qualifying and the setup lap. The game now claims every key while a session is running (it only did so in the race, the countdown and the formation lap), and the full-screen game window no longer beeps at keys nothing uses.
- Same Racing key fix as the Mac. Untested on real Windows hardware.

### Mac 2.1.96 · 3 November 2026 · 🖥️ Racing and Plane in full screen

- Games: Racing and Plane now have a Full screen button (bottom-right corner of the game). It opens the game in its own window that fills the screen and closes the notch; ⌘W closes the window and ends the game. Plane opens its own copy, so the flight the notch keeps for you is not disturbed.

### Mac 2.1.95 · 3 November 2026 · 🔒 Lock only the tabs you choose

- Security: a new “Only lock some tabs” option (off by default) in Settings → Security. With Lock Notch Apple on, you are asked to unlock only when you open one of the tabs you pick (Messages, Search and Games are ticked to start with; you can add Clipboard, Notes, AI, Shelf, Voice notes and Browser). Every other tab opens as normal, and the tab bar stays visible so you can move to one that is not locked. Thanks to ReyanshSingh404 for the idea.

### Mac 2.1.94 · Windows 2.1.94 BETA · 3 November 2026 · 💬 The new AI message box, on Windows too

- Mac: AI tab: the provider picker (shown before you add a key) is now a plain menu too. The old picker was a popover that could crash the app when you moved over its list (fixes the crash reports in issues 43 and 44).
- Windows: The AI tab has the new message box: the text on top, and under it drop-down menus for the provider, the model and the effort (Low, Medium, High: how hard it thinks) with Send at the right. The old searchable model popup is gone. Untested on real Windows hardware.

### Mac 2.1.93 · 3 November 2026 · 💬 A simpler AI message box

- AI tab: a new message box. The text sits on top and, under it, drop-down menus for the provider, the model and the effort (Low, Medium, High: how hard it thinks) with Send at the right. The old searchable model popover is gone. Effort adds a line to the instructions every provider gets, so it works on all of them.

### Mac 2.1.92 · Windows 2.1.92 BETA · 2 November 2026 · 🏎️ A steering wheel that turns on the spot

- Racing: the first-person steering wheel now turns about its own centre instead of swinging sideways (it used to pivot about the bottom of the rim). Full lock is 180° either way, 270° in the GT3, the wheel eases toward your keys and centres itself smoothly when you let go, and it turns the same at any speed.
- Same as on the Mac. Untested on real Windows hardware.

### Mac 2.1.90 · Windows 2.1.91 BETA · 2 November 2026 · 🛡️ Safer games and file opening

- Cookie Clicker now always uses the built-in game. It no longer loads a third-party website (cookieclicker.eu) when you open the tab, so nothing is contacted and your progress is always the saved one.
- Files received in Messenger are saved in a fresh folder under a cleaned-up name and shown in Finder instead of being opened straight away, so a received file can never launch itself or be written outside its folder.
- Daily Word can optionally use today's New York Times puzzle (fetched on request from one fixed address, nothing sent about you).
- The volume and brightness HUD keeps retrying to take over the media keys until Accessibility is allowed, with no restart needed.

### Mac 2.1.89 · Windows 2.1.89 BETA · 2 November 2026 · 🧱 Tetris and Daily Word

- Tetris (new) in the Games menu: the classic 10×20 well with a 7-piece bag, rotation with wall kicks, hold, a 3-piece preview, a ghost piece, soft and hard drop, line-clear scoring, levels that speed up every 10 lines and a saved best score. Arrows or A/D/S move, Up or W rotates, Space hard-drops, C holds, P pauses. It uses no timers or animation while you are not playing.
- Daily Word (new) in the Games menu: a five-letter word puzzle with six guesses and green, yellow and grey feedback. Everyone gets the same word on the same day (no network needed), your result is saved, there is a streak counter and an emoji result to copy, and a Practice mode for extra words.
- Tetris and Daily Word are the same as on the Mac. Untested on real Windows hardware.

### Mac 2.1.88 · Windows 2.1.88 BETA · 2 November 2026 · ♣️ Poker on Windows

- Poker is now in the Windows Games tab: play-money Texas Hold’em against the computer (blinds 10 and 20, check or call, raise 20, or fold), with a chip stack that is remembered. It uses the same hand ranking and computer opponent as the Mac app. Untested on real Windows hardware.

### Mac 2.1.87 · 2 November 2026 · 🔇 No more error beep

- No more system “bonk” beep in the notch when you press a key nothing uses: in the games (E, Q, G and the other keys a game does not claim) and anywhere else in the notch with no text box focused.

### Mac 2.1.86 · Windows 2.1.86 BETA · 2 November 2026 · 🏁 Qualifying, clean start and real circuits

- Racing: qualifying. Pick Session in the menu: cars leave the pit lane, set an out lap, a push lap and an in lap, and the slowest are knocked out after Q1 and Q2 before the top 10 fight for pole in Q3. There is a timing screen between segments, a live classification and a result screen, then the race starts from the qualifying grid.
- Racing: Clean start mode (off by default). Every car starts in the pit lane, drives out on a setup lap to its own grid box, then the formation lap, then the lights.
- Racing: manual gearbox. Press G (or pick Manual in the menu): E shifts up, Q shifts down, with a rev limiter and engine braking. DRS moves to X and serving a penalty to C while manual is on.
- Racing: real circuits look real. Monaco has a proper tight hairpin, the Fairmont Hotel, a covered tunnel with lit walls and a flash of sun at the exit, and the harbour with yachts. Yas Marina has the big billboards, grandstands, the hotel over the road, the marina and a sunset-to-night sky. Skylines and landmarks for Singapore, Las Vegas, Miami, Suzuka, Spa, Austin and Monza too.
- Lighter on the battery: brightness, clipboard and screen-recording checks run less often, the Now Playing helper backs off when nothing is playing, the keyboard-click audio engine sleeps when you stop typing, and nearby Wi-Fi discovery now runs only while the Messenger tab is open (messages from people on your Wi-Fi no longer notify you while the notch is closed).
- Same racing changes as the Mac. The battery changes are Mac-only. Untested on real Windows hardware.

### Mac 2.1.85 · Windows 2.1.85 BETA · 2 November 2026 · 🌡️ Tyre and brake temperatures

- Racing: tyre and brake temperatures are on the car panel (bottom left), one pair per wheel. Tyres warm up with speed, cornering, braking and sliding and cool in the air; the discs heat when you brake and cool on the straights. The best grip is between about 80 and 110 °C: cold or overheated tyres grip a little less, and a disc over 800 °C fades. New tyres from a pit stop start pre-warmed.
- Racing: under a yellow flag, the Virtual Safety Car or the Safety Car you now get 8 seconds to slow down before any overtaking or speeding penalty can apply.
- Racing: no start lights on the formation lap, and you park in your grid box however you like (these were Mac-only in 2.1.84; Windows now has them too).
- Same racing changes as the Mac. Untested on real Windows hardware.

### Mac 2.1.84 · 2 November 2026 · 🏁 Park in your own grid box

- Racing: no start lights on the formation lap any more; the five lights now appear only once every car is on the grid.
- Racing: you park in your grid box however you like. Stop anywhere inside your box, at any angle, and you stay exactly where you stopped (no more snapping or teleporting onto the marks). If you overshoot, reverse back into it.

### Windows 2.1.84 BETA · 2 November 2026 · 🪄 Do It says what it is waiting for

- Do It now tells you which AI and model it is asking, and counts the seconds ("Thinking · 12 s") while it waits. If the AI hasn't answered after 90 seconds the run stops and says which one was slow. For Do It, pick Gemini (its key is free) in Settings → AI.
- The file converter no longer starts PowerShell with the execution-policy bypass, which some antivirus programs dislike.

### Mac 2.1.83 · Windows 2.1.83 BETA · 2 November 2026 · ♞ Chess, a B-2 bomber and a satellite switch

- Chess (new) in the Games menu: play the computer at four levels (Beginner, Casual, Club, Strong) or a friend online. Online uses a 6-character room code, the same kind the Plane and Racing games use: open a room, share the code, your friend joins. Castling, en passant, promotion, check, checkmate, stalemate and draws are all handled, with a move list, undo against the computer, flip board and resign.
- Plane: the B-2 Spirit stealth bomber is in the hangar, a black flying wing with no tail. In Battle it is a new vehicle (24 precision bombs, 8 flares, no guns).
- Plane: satellite imagery is now its own switch, off by default. Real terrain gives you the real hills and coast; turn on Satellite imagery (only shown with Real terrain) to paint the real photo over them.
- Racing: the Safety Car and the Medical Car now feel hills and banked corners on the formation lap, like every other car (they already did during the race).
- Chess, the B-2 Spirit, the satellite imagery switch and the Safety and Medical Car fix are the same as on the Mac: the games are shared. Untested on real Windows hardware.

### Mac 2.1.82 · Windows 2.1.82 BETA · 2 November 2026 · 👥 Friends: your code in view, and Windows

- Friends: your own friend code is now always in view at the bottom right of the Friends screen, with a Copy button and a QR button, so it is easy to share without opening Settings.
- Friends: removed the confusing “Paste a QR image” button under the code box. To add someone, type or paste their code (or their notchapple://friend link); to be added, show your code or QR.
- Friends now works for everyone: the relay has been updated, so friend codes, requests and chat connect.
- Friends (BETA, new): private end-to-end encrypted chat by friend code in Messenger, compatible with the Mac app: add by code, accept or block requests, sent / delivered / read, typing, safety number, nicknames, Delete all my chat data. Your code is always shown at the bottom right with Copy and QR. Untested on real Windows hardware; Pro, like Rooms.
- Windows stores the friend keys and history in files in the app data folder (not in Windows Credential Manager), so treat the PC's user profile as the protection.

### Mac 2.1.81 · 2 November 2026 · 🖱️ Control your Mac from your iPhone

- Remote control (new, experimental, Ultimate): tap the hand in the iPhone app and the Mac replays your taps, drags, two-finger scrolling and keys. It needs three things on the Mac: Allow remote control (off by default), May control for that iPhone, and Accessibility. A red hand shows beside the notch and a notification appears while it is in use; Stop in Settings → iPhone or Control-Option-Shift-K ends it at once, and it ends if the Mac sleeps or locks.
- The iPhone app has a key bar (⌘ shortcuts, arrows, Esc, Tab, typing) and now shows what the notch is showing, alerts such as a low battery, and, only if you switch each on in Settings → iPhone, the Mac's clipboard, newest notes and open to-dos.
- Not included: an iPhone Live Activity (it needs a separate widget extension and a paid Apple Developer account for updates when the app is closed). Update the iPhone app too (NotchAppleCompanion.ipa); phones paired before keep working.

### Mac 2.1.80 · 2 November 2026 · 📱 Watch your Mac from your iPhone

- Remote view (new, experimental, Ultimate): the paired iPhone can watch this Mac's screen live. Open the iPhone app and tap Watch this Mac's screen; pinch to zoom, drag to move, pick a display. It is off until you turn on Allow viewing this Mac's screen in Settings → iPhone, needs Screen Recording, shows an eye beside the notch while someone is watching, and has a Stop button. View only: no control yet.
- Away from your Wi-Fi: install Tailscale on the Mac and the iPhone, then in the iPhone app choose Connect over Tailscale or by address. Settings → iPhone shows the Mac's Tailscale address and port (47813, changeable). The Mac only accepts connections from your own Wi-Fi or Tailscale, never the public internet, and the pairing code and sealed requests are unchanged.
- The iPhone app says clearly when Tailscale is off, the Mac is asleep or the key is wrong. Update the iPhone app too (NotchAppleCompanion.ipa in this release); phones paired before keep working.
- Friends: the message when the server isn't ready is clearer and wraps instead of being cut off.

### Mac 2.1.79 · 2 November 2026 · 👥 Friends: private chat

- Friends (new, in Messenger): a third mode for private chat with people you add by a short friend code. Your code is in Settings → Messenger (with a QR). Adding someone sends a request they must accept (or block) before either of you can message, so a code alone never lets a stranger write to you.
- Each friend gets a chat with sent, delivered and read, a typing indicator, nicknames, and a safety number to compare out loud. Messages are end-to-end encrypted; if your friend is offline the server keeps only the encrypted message for up to 14 days and deletes it when it arrives. History stays on your Mac.
- Notifications: a new message or request shows a count on the Messenger tab and the closed notch's dot, plus a macOS notification (message text can be hidden in Settings → Messenger) that stays quiet while a Focus is on.
- Privacy tools: block list, remove friend, rate limits on requests, and Delete all my chat data. Nearby Wi-Fi and anonymous rooms are unchanged.
- Needs the new relay: Friends works once the Notch Apple rooms relay has been updated (the project owner deploys it); until then the Friends screen shows that it can't connect. Windows can't use Friends yet, and Mac and Windows friends will be able to talk once it arrives there.

### Mac 2.1.78 · Windows 2.1.78 BETA · 2 November 2026 · 💬 Ask a question from the app

- Ask a question: Settings → About on the Mac, and the Windows settings, have a new "Ask a question" link that opens the website with the Ask box already open.
- The website's Ask box now answers questions about Notch Apple that its built-in answers did not cover, using Google Gemini (with Groq as a backup when Gemini is busy), from the Notch Apple docs. It knows far more modules than before. Nothing is sent until a question needs the AI, and the box says so.

### Mac 2.1.77 · Windows 2.1.77 BETA · 1 November 2026 · 🏎️ Banking and hills you can feel

- Racing, banking: the banked corners are now banked. La Monumental at the Madring is a steep 24 degree wall, the Hugenholtzbocht (T3) and the last corner (T14) at Zandvoort are about 20 degrees, and T9 at Yas Marina about 10. The outside edge and the barriers rise, the car rolls into the bank and the camera leans with it. A banked corner holds the car far better: it can take La Monumental about a third faster than a flat corner, and the computer drivers do too.
- Racing, hills you can feel: the camera now pitches up on a climb and over a crest, and the eye dips in a compression. A crest makes the car light (less grip, weaker brakes) and a dip presses it down (more grip). The computer drivers slow down for corners on a crest. A small readout above the dash shows the climb or drop and the banking.
- Racing, shared tracks can carry banking: a track code can now include a bank angle (up to 24 degrees) for each point. Older codes still work.

### Mac 2.1.76 · Windows 2.1.76 BETA · 1 November 2026 · 🏁 A fairer race

- Racing, leaving the track: the rule is stricter and easier to see. Come back in front of a car you were behind, or close on one by more than 10 m while off the track (cutting a corner), and a countdown on screen tells you to give the place back within 10 seconds or take 5 seconds. It now also applies under yellow flags.
- Racing: messages now show below the timing tower instead of over it.

### Mac 2.1.75 · 1 November 2026 · 🧹 The lock screen card is gone

- Removed the experimental "Music on the lock screen" card that came with 2.1.74: it did not show on the lock screen. Everything else is unchanged.

### Mac 2.1.74 · Windows 2.1.74 BETA · 1 November 2026 · 🔒 Music on the lock screen and a fairer race

- Lock screen (new, experimental, off by default): while your Mac is locked and music plays, a card at the top of the screen shows the song, the current lyric line (lyrics need Pro) and the battery. Turn it on in the Now Playing tab, "Music on the lock screen".
- Racing, new rule: leave the track and come back in front of a car you were behind and you must let it back through within 10 seconds, or take a 5 second time penalty. The computer drivers follow it too.

### Mac 2.1.73 · Windows 2.1.73 BETA · 1 November 2026 · 🎥 A new racing HUD, cameras and smooth hills

- Racing, bumps: the car no longer judders going up or down hills. The road height, slope and curve are now smooth between track samples.
- Racing, start: fixed the road disappearing on the grid after the formation lap.
- Racing, new look: a broadcast-style timing tower, a sector and lap-time panel, the car condition with four tyre rings, and a dash with the battery, gear, rev lights and speed. Press L to switch the tower between gaps to you and gaps to the leader.
- Racing, cameras: a new Halo cam (press V), and the first-person view now has an F1 steering wheel with a screen, shift lights and gloved hands that turn the wheel.
- Racing, start lights: the five lights now hang from an overhead gantry, four lamps to a pod.
- Racing, pit stops: a PIT LANE panel with your time in the lane and the stop time, and the pit crew in the team colour.
- Racing, cars: F1 cars have a front wing with endplates, sidepods, an airbox, a halo and a bigger rear wing, with the tyre compound colour on the sidewall.

### Mac 2.1.72 · Windows 2.1.72 BETA · 1 November 2026 · ⛰️ Real hills on the F1 circuits

- Racing, hills: every car now starts on the road (cars used to spawn under it) and no road is steeper than a real one, so tracks drawn with huge height steps (like Mountain Pass) now drive smoothly.
- Racing, F1 circuits: new elevation for all the circuits, following the 2026 circuit notes: Spa about 104 m of relief (Eau Rouge to the Raidillon crest climbs 30 m), Red Bull Ring about 65 m, Suzuka, Monaco, COTA and Interlagos about 40 m, Hungaroring about 35 m, Barcelona and Baku about 30 m, Madrid 26 m, with the street circuits and Mexico City flat.

### Windows 2.1.71 BETA · 29 October 2026 · 🪄 Do It matches the Mac

- Do It on Windows now works exactly like Do It on the Mac. Same engine and instructions to the AI, the same 40-step limit, the same pauses between steps, and the same floating bar with Approve, Skip and Stop. The notch just folds away while it works (it is no longer hidden, which could leave it stuck on starting), and the tab looks like the Mac one: status, Confirm every step, Clear, and your questions and answers in the chat. Any step that stalls now ends the run with a message that says which step.

### Mac 2.1.70 · 29 October 2026 · 🏠 Home cards stay on Home; own tab is a Settings option

- Home cards (Clipboard, Now Playing, Notes and the rest) now start on Home for everyone, and the first-run tour no longer asks where each feature should live. To turn a card into its own tab, go to Settings → Modules, find it under Home widgets and open its … menu → Make its own tab. The same menu can show it closed on Home, move it to Non-Necessities or turn it off.

### Mac 2.1.69 · 28 October 2026 · 🌑 ⌥A black screen for everyone

- ⌥A black screen is now on for everyone and listed first in Settings → Shortcuts & Hotkeys. Press Option+A to turn the screen and keyboard backlight off, and again to bring them back. If Accessibility isn't allowed yet, Settings says so, and ⌥A starts working the moment you allow it, without restarting the app.

### Windows 2.1.56 BETA · 25 October 2026 · 🔒 Safer Do it and plugins

- Do it: mouse and keyboard actions are now only accepted while a Do it run is active.
- Plugins: a plugin's ▶ action now shows the exact command and asks before it runs.

### Windows 2.1.55 BETA · 25 October 2026 · 🛠 Plane and racing fixes

- Plane: leaving the game while you are in a shared Battle now also leaves the room and stops its background timers, so it no longer keeps a connection open.
- Racing: other drivers' names in a shared race are cleaned of markup before they are shown.
- Racing: 3D hills — tracks now have elevation. The 3D view draws every track with its ups and downs, car physics respond to gravity on slopes (uphill slows you, downhill speeds you up), and the track editor can set a height on any point.

### Windows 2.1.64 BETA · 27 October 2026 · 🪄 Do It works again

- Do It no longer gets stuck. Starting a task could freeze on "starting" because the little status window with the Stop button was opened in a way Windows can't handle. Now it opens properly, and every step (screenshot, AI answer, click, typing) has a time limit, so a run that can't go on stops with a message instead of hanging.

### Mac 2.1.68 · Windows 2.1.68 BETA · 28 October 2026 · 🪨 Smoother hills

- Racing, hills: the road height is smoothed along the track, so the car no longer shakes on the hills.

### Mac 2.1.67 · Windows 2.1.67 BETA · 28 October 2026 · 🏁 Hills that look right, a real slipstream, and crowds

- Racing, hills: the road now rises and falls smoothly on the F1 circuits (no more jumps where the track changed height), with a steepest grade of about 7%.
- Racing, hills: the car tilts nose up going uphill and nose down going downhill, so it no longer sinks into the road at crests and dips.
- Racing, slipstream: a car tucked in behind another now gets up to 40% less air drag, so the gain builds while you stay close.
- Racing, crowds: stands line some straights, and the crowd bobs and cheers when an overtake happens near you.

### Mac 2.1.63 · 27 October 2026 · 📍 Put the notch anywhere

- Move the notch anywhere: Settings → Notch → Adjust placement of notch. Drag the notch where you want it on the screen (it snaps to the top edge and the centre line), then Confirm placement, Reset to top centre or Cancel. It keeps the same shape and way up, and clicking it still slides the panel down out of it.
- Fixed: the Mac build of 2.1.62 failed to compile (sending a file in Messenger), so 2.1.62 never came out for Mac. This release includes everything from 2.1.62.

### Mac 2.1.60 · Windows 2.1.60 BETA · 25 October 2026 · 🏔️ Racing: hills and elevation in the 3D view

- Racing: the grandstand crowd's cheering sound is louder and reaches full volume instantly (was ramping up over half a second and cutting off), with a third frequency band for a fuller, more crowd-like swell.

### Mac 2.1.59.1 · Windows 2.1.59.1 BETA · 25 October 2026 · 🏎️ Crowd cheer fix

- Racing: the grandstand crowd's cheering sound now plays for the full 2.7 seconds instead of cutting off at 1-2 (the noise buffer wasn't set to loop).

### Mac 2.1.59 · Windows 2.1.59 BETA · 25 October 2026 · 🏎️ Slipstream and grandstands

- Racing, slipstream: a car tucked in behind another now gets up to 40% less air drag while close, so the tow builds over a straight instead of giving only a tiny push. The HUD shows when you're in the tow.
- Racing, grandstands: three-tier stands along the straights outside the barriers, with a crowd that bobs and cheers when you pass or are passed within 160 metres.

### Mac 2.1.58 · Windows 2.1.58 BETA · 25 October 2026 · 🏎️ A real pit crew, and a boost you can feel

- Racing, pit crew: every stop now has a real crew in 3D, seven people per car: four wheel gunners with impact wrenches, a jack man, a tyre carrier and the engineer. The car lifts on its jack, and the wrench, jack and wheel-seat sounds are timed to each wheel. The wheels stay on the car in this version.
- Racing, F1 boost: B boosts from the battery, which now gives about 26% more acceleration at 2 seconds and about 12% more top speed, and lasts about twice as long, so you can use it for a real overtake.

### Mac 2.1.57 · Windows 2.1.57 BETA · 25 October 2026 · 🌧 Boost, DRS, rain and breakdowns, and the formation-lap skip fixed

- Racing: skipping the formation lap with N no longer leaves cars steering into the wall (or your view glitching) at lights out.
- Racing, F1 cars: B boosts from the battery (a meter above the speed shows what's left; braking recharges it), and E opens DRS when you're within a second of the car ahead from lap 2 (braking closes it). The computer drivers use both. Slipstream is stronger, and the HUD shows when you're in it.
- Racing, weather: dry, wet, or changeable (rain can arrive partway through and dry out again). Slicks slide in the rain, so pit for intermediates or wets (Y picks the tyres); your engineer calls it on the radio, and the others pit too.
- Racing, things go wrong: in races of 5 laps or more, a puncture can force a pit stop and, rarely, an engine fails and the car is out. Your engineer tells you to box or retire. A big crash into the barrier now ends your race too. Damage no longer paints the car black: it shows in the smoke and in a car that's slower and pulls to one side. Races can now be 10 or 20 laps long.

### Mac 2.1.54 · Windows 2.1.54 BETA · 24 October 2026 · ✨ A livelier notch, and smoother racing explained

- Smoother, livelier notch: a burst of confetti when you tick off a to-do, buttons that dip with a spring when you press them, three pulsing dots while the AI is thinking and a light that runs round its answer while it's still arriving, your name coming into focus word by word in the hello, and notifications that slide in one after another. All follow the iPhone Duo setting and Reduce Motion.
- Racing: when macOS Low Power Mode is on, the Mac's web engine draws the game at 30 frames a second instead of 60; the race now tells you so once (plug in or switch Low Power Mode off for smooth 60). The timing tower no longer covers the tyre line when you drive the Safety Car or the Medical Car.

### Mac 2.1.53 · Windows 2.1.53 BETA · 24 October 2026 · 🔧 Race engineer: typing on the Mac, and clear reasons when it can't answer

- Racing, race engineer fixes: on the Mac, typing a question (Enter in the open radio) now works in the notch: the box gets the keyboard instead of your letters going to the car. When the AI or the voice radio can't answer, the race now says why, for example that the microphone or speech recognition is switched off for Notch Apple in System Settings, or the AI provider's own error (a missing key, a busy model), instead of quietly giving the quick answer. With voice switched off, opening the radio tells you where to switch it on.

### Mac 2.1.52 · Windows 2.1.52 BETA · 24 October 2026 · 🎧 A race engineer you can ask anything

- Racing, a smart race engineer: ask anything on the radio (“what should I do on the formation lap?”, “what's the status of the car?”, “can I make these tyres last?”) by voice, or press Enter in the open radio and type it. The AI you set up in the AI tab answers in a sentence or two on the radio, knowing your race right then: position, gaps and who is around you, tyres and their age, damage, penalties, the flag, laps to go, and whether you're on the formation lap. Without an AI set up, the built-in answers are used as before, and the number keys still give instant answers. Only the question and that race summary are sent, to the AI provider you chose.

### Mac 2.1.51 · Windows 2.1.51 BETA · 24 October 2026 · ⏱ A live timing tower and tyre compounds

- Racing, a live timing tower (like issue #35 asked for the F1 tracker): position, driver, the gap to the car ahead or to the leader (real time gaps, measured where each car passed the same point), the last lap (green when it's that driver's best), the tyre and how many laps it has done, and pit stops. Cars in the pits show PIT, cars out of the race OUT. L switches between the interval, the gap to the leader and hiding the tower.
- Racing, tyre compounds: Soft (grippiest, wears fast), Medium and Hard (a bit slower, lasts much longer). Pick your starting tyres in the menu, and press Y to choose the tyres for your next pit stop. The other drivers start on a mix and choose their own at their stops. Your engineer tells you the compound and its age when you ask about tyres, and which set you'll get when you ask about boxing.

### Mac 2.1.50 · Windows 2.1.50 BETA · 24 October 2026 · 🎙 Talk to your engineer, the Medical Car on foot, and full F1 timing

- Racing, talk to your race engineer out loud: the first time you open Racing it asks whether to use the microphone. With it on, open the radio (T, or Space in the Formula One car), say your question (“how are my tyres?”, “should I box?”, “what's the gap?”), and press again to send; the engineer answers with the live numbers. Your words are turned into text on your Mac. Without the microphone the radio works with the number keys, as before. Before your first Formula One race there's a short radio check: send each of the six lines once.
- Racing, driving the Medical Car: race control tells you how the driver sounds on the way. At the crash, press F to get out, then pick the right question to ask the driver (only one tells you how they really are), stay with them for 5 to 30 seconds depending on how bad it is, and give your evaluation: red (serious), yellow or green (minor). Then you drive them back to the pits, and the Safety Car asks whether you're finished or going round one more lap. Each step scores.
- F1: the timing tower is back with the full data (GitHub issue #35): for the latest session, each driver's tyre and how many laps it has done, gap (to the leader in races, to the fastest lap in practice and qualifying), last and best laps, and pit stops. F1 has locked its own timing archive, so this now comes from OpenF1's free data.

### Mac 2.1.49 · Windows 2.1.49 BETA · 24 October 2026 · 🏆 All 24 circuits of the 2026 F1 calendar, and a smarter track assistant

- Racing: the whole 2026 Formula 1 calendar, 24 real circuits from Australia (Albert Park) to Abu Dhabi (Yas Marina): Shanghai, Suzuka, Bahrain, Jeddah, Miami, Montréal, Monaco, Barcelona, the Red Bull Ring, Silverstone, Spa, the Hungaroring, Zandvoort, Monza, Madrid, Baku, Singapore, Austin, Mexico City, Interlagos, Las Vegas and Lusail. Pick one under “F1 2026” in the menu. Each is the real layout at its real length (from the open f1-circuits map data), with the start on the main straight and the pit lane beside it.
- Racing, track assistant: new tracks look like real circuits instead of squares: an irregular loop with straights of different lengths, corners of every size both ways, hairpins with long straights in and out, and the chicanes and corners you asked for. Ask for a real circuit by name (“Yas Marina”, “Silverstone”, “the Monaco GP”) and you get the real layout. When you give a length, it adds only as many features as fit.

### Mac 2.1.48 · Windows 2.1.48 BETA · 24 October 2026 · 🚑 Formation lap fixes, Medical Car follows the field, retire and car check

- Racing, formation lap fixed: your car no longer gets stuck in its grid box a few seconds in, and the grid now follows the road, so the back rows of a big field start on the track instead of in the sand behind it.
- Racing, Safety Car and Medical Car: you can drive them straight away, formation lap included. The Medical Car now follows the field round the formation lap and the first lap, a good way back, then goes into the pits (like F1); a car that falls behind it on the formation lap is disqualified. Driving for race control, you hear race control (who has crashed and how far ahead), not a race engineer, and a red pin on the mini map shows where the crash is.
- Racing, the radio stays open while you drive: press T (or Space in the Formula One car) and pick 1 to 7; T closes it. New: 7, retire the car, and a green line shows the way into the pit lane and to your box. The engineer and commentator now use the most natural voices on your computer instead of the robotic ones.
- Racing, pit stops are timed: arriving crooked in your box, or steering or pressing the gas while the crew works, adds time to the stop.
- Racing, after you hit a barrier a car check shows for a minute (tyres and damage, on a little drawing of the car), and your engineer reads it out.
- Racing, track designer: a picture of a circuit map now traces properly even with labels, DRS boxes, sector colours and corner numbers on it, at a real track size (15 m wide road, never longer than 8 km).

### Mac 2.1.47 · Windows 2.1.47 BETA · 24 October 2026 · 🏁 Pictures in the track designer, and a proper formation lap

- Racing, track designer: “From a picture” works on the Mac now. The file picker used to open behind the notch, out of reach; it now opens in front of it, and the notch stays open until you have picked a picture.
- Racing, formation lap: cars are solid (they can touch and be damaged), the car in front no longer reverses while the queue slows, and every car parks in its own grid box. FIA rules: overtaking on the formation lap brings the black-and-white flag (give the place back); still ahead of a car that started in front of you when you reach your grid box is a 5-second penalty. Taking your own place back after being delayed is allowed.

### Mac 2.1.46 · Windows 2.1.46 BETA · 24 October 2026 · 🚦 A real F1 start, much harder racing, and talk to your engineer

- Racing, a real start: a formation lap behind the pole sitter (no overtaking), every car stops in its own painted grid box, then five red lights come on one a second with a beep each, a random hold of 0.2 to 3 seconds, and lights out. Go before the lights are out and it's a jump start (5-second penalty); after them, your reaction time is shown. N skips the formation lap, and the menu can turn it off.
- Racing is much harder: every driver races the same car as you, corners at the real grip limit (downforce included), brakes late, takes a proper racing line (out, apex, out) and defends the inside when you attack. Everyone gets a slipstream behind another car, so passing takes a real move. Hard is properly hard now; Easy and Normal are still there.
- Talk to your race engineer: hold T and press 1 to 6 (gaps, tyres, should I box, position and laps to go, pace, damage), and the engineer answers with the live numbers. Where the computer understands speech, you can just ask while holding T.
- Recovery cranes: a wrecked or stuck car is lifted over the barrier by a crane and is out of the race (DNF), instead of sitting on the track. Flags stay out until the crane is done. Running into a stopped or wrecked car is no longer your penalty.
- Safety Car: nobody can pass the Safety Car, whether the computer or you drive it; cars it hasn't reached yet slow down until it is in front of them. A car in the pit lane under the Safety Car no longer holds up everyone behind it. The Safety Car and Medical Car never get penalties or track-limit warnings, and you can reverse the Safety Car in the pit lane again.
- Sound: the engine is quieter and drops under the team radio, so you can hear your engineer. A spin on the start line no longer counts as an extra lap.

### Mac 2.1.45 · Windows 2.1.45 BETA · 23 October 2026 · 🏎️ Watch F1, and live timing as big as you like

- F1: a ▶ Watch on F1 TV button opens the official live stream in your browser (it needs an F1 TV subscription), and a new Big view opens the F1 tab in its own window: live timing, the countdown and the standings scale up to whatever size you make it, so you can keep it beside the race or go full screen. Esc closes it.
- Windows: a ▶ Watch on F1 TV button opens the official live stream in your browser (it needs an F1 TV subscription), and ⛶ Full screen makes the live timing, countdown and standings fill the screen. Esc leaves.

### Mac 2.1.44 · Windows 2.1.44 BETA · 23 October 2026 · 🎲 Racing that's different every time, and a real Safety Car

- Racing: every race is different now. The rivals' names, cars and grid places are shuffled, and each driver gets their own pace, line, reaction off the line and temperament. They make mistakes at random moments (running wide, locking a wheel, the odd spin), see the car in front (backing off or pulling out to pass) and give room to a car alongside. The pile-up that used to happen in the first seconds of every big race is gone: drivers hold their side of the grid off the line.
- Racing, a real Safety Car period: the Safety Car comes onto the track right in front of the leader and waits for them, the field queues up behind it, it stays out for a lap and comes in at the end of the next one, and the race restarts when the leader crosses the line (the leader sets the pace until then). Overtaking the Safety Car itself is a 10-second penalty.
- Racing, pit lane: computer cars now follow the pit lane all the way to the exit after their stop, instead of turning into the pit wall.

### Mac 2.1.43 · Windows 2.1.43 BETA · 23 October 2026 · 🛞 Pit stops that work

- Racing, pit stops fixed: stopping in your pit box now always works. Holding the brake used to turn into reverse the moment the car stopped, rolling you back out of the box before the crew could start. Now the crew catches the car as soon as you're in your green box and nearly stopped, holds it until the stop is done, and you can't reverse in the pit lane (as in real racing). The pit lane message also tells you how far away your box is.

### Mac 2.1.42 · Windows 2.1.42 BETA · 23 October 2026 · 🤫 Meeting mode, and a real crashed car for the Medical Car

- Meeting mode: while you're on a call (the camera is on, or the microphone has been in use for 20 seconds), the notch goes quiet. Music, scores, notification flashes and the hello stay away; volume and brightness still show. Beside the notch you see the camera or microphone (crossed out when you're muted) and the minutes left in the calendar meeting you're in, or how long the call has been going. It ends by itself when the call does. On by default; Settings → Notch Extras.
- Racing, driving the Medical Car: a crashed car now actually stops at the side of the track, smoking, where the crash happened. Drive up and stop beside it to check on the driver; the yellow flag or Virtual Safety Car stays out until you do (or about 2½ minutes pass), then the car is recovered and racing resumes.

### Mac 2.1.41 · Windows 2.1.41 BETA · 23 October 2026 · 🌡️ Heat warning, keep the notch out of screen shares, Copy as

- "Hot" beside the notch: when your Mac gets hot enough that macOS starts slowing it down (a long export, a build, a game), a small amber mark shows beside the notch, red when it's critical, and it goes away as the Mac cools. Settings → Notch Extras → Beside the closed notch.
- Privacy: a new switch keeps the notch out of screenshots, screen recordings and screen sharing, so a notification, a message or your clipboard in the notch never shows up in a meeting or a video. It's off by default (so your setup screenshots still show the notch).
- File shelf: right-click a file → Copy as → path, path with ~, Markdown link, file URL, or Base64 data (files up to 2 MB).

### Mac 2.1.40 · Windows 2.1.40 BETA · 23 October 2026 · 🚓 Safety Car periods that end properly

- Racing, race control: the Safety Car now comes out at the right pace (about 144 km/h), and the period ends when it actually enters the pit lane, with a green-flag restart (it used to stay out until a 2-minute fallback). After a restart the crashed car is recovered so it doesn't keep triggering new flags, the next incident waits a while, and race officials never collide with race cars.
- Driving the Safety Car or the Medical Car: the first incident now happens within about 15 seconds of the start (as the Safety Car it always brings you out), instead of after a minute or more.

### Mac 2.1.39 · Windows 2.1.39 BETA · 23 October 2026 · 🚓 Race control, Safety Car and flags; real-terrain runway fixed

- Flying: real terrain fixed. The runway is back (it was hidden under the real ground), and pressing Start while the real ground is still loading now waits for it instead of starting in half-loaded ground. There's also a ↻ Reload terrain button if it ever looks wrong. Heights are measured from the home airfield; land lower than it becomes low ground instead of flooding, and the real sea stays sea.
- Racing: race control with real flags. A yellow flag when a car hits the barrier (no overtaking there), the Virtual Safety Car for a wreck on track (everyone slows to a set pace), the Safety Car for a big crash (a silver GT with an orange light bar leads the pack until the track is clear, then comes in for a green-flag restart), a red flag for a huge crash or several wrecks (everyone stops, then the race restarts), a blue flag when the leader is about to lap you, and the Medical Car parks by the wreck. Overtaking under a flag, or going too fast under the VSC, earns a 5-second penalty.
- Racing: drive for race control. Choose "You drive: the Safety Car" to catch the leader and lead the pack when race control calls it, then pit when it's clear; or "the Medical Car" to race to every crash and check on the driver. You score points for each job.

### Mac 2.1.38 · Windows 2.1.38 BETA · 23 October 2026 · 🙋 Get help without a GitHub account

- Get help without a GitHub account: Settings has a "Get help or report a problem" link to a new form on the website. No sign-in is needed. Report a problem on Mac or Windows, a flight sim glitch, suggest a feature, ask a question, show your setup, or ask about your licence. Problems and ideas are posted as GitHub issues for you (your email is never shown), questions and setups go to Discussions, and licence questions stay private and are answered by email. GitHub and plain email still work too.

### Mac 2.1.37 · Windows 2.1.37 BETA · 23 October 2026 · 🤖 Track assistant, 20 new monuments, satellite imagery

- Racing: a track assistant in the track designer. Type what you want ("21 chicanes and 4 hairpins", "a fast 5 km circuit", "a desert sprint with three hairpins, called Dune Run") and it builds that track, checks it against the track rules and opens it to preview and edit. "Another version" gives a different layout. Or give it a picture of a circuit (📷 From a picture, or drop or paste an image, such as a map of Yas Marina) and it traces the layout into a drivable track.
- Flying: 20 more places with their own monuments: Delhi (India Gate, Qutub Minar), Agra (Taj Mahal), Mumbai (Gateway of India), Abu Dhabi (Sheikh Zayed Grand Mosque), Rome (Colosseum), Athens (Parthenon), Moscow (St Basil's), Istanbul (Blue Mosque), Berlin (Brandenburg Gate and TV tower), Rio (Christ the Redeemer), Toronto (CN Tower), Seattle (Space Needle), Kuala Lumpur (Petronas Towers), Singapore (Marina Bay Sands), Shanghai (Oriental Pearl Tower), Beijing (Temple of Heaven), Seoul (N Seoul Tower), Bangkok (Wat Arun), Barcelona (Sagrada Família) and Riyadh (Kingdom Centre).
- Real terrain now shows real satellite imagery of the place (Sentinel-2 cloudless by EOX, CC BY 4.0, contains modified Copernicus Sentinel data 2016) on top of its real heights, and trees grow only where the imagery shows forest.

### Mac 2.1.36 · Windows 2.1.36 BETA · 23 October 2026 · 🏁 Serve penalties in the pits

- Racing: serve a time penalty at your pit stop, like in F1. Press Q after getting a penalty: at your next stop the car stands still in the box for the penalty time before the crew goes to work, and the penalty is cleared from your race time. Press Q again to keep it added at the finish instead. Computer drivers serve theirs at their stops too.

### Mac 2.1.35 · Windows 2.1.35 BETA · 23 October 2026 · 🏁 A pit entrance you can find

- Racing: the pit entrance is now easy to find: a "PIT IN" board over the entry, a white line peeling off the track into the pit lane with chevrons, a matching line at the exit, and a HUD countdown on the run-up ("Pit entry on the left in 200 m"). The pit lane is on the start straight, on the outside of the circuit; drive in there, keep to the limiter and stop in your box (the green one).

### Mac 2.1.34 · Windows 2.1.34 BETA · 23 October 2026 · 🔫 Realistic guns and new tank models

- More realistic guns: one round in four is a glowing tracer (like a real ammunition belt), with a muzzle flash at the gun, a continuous cannon roar while you hold the trigger (a deep growl on the Gunship), a little shake, and dust and sparks where rounds hit the ground. Enemy fighters show a muzzle flash when they open fire on you.
- New tank models: sloped front armour, track runs with seven road wheels a side, side skirts, a low turret with a gun mantlet, the commander's cupola and machine gun, smoke launchers, an antenna, a stowage rack, and a longer gun with a fume extractor and muzzle brake. Enemy tanks and your own get the new look.

### Mac 2.1.33 · Windows 2.1.33 BETA · 23 October 2026 · 🪙 Coins and paint schemes fixed

- Fixed: coins and passport stamps now work. You earn them as soon as you've landed and slowed to taxi speed on a runway or helipad; before, the plane had to stop completely, which it hardly ever did.
- Fixed: paint schemes now cover the whole plane, including the ailerons, flaps, elevators and rudder, which used to stay white.

### Mac 2.1.32 · Windows 2.1.32 BETA · 23 October 2026 · 🛰 Real terrain: fly over the real ground of any place

- Real terrain (Free Flight): turn on 🛰 Real terrain under "Where in the world", then pick a place, type any city or country, or use My location. You fly over that place's real hills, mountains, valleys, coast and sea, with heights above sea level from the free elevation tiles on AWS (SRTM, GMTED and ETOPO1 data), and the home airfield and the other airports are given level ground. The world map shows the real land too.
- The flight ceiling is higher with real terrain, so you can fly over real mountains.
- Real terrain needs an internet connection the first time a place loads, and it is only used in Free Flight; the other modes keep the home valley they were built for.

### Mac 2.1.31 · Windows 2.1.31 BETA · 23 October 2026 · 🏁 Pit lane, FIA penalties, real-looking cars, and a Mac-style hello

- Hello from the notch, Mac style: the notch now writes "hello" in the same flowing handwriting as the Mac's own welcome screen, stroke by stroke, then shows your name.
- Racing cars look like real cars: every car has its own body shape, a glass cabin with sloping windscreens, round wheels that turn, headlights and brake lights, and its details (the GT3's splitter and big rear wing, the hot hatch's roof spoiler, the muscle car's bonnet stripe, the supercar's low wedge).
- A real pit lane on every circuit: on the start straight, with an entry, a pit wall, an exit and an 80 km/h limiter. Every car has its own pit box; stop in yours for new tyres and repairs (a longer stop if the car is damaged). The engineer calls you in: "Box, box."
- Tyres wear, faster when you slide, and worn tyres grip less. The HUD shows how much tyre you have left. Computer drivers pit for tyres and damage too.
- FIA-style time penalties, added to your race time: track limits (three warnings, the black-and-white flag, then 5 seconds each time), causing a collision (5 seconds, 10 for a big hit), and speeding into the pit lane (5 seconds). The results show each driver's penalties.

### Mac 2.1.30 · Windows 2.1.30 BETA · 23 October 2026 · 🌍 A bigger world: far islands, a world map, coins and a passport

- A much bigger world: the ocean around the home island now reaches more than three times as far, with six new far islands, each with its own airport: Sunset Key, Volcano Isle, Fjord Point, Eastport, Reef Harbour and Frost Island. They're a long flight across open sea, so check your fuel. Start at any of them from the menu.
- World map (Free Flight menu → 🗺 World map): the home island, all eleven airports and where you are.
- Coins and a passport: land and stop at an airport in Free Flight to earn coins. The first landing at each airport stamps your passport (+250); after that you earn more the further you flew to get there.
- Hangar: paint schemes for your plane (Sunset, Ocean, Forest, Stealth, Gold). They have prices in coins but are all free for now.

### Mac 2.1.29 · Windows 2.1.29 BETA · 23 October 2026 · 🚢 Sea battle with warships and a carrier

- Sea battle: a new Open Sea battlefield, a chain of small islands with enemy warships that sail and fire flak, island towns to bomb, and your own aircraft carrier as the home base. Fly low and slow along its deck to rearm.
- More realistic missiles: they drop off the rail for a moment, then the motor lights with a visible flame and thick smoke while it burns, and they slow down after it burns out.
- Rearming at the home base is quicker (1.5 seconds) and works from a little higher up.

### Mac 2.1.28 · Windows 2.1.28 BETA · 23 October 2026 · ✈️ Battle: fly low, bigger battlefields, cities, a home base, and day and night

- Battle, flying fixes: in Automatic you are no longer held 200 m up. You can fly right down low, and if you keep pushing the stick down you can fly into the ground. Climbing and diving now answer the stick straight away, and turning is quicker.
- Bigger battlefields: about half as big again, so you don't run off the edge so easily.
- Wings no longer snap off from pulling G. Only a long, very hard pull far past the limit can break one.
- Cities to bomb: every wave has an enemy city with houses, tower blocks and a factory, and you can name the first city yourself (Battle menu → Target city).
- Home base: a runway near the start of every front. When you run out of missiles or bombs, the HUD points you home. Fly low and slow down the runway and the ground crew rearms you and patches you up.
- More enemies in each wave (more bases, more convoys, more fighters), and enemy fire hurts you less in the Easy and Automatic settings.
- Friendly fire: your guns and bombs can now hit your own wingman, so watch where you shoot.
- Day and night: a new Day/night cycle setting, on by default. The sun rises and sets, with dawn and dusk colours and a starry night, one full day every 16 minutes. The fixed times of day are still there.
- Fixed: trees knocked down or cleared away in a battle kept showing on screen.

### Mac 2.1.27 · Windows 2.1.27 BETA · 23 October 2026 · 🏎️ Formula One: real F1 cars, F1 tracks, team radio, and a hello from the notch

- Racing, Formula One: a proper F1 car (nose and front wing, sidepods, halo, helmet, airbox, rear wing and four open wheels that turn), and a lower chase camera behind it. Pick the F1 car and every rival drives one too, for a real F1 grid.
- Up to 15 rivals (was 5).
- Formula One style tracks: Ardennes GP (in the style of Spa, with La Source, Eau Rouge, the Kemmel straight and the Bus Stop), Dunes GP (Zandvoort style) and Temple of Speed (Monza style).
- The first track is now a hairpin oval: two long straights and two tight hairpins, to learn braking and turning.
- Team radio and commentary (📻 switch): lights out, position changes, lap times and gaps, fastest laps, the final lap, damage, crashes and the chequered flag, spoken by your Mac's voices.
- Hello from the notch: when Notch Apple starts and each time your Mac wakes, an F1 car races across the notch and says hello with your name (it asks your name once; change it or turn it off in Settings → Notch Extras).
- Settings → AI shows what Notch Apple AI gives you, and that it comes with Pro ($1 once): no key to set up, ask about your screen, web search, voice, always one shortcut away.

### Mac 2.1.26 · Windows 2.1.26 BETA · 23 October 2026 · 🏎️ Racing: cars sit on the road and barriers are solid

- Racing: cars now sit on top of the track in the chase view. The road used to be drawn over the back of a car (and over other cars), which made it look sunk into the tarmac. Cars now have wheels, a shadow and a full underside on the road.
- The barriers beside the road are solid for every car, including the computer drivers: nothing gets through them, on any track. Tracks you draw in the designer are now checked so a tight bend or two close sections cannot let the barrier fold over and let cars through.

### Mac 2.1.25 · Windows 2.1.25 BETA · 22 October 2026 · 🏁 Plane racing with friends

- Plane racing with friends: in Time Trial, make a race room and send friends the 6-letter code. Everyone picks a plane, the host starts, and you all fly the same 12 hoops at once. You see the other racers' aircraft with their names, a live standings box shows who is ahead, and the results list everyone's time (or who crashed out).

### Mac 2.1.24 · Windows 2.1.24 BETA · 22 October 2026 · 🏎️ Racing: 12 tracks, 7 cars, cockpit view, crashes and a track designer

- Racing is much bigger: 12 premade tracks (Grand Prix, Speedway oval, City streets, Mountain pass, Hairpin hill, Desert run, Coast road, Frozen lake, Kart track and the first three), and a garage of 7 cars: Formula One, GT3 Racer, Supercar V10, Muscle, Hot Hatch, Street GT and Drift King, each with its own top speed, grip, brakes, toughness and gearbox (stats shown in the garage).
- Three views, switched with V: chase camera, cockpit (a steering wheel that turns with the front wheels, paddles that flash at each gear change, shift lights, speed and rev dials, a mirror; the F1 car has its halo and wheel display) and the old top-down view.
- Real engine sound from each car's revs and cylinders (a V8 rumbles, the V10 and F1 scream), gear changes you can hear, squealing tyres, wind, grass rumble and crash sounds. M or the app's Sound switch turns it all off.
- Crash physics: solid barriers you bounce and scrape off, car-to-car impacts that push and spin both cars, damage that slows and pulls the car, sparks, flying bodywork, smoke and flames from a wreck.
- Track designer: click to draw a circuit or a sprint, drag points to shape it, pick width, scenery and laps. It checks the road as you draw, then drive it at once, save it to your track list, or share it with a code. Online rooms can race on a drawn track: friends get it automatically.
- Fixed: the Hairpin hill track used to cross over itself.

### Mac 2.1.23 · Windows 2.1.23 BETA · 22 October 2026 · ⛶ Full screen button for every small game

- Every small game now has a Full screen button (the little corner arrows on Mac, "⛶ Full screen" on Windows): 2048, Snake, Breakout, Memory, Reaction, Cookie Clicker, Runner, Blackjack and Poker open in a big window that fills the screen, easy to see from a distance. Solitaire already had one.

### Mac 2.1.22 · Windows 2.1.22 BETA · 22 October 2026 · 🔇 Airplane sound switch fixed, 🌍 World Clock: every country and region

- The Sound switch is now always obeyed in the airplane game: with it off, the game's audio engine is shut down completely and checked every frame, so no engine, warning or effect sound can slip through.

- World Clock: search by country, state or well-known city, not just the time zone's city name. Type India, Mumbai, Texas, California, Dubai or Queensland and it finds the right time. Every country is listed, and each region with its own time (all of the USA's, Australia's, Russia's, Brazil's, Canada's and so on). The clock shows the name you picked.

### Mac 2.1.20 · Windows 2.1.20 BETA · 22 October 2026 · 🔇 Sound switch works for the airplane game

- The Sound switch in the Games list now also turns the airplane game's sound (engine, warnings, effects) on and off. Before, it only affected the other games.

### Mac 2.1.19 · Windows 2.1.19 BETA · 22 October 2026 · 🚩 Capture the Flag

- New game: Capture the Flag, in the Games tab on Mac and Windows. Two teams fight round walls and crates: steal the other team's flag, carry it home to your own base (your own flag has to be there to score), and be first to 2, 3 or 5 captures or lead when the clock runs out. A flag you drop goes home when your team touches it or after 14 seconds, and whoever carries a flag runs faster and takes less damage.
- Play against computer teams (2 to 5 players a side, Easy, Normal or Hard, they attack, defend and chase flag thieves), or online with friends: Quick match joins an open game, or Host a game and share the 6-letter code. Empty places are filled by the computer, and with no connection it plays the computer.
- Controls: W A S D move, the mouse aims, click or Space shoots (or the arrow keys to aim without a mouse), M mutes.

### Mac 2.1.18 · Windows 2.1.18 BETA · 22 October 2026 · 🏎️ Racing game: race friends in cars

- New Racing game in the Games tab (Mac and Windows): top-down cars on a straight sprint, a curved circuit or a mixed track with straights, a hairpin and a chicane. Pick a Street GT, a Drift King or a Muscle car, and race 0 to 5 computer rivals at Easy, Normal or Hard.
- Drive with the arrows or W A S D, brake and reverse with the down key, and tap Space for the handbrake to drift round corners (skid marks and a drift score). Lap times, the best race time and a minimap are kept on your computer.
- Race friends online: choose Create room and share the 6-letter code, friends type it under Join, and the host starts the race for everyone (up to 8 drivers). Planes can already race through hoops in Plane's Hoop Rush and Time Trial; racing planes with friends is next.

### Mac 2.1.17 · Windows 2.1.17 BETA · 22 October 2026 · ✈️ Battle works offline

- Battle works offline: with no internet (or when the room server can't be reached) Start now plays a solo Battle on this computer instead of waiting for the network, and you don't need to type a name. The Battle menu says when you are offline. Online games with friends still need the internet.

### Mac 2.1.16 · 22 October 2026 · 🔒 Privacy: choose what shows beside the notch

- Privacy: Settings → Extras → Beside the notch lets you choose what appears beside the closed notch: calendar (next event and “Join”), timers and alarms, music, battery and charging, volume and brightness, messages and notifications, and everything else. “Only my calendar” keeps just the countdown to your next class or event, “Nothing” keeps the notch plain, and “Show everything” puts it all back. Nothing a passer-by could read pops up unless you allow it.

### Mac 2.1.15 · Windows 2.1.15 BETA · 22 October 2026 · 🃏 Solitaire full screen, and Lock on is T again

- Solitaire has a Full screen button: it opens the game in its own window that fills the screen, with the cards sized to fit (up to nearly four times bigger). It is the same game, so you carry on where you were, and the green button or Esc brings you back.
- The faded square glow round the open notch is gone: it was a soft shadow in your theme colour that the window cut off into a square. The notch itself is unchanged.
- Battle: Lock on is the T key again, as before. Chat in online games now opens with / instead.

### Mac 2.1.14 · Windows 2.1.14 BETA · 22 October 2026 · 💬 Chat in online Battle

- Chat in online Battle: press T to open a chat box and type to the other players. While the box is open your plane flies itself in slow circles around the middle of the field (it slows down first with the air brake), so you don't leave the battlefield; on foot you stand still. Enter sends, Enter on an empty line or Esc closes, and a button in the box hides other players' chat.
- Key change: Lock on moves from T to K (the Lock on button shows K), because T is now chat.
- Windows: the update helper now breaks away from the app before the app closes, so the installer always runs and the notch reopens (this was 2.1.13).

### Mac 2.1.13 · Windows 2.1.13 BETA · 22 October 2026 · 🪟 Windows updates that survive

- Windows: the update helper now breaks away from the app before the app closes. If the notch was started by a launcher or a task, Windows used to stop the helper when the app quit, so the installer never ran, the notch stayed closed and the old version came back when you reopened it. Now the installer runs, and the notch reopens (as the new version, or the old one if the installer failed, with a log in your Temp folder).

### Mac 2.1.12 · Windows 2.1.12 BETA · 22 October 2026 · 🗺 Battle is a journey, and a Windows update that always comes back

- Battle is now a journey on one continuous map: when you clear a wave the front moves on, and the next enemies are way ahead of you (about 2.6 km further for planes, 1.1 km for people on foot and tanks). The land goes on instead of ending in the sea, the front travels along a long road round the map, and respawns, loot, bases, fighters and the edge warnings all follow the front. In shared battles the host decides where the front is and tells everyone.
- Windows: the updater now keeps a log (NotchApple-Update.log in your Temp folder) and, if the app did not start again 15 seconds after the installer finished, starts it itself, so the notch always comes back instead of staying closed. If an update still does not take, download the installer from the website and run it, and send that log.
- Windows: T is Lock on in Battle (and the checklist everywhere else) in this version; a Windows app older than 2.0.99 still opens the checklist, which is another reason to update.

### Mac 2.1.11 · 22 October 2026 · 🪂 Online Battle on one team, F1 final classification

- Update needed for online Battle: it has a new network version, so everyone must be on 2.1.9 or newer (Windows 2.1.9 or newer) to meet in the airplane game. Older versions sit in their own empty rooms and cannot join.
- The open online game is Co-op for everybody (everyone on the green team, no Fight vote), and everyone gets 2 guided missiles per wave. Private games you open yourself can still be Co-op or Fight.
- Formula 1: when no session is on, the F1 tab shows the latest final classification (the newest race, sprint or qualifying) with gaps, fastest laps and retirements. Live sessions show the running order.

### Mac 2.1.10 · 22 October 2026 · 🏎️ Formula 1: latest final classification

- Formula 1: when no session is on, the F1 tab now shows the latest final classification (the newest race, sprint or qualifying) with gaps, fastest laps and retirements, instead of an empty page. Live sessions still show the running order.
- Housekeeping: the oldest 20 releases and their tags were removed to keep the list short.

### Mac 2.1.9 · Windows 2.1.9 BETA · 22 October 2026 · 🔄 Update needed for online Battle: everyone on one team

- Online Battle has a new network version: only people on this version or newer can meet each other, so everyone must update Notch Apple to play the airplane game with friends. Older versions now sit in their own empty rooms and cannot join, and a game started on a newer version tells you to update.
- The open game is Co-op for everybody: all players are on the same team (green) and the Fight vote is gone from it. Private games you open yourself can still be Co-op or Fight.
- Everyone gets guided missiles (2 each wave), and friends on the same code share one game and wave.

### Mac 2.1.8 · 22 October 2026 · 🏎️ Formula 1 tab fixed

- Formula 1: the F1 tab no longer spins forever. F1 has closed the public live-timing feed the tab was reading, so it now shows the running order from ESPN when a session is on or has finished, and otherwise says plainly that session timing isn't being published. The schedule, standings and favourite-team features are unaffected.

### Mac 2.1.7 · Windows 2.1.7 BETA · 22 October 2026 · 🛰 Guided missiles for everyone

- Guided missiles (G) now work for every player in a shared battle, not only the host. You fly your own missile, and when it explodes the host judges what it hit, so a friend's guided missile can destroy a base for the whole team. Everyone sees the explosion; two missiles come back each wave.
- Before, only the host could use them and anyone else got "Guided missiles are for the host". On the Online button the first player is the host, so most of your friends had no guided missiles at all.

### Mac 2.1.6 · Windows 2.1.6 BETA · 22 October 2026 · 🤝 Every percent again, and friends share one wave

- The Claude usage pulse on the closed notch is back to one for every new percent. The earlier fix that stopped false ones (wobbling numbers and mixing up accounts) stays, so it only fires when a number really goes above the highest one it already showed.
- Friends who use the same code end up in the same game and the same wave: if two players both open a game in one room at the same moment, the one that started later now joins the one already running (same wave, score and battlefield size). Waiting to find an open game is also a little longer (6 seconds) so a slow connection does not open a second game by mistake.

### Mac 2.1.5 · Windows 2.1.5 BETA · 22 October 2026 · 🔇 Plane game: sound really off

- Plane game sound: switching sound off, or closing the notch, now shuts the game's audio engine down completely instead of only muting it, so nothing can still be heard. It starts fresh when sound is wanted again.

### Mac 2.1.4 · Windows 2.1.4 BETA · 21 October 2026 · 📉 Claude usage pulse: much less often

- The Claude usage pulse on the closed notch ("5h 96% left, wk 48% left") no longer keeps coming back. It only appears when a number passes the highest one it has already shown (a reading that wobbles 4, 5, 4, 5 says nothing more), at most once every five minutes, and straight away only when usage is at 75% or more. A window that resets starts the count again.

### Mac 2.1.3 · Windows 2.1.3 BETA · 21 October 2026 · 📉 Fewer network messages, new version numbers

- Online Battle sends 5 updates a second instead of 10, to keep the shared room relay inside Cloudflare's free daily limits. Movement still looks smooth because other players' vehicles are glided between updates.
- Version numbers are tidier: Mac rolls over from 2.0.102 to 2.1.3, and Windows now uses the same number as the Mac (2.1.3, replacing the 1.101.0 style). Updates work as normal.

### Mac 2.0.102 · Windows 1.101.0 BETA · 21 October 2026 · Plane menu: shorter and quieter

- The big "How to play" card on the Plane menu now shows only until you have started a game once. After that it folds into one "How to play" button (and a Hide button to fold it again). The long explanation under Host a game is one short line, and the Full screen button only appears where full screen can work, so you no longer get "Full screen is not available in this window".

### Mac 2.0.101 · Windows 1.100.0 BETA · 21 October 2026 · Plane game: the sound really stops

- Fixed the plane game's sound that would not stop: the Sound button now silences everything (engine, warnings and spoken calls) and turns it back on properly, and closing the notch, leaving the game or hiding the window stops all sound too, including the spoken warnings that kept going in shared battles that run in the background. The old mute only set a volume that the engine sound then glided back up.

### Mac 2.0.100 · Windows 1.99.0 BETA · 21 October 2026 · Battle: flying trees and wildfire

- Battle explosions are now dramatic: a missile, bomb, rocket, shell, grenade or a burning depot throws the trees near its middle into the air (they tumble and some are on fire, and a flaming one can set the ground where it lands alight), and sets trees further out on fire.
- Burning trees give off flames and smoke for 9 to 16 seconds and then fall, and fire jumps from tree to tree, so a wildfire can spread through a wood after a missile lands close to it. On foot, standing next to a burning tree hurts.
- Every player's game picks the same trees to throw and burn, so the fire looks the same for everyone. Heat vision shows the flames through the smoke.

### Mac 2.0.99 · Windows 1.98.0 BETA · 21 October 2026 · Battle: breakable trees and rolling hills

- Trees break when you hit them: a plane's wing or nose, a tank or a van that runs into a tree breaks it (leaves fly and there is a crack), and it is gone from the picture for the rest of the battle. A strong Battle plane slows down but flies on; trees grow back in the next battle.
- The battlefields are no longer pancake flat: gentle rolling hills (up to about 40 m high, slopes of 5 to 10 degrees) so there are ridges to hide behind and to fly over, still easy for tanks and soldiers to cross.
- Automatic flying with heavy planes (the B-52) banks a little less and rolls back the short way, which fixes a rare tumble into the ground.
- In shared battles a broken tree breaks for everyone: when one player breaks a tree it falls on every other player's screen too, and players who join later see the trees that are already down.

### Mac 2.0.98 · Windows 1.97.0 BETA · 21 October 2026 · Battle: a simpler screen

- Battle looks simpler in a small window: the weapon buttons shrink to an icon with its key count so they all fit and cover less, the Vote and Leave buttons move to the bottom-left corner and the room text is hidden when there is no space, the radar shows just your height, and ground target labels no longer print on top of each other (two at most).

### Mac 2.0.97 · Windows 1.96.0 BETA · 21 October 2026 · 📶 Same Wi-Fi, same private room code

- Friends on the same Wi-Fi now get the same private room code. The Battle menu shows it as "This Wi-Fi", Host uses it and the Join box is filled in with it. The first to press Host opens the game and the others press Join; if two press Host at once, one joins the other automatically. (The Online button already puts everyone in one open game.)
- This needs the licence server update (it works out the code from your public network address and stores nothing). Until that is live, Host gives a random code as before.

### Mac 2.0.96 · Windows 1.95.0 BETA · 21 October 2026 · Battle: friends meet in the same open game

- Friends now meet in the same open game even if they picked different battlefields. Online used a separate room for each battlefield, so one friend landed in the "Green Plains" room and the other in "Island Fortress". There is now one open room: the battlefield is the one the first player picked, and you can vote for another with U. Both of you need this version. To play in a private game instead, use Single player and share its room code.

### Mac 2.0.95 · Windows 1.94.0 BETA · 21 October 2026 · Battle: hold R on foot to respawn

- On foot, tap R to reload and hold R for 1.5 seconds to respawn in the same wave (a progress message shows while you hold). Same score, same wave, nothing restarts for anyone else.

### Mac 2.0.94 · Windows 1.93.0 BETA · 21 October 2026 · Battle: open games start as Co-op

- Open games now start as Co-op, so a friend who joins is on your team (green) and not an enemy. Before, a game inherited whatever the host had picked last, and if that was Fight every other player was an enemy.
- The room bar now says which it is: "CO-OP: all one team" or "FIGHT: players are enemies", with the room code and how many are playing. Vote with U to switch.

### Mac 2.0.93 · Windows 1.92.0 BETA · 21 October 2026 · Battle: heat vision

- New heat vision in Battle (press Y or the Heat vision button): the picture goes grey, smoke, dust and haze disappear, and people, vehicles, aircraft and fires glow white so you can see them through smoke.

### Mac 2.0.92 · Windows 1.91.0 BETA · 21 October 2026 · Flight and Battle: Y levels and clearer readouts

- New Y levels: Battle markers for teammates, enemies and your wingman now show their height and how far above (+) or below (-) you they are (for example "Bob 422 m Y578 (+127)"), and your own Y is shown under the radar.
- In free flight the traffic box shows YOU Y and THEM Y heights.
- The airfield and traffic readouts use words (AHEAD, BEHIND, TO THE LEFT, TO THE RIGHT, ABOVE, BELOW, LEVEL) instead of arrows, because an up arrow made it look like the plane was climbing.

### Mac 2.0.91 · 21 October 2026 · 📈 Claude usage no longer announces rises that did not happen

- The closed notch no longer pulses "usage went up" when it had not. It compared one Claude account's percentage with another's (or with an unstable order of accounts) and read the difference as a rise; each account is now compared only with its own last reading.

### Mac 2.0.90 · Windows 1.90.0 BETA · 21 October 2026 · Battle: working votes and obvious teammates

- Fixed the vote panel: none of its buttons worked, because the panel was being rebuilt many times a second, so a click never landed. Voting for teams, enemies, field and pause works again.
- Teammates are now easy to spot: in Co-op they show in bright green with a star, a double green bracket and their name always visible, their plane or soldier is tinted green, their names in the player list are green, and they are big green dots on the radar (with a "GREEN = YOUR TEAM" note). In Fight everyone keeps their own colour.

### Mac 2.0.89 · Windows 1.89.0 BETA · 21 October 2026 · Battle: loot, healing and a Fortnite-style soldier

- Loot drops: glowing boxes with a tall beam (grey, blue, purple, gold) lie around the battlefield each wave and enemy soldiers drop some when they die. Walk over them to pick up rifle ammo, rockets, grenades, bandages, shield potions and medkits; a rarer colour gives more. The host decides who gets each one, so two players never take the same box.
- Healing on foot: H bandage (+15 health up to 75), J shield potion (+50 shield), K medkit (full health). The soldier now has a shield bar over the health bar that soaks up damage first.
- Fortnite-style walking: an over-the-shoulder third-person camera by default (first person in the scope), Space jumps, Shift runs, Ctrl or V crouches, and you aim with the cursor. Fire is now click or Enter.

### Mac 2.0.88 · Windows 1.88.0 BETA · 21 October 2026 · Battle: R respawns you instead of restarting

- Pressing R in a battle now puts you straight back in your vehicle in the same wave, with the same score and kills. It no longer restarts the whole battle for everyone. On foot, R still reloads: use Respawn in the pause menu.

### Mac 2.0.87 · Windows 1.87.0 BETA · 21 October 2026 · Battle: a growing battlefield

- For soldiers, tanks and helicopters the battlefield now starts small (40% of its radius) and grows with every wave until it is the full size at wave 7. A message tells you when it grows; at the edge you get a warning.
- The host decides the size and tells everyone each wave, so all players share the same field, and players who join later get the current size. Jets keep the full battlefield.
- The landing map shows the current play area as a white circle.

### Mac 2.0.86 · Windows 1.86.0 BETA · 21 October 2026 · Battle: parachute start with a map, and a military van

- Soldier battles now start with a parachute jump from the bus: a map shows the battlefield, you click where to land (25 seconds, then it jumps for you), float down and steer a little with W A S D.
- A military van waits beside you when you land. Walk up and press E to get in: W/S drive, A/D steer, Shift boost (up to about 115 km/h), E to get out when stopped. Other players see your van, parked or driving.

### Mac 2.0.85 · Windows 1.85.0 BETA · 21 October 2026 · 🚁 Battle: land a helicopter, get out, and RPGs

- New Helicopter vehicle (an Apache): land and stop, press E to step out as a soldier, and press E beside it to climb back in. Other players see it parked. If your soldier is lost you get a new helicopter in the same wave.
- Soldiers now carry an RPG: press 2 for the RPG (a big rocket that kills a soldier outright, 4 at a time, 2 more each wave) and 1 for the rifle.
- Enemy soldiers carry RPGs too. From wave 3 one in each squad fires rockets at you or your low-flying helicopter, and helicopter waves now include squads on foot.

### Mac 2.0.84 · Windows 1.84.0 BETA · 21 October 2026 · 🎨 Browser freeze fix, lock on ground targets, guided missiles, accent-coloured popups

- The calendar countdown ("French in 10m"), message popups and Clipboard Link popups beside the closed notch now use the accent colour you chose in Settings → Appearance instead of a fixed teal.
- Battle: the lock button (T) now also locks on to ground targets: bases, tanks, guns, trucks and fuel depots.
- Battle: new guided missiles (G): you fly the missile with the mouse or arrows while your plane flies itself, then detonate it with Space, a click or G. Two per round; in shared battles for now only the host can use them.
- Windows: opening a page in the Browser tab no longer freezes or crashes the notch. The window is now created off the main thread, where Windows used to deadlock. The lyrics overlay had the same flaw and is fixed too.

### Mac 2.0.83 · Windows 1.83.0 BETA · 21 October 2026 · 🌐 Battle: online by default, exact bombs and a lock button

- Battle now puts you in an open game: press Start and you join the wave being played, or open one if nobody is there. Single player still opens your own game and shows its room code so others can join any time.
- You must type your name before starting; it shows above you and in the player list. Players are labelled before the computer fighters.
- In shared battles the game keeps running while the notch is closed. Players can vote to pause the round (press U) and vote again to play on.
- Soldier: aim with the cursor. The crosshair follows it and the view turns when the cursor reaches the screen edge; in the scope the cursor turns the view slowly.
- Bombs land exactly on the yellow diamond where it was when you pressed B, a quick tap always drops one, and Easy and Automatic snap to a target within 45 m.
- New lock button (T): lock on to the fighter nearest your nose and keep it locked until you press T again.
- Pro: the plane now turns itself back when it heads out of the battlefield (from about 85% of the radius, earlier when fast).
- Mac: Keep Awake (Lid Closed) can switch itself off after a time you type in hours, minutes and seconds (numbers only).

### Mac 2.0.82 · Windows 1.82.0 BETA · 21 October 2026 · 🪂 Battle: eject works in shared battles

- Eject (J) now also works in shared battles with friends, and it always tells you what is stopping it (not in a jet, already on foot, the jet already crashed) instead of doing nothing.

### Mac 2.0.81 · Windows 1.81.0 BETA · 21 October 2026 · 🪂 Battle: eject, parachute and rifle

- Eject: a new button (or J) in the Battle jets. The jet goes down in flames and you float down on a parachute, then fight on foot with the rifle. When the jet is badly damaged or on fire the screen says EJECT: PRESS J. A jet that crashes and stops now lets you climb out and keep fighting on foot. If the pilot is lost on foot, a new jet comes back in the same wave.
- Ramming works: flying low into a ground target destroys it (at a cost to your jet), as hitting an enemy fighter already does.
- Two small buttons by the ? button turn spoken calls (Pull up, ATC) and TCAS traffic calls on or off while you fly. TCAS is on by default and has its own switch in the pause menu settings (a reply to the Pull up request).
- Fixed the vote card in shared battles: clicks on it no longer fire your guns, and U now opens it without the key leaking to the game.
- Fixed the airliner and slow-computer handling from last time: airliners answer the controls sooner, and a slow computer draws fewer pixels instead of flying in slow motion.

### Mac 2.0.80 · Windows 1.80.0 BETA · 21 October 2026 · ✈️ Battle: fighters fly like jets

- Easy and Automatic fighters now bank into their turns: the jet leans in and levels out instead of snapping left and right, and the turn gets wider at high speed.
- Diving is much quicker: the F-16 and F-15 can now go down about three times as fast as they climb, and a hard bank lets the nose sag a little.
- Q quick turn now ends after exactly 180°. Airliners respond faster to the controls.
- Smoother game: scenery builds faster, sound updates less often, and slow computers draw fewer pixels instead of flying in slow motion.

### Mac 2.0.79 · Windows 1.79.0 BETA · 20 October 2026 · 🎖️ Battle: Soldier on foot, two new planes

- New Soldier vehicle: walk, run, strafe and crouch with mouse look, a first- or third-person view (C), and a low-poly soldier avatar.
- The rifle has 30-round magazines (R reloads), a 4x and 10x scope on right-click or Z with range marks for bullet drop, a rifle sway that settles when still or crouched, and grenades on G.
- Enemy riflemen march at you in squads, stop to shoot and miss a lot. Your rifle does twice their damage. Multiplayer works: other players see your soldier, teammates are green.
- New war planes: the Interceptor (fastest, 12 missiles, no bombs) and the Heavy Striker (16 bombs, tough, slow to turn).
- The bomb countdown is smaller and no longer covers your plane. In Pro, a plane that leaves the battlefield now turns back by itself.

### Mac 2.0.78 · Windows 1.78.0 BETA · 20 October 2026 · 🎯 Battle: lock-on, descending and teammates

- Fixed planes refusing to go down: the pull-up assist now only steps in when you are about to hit the ground, and diving is faster in Easy and Automatic.
- Lock-on is clearer: a box and a filling ring on the target, LOCK: PRESS N when a missile can fire, and the lock stays on while the target is roughly ahead.
- Teammates show in bright green with a star; players you are fighting show in red.
- New notifications (Notifications add-on) pop up beside the closed notch with the sender or app name.

### Mac 2.0.77 · Windows 1.77.0 BETA · 20 October 2026 · 🪖 Battle is easier to fly and fight

- Easy and Automatic fly arcade style: quick smooth turns, steady climbs, no stalls or snapped wings. Q does a quick 180° turn. Pro is unchanged.
- Enemies miss more; flak is gentler. Enemy bases stand in a row ahead, the battlefields are bigger and the edge is more forgiving.

### Mac 2.0.76 · Windows 1.76.0 BETA · 19 October 2026 · 🪖 Shift boost for Battle tanks

- Hold Shift while driving a tank in Battle to boost its acceleration and raise its top speed from 13 to 20 m/s. The wave briefing now shows the boost control.

### Mac 2.0.75 · Windows 1.75.0 BETA · 19 October 2026 · 🎮 Battle, Plane and Games, easier to use

- Battle now has default-on Over-G effects with an off switch, plus a self-destruct button or X that respawns you without losing your current wave or score. The limited mouse aim ring and red boundary warning remain in place.
- Open Plane full screen from the menu or with F11. Games adds play-money Texas Hold’em against the computer.
- Claude Usage scrolls within smaller windows; the Gemini model picker handles repeated model results and overlapping refreshes safely.

### Mac 2.0.74 · Windows 1.74.0 BETA · 19 October 2026 · ⚔️ Battle is clearer and sturdier

- Battle aircraft no longer lose wings to over-G, overspeed or wingtip scrapes; speed and load are capped, and a hard nose-first ground crash remains fatal.
- Easy and Automatic warn and help pull up near the ground; Pro gets a low-altitude warning. Battle targets now have stronger markers, enemy aircraft trail smoke, and the HUD shows wave objectives, next-target direction and a short briefing.
- Fixed multiplayer wave progression getting stuck on wave 1 by resending authoritative wave snapshots to clients. (Issue #22.)

### Mac 2.0.73 · 19 October 2026 · 🧭 Clearer Battle radar help

- The Controls help now says the radar is always visible in the top-right and explains its colours. Removed the misleading **Radar** key-style badge, which looked like a button. (Reported in issue 24.)

### Mac 2.0.72 · Windows 1.73.0 BETA · 19 October 2026 · 🌐 Battle with friends

- **Play Battle with friends:** host a game and share the 6-letter code, or join with a friend's. It works on the same Wi-Fi or far apart, and Mac and Windows can play together.
- **Co-op or Fight**, with the same battlefield and the same enemies for everyone. In Fight the first to 10 kills wins.
- **Vote to change the match** (press U): Co-op or Fight, enemies on or off, the battlefield. A change passes with more than half the players. If you are shot down you are back in five seconds.
- How it works: the room code is hashed and used as a room name on the same live relay the Clipboard Link uses; the relay only passes frames between the people in the room and stores nothing. The people in the room can see your name, vehicle and position.

### Mac 2.0.71 · Windows 1.72.0 BETA · 19 October 2026 · ⚔️ Battle: a tank, flat battlefields and Automatic flying

- **Air War is now Battle, and much simpler:** pick a vehicle (fighter, gunship, bomber or **tank**), one of three flat battlefields (**Green Plains**, **Desert Dunes**, **Island Fortress**), and how you want to play.
- **Drive a tank:** W/S drive, A/D turn, the mouse or arrows aim the turret and gun, Space or a click fires an exploding shell, B the machine gun. Enemy tanks drive at you.
- **Automatic, Easy or Pro:** Automatic flies the plane for you and drops bombs only when they would hit; Easy helps your aim; Pro is full control. Co-op or Fight, and enemies on or off for target practice.
- Not yet: playing with other people (coming next).

### Mac 2.0.70 · Windows 1.71.1 BETA · 19 October 2026 · 🎮 Clear Plane controls, and the game is kept

- **Controls for every Plane mode:** a card at the start of each flight says what to press and what it does (press **?** or click the round **?** button to see it again), the menu has a "How to play" box, and the Controls tab has the full list for each mode.
- **Air War is easier:** Space or a click fires the guns, B bombs, N a missile, L flares, plus clickable weapon buttons with ammo counts.
- **The Plane game is kept when you close the notch or switch tab.** It is paused while you are away and put back exactly as it was; it is let go of after an hour.

### Mac 2.0.69 · Windows 1.71.0 BETA · 19 October 2026 · 💣 Air War

- **Air War**, a new mode in Plane: bomb tanks, trucks, bunkers, fuel depots and AA guns and shoot down enemy fighters, in waves, with a computer wingman (Co-op) or computer aces hunting you (Versus), on Easy / Normal / Hard.
- Real weapons: bombs with gravity, drag and wind and a bombsight that shows where one would land; a cannon (Enter or click); bombs (Z, hold for a stick); heat-seeking missiles (N); flares (L); a radar.
- New aircraft: the **B-52** heavy bomber (40 bombs, tail gunners) and the **A-10** gunship. Any aircraft can fight. Four new challenges.
- Not in this version: driving a tank or other ground vehicle, and fighting other people (the "Fly with others" sky is still look-only).

### Windows 1.70.1 BETA · 16 October 2026 · 🃏 Blackjack: no more empty bank

- Fixed Blackjack getting stuck at a bank of 0 after losing everything and quitting. The table now refills to 500 chips when it opens.

### Windows 1.70.0 BETA · 14 October 2026 · 🔧 Clipboard sync, messenger and speed test work again

- Fixes clipboard sync, the messenger and the network speed test being blocked by the app's connection rules in the installed app.

### Windows 1.69.0 BETA · 14 October 2026 · ✨ Smoother feel on Windows

- Tabs, buttons, tiles and list rows give a little under the cursor on press, not only on release.
- With **Reduce Motion** on, tiles no longer lift or shrink. Frosted menus and toasts become solid when transparency is reduced, and with high contrast the secondary text is brighter and borders firmer.

### Mac 2.0.68 · 19 October 2026 · 📊 Claude usage animates the closed notch

- Every whole percent of 5-hour or weekly use pulses the closed notch with how much is left of both; the numbers now refresh every minute in the background and on wake instead of going stale.

### Mac 2.0.67 · 19 October 2026 · 🍪 Cookie Clicker: start over works

- Fixed **Start over** closing the notch without resetting Cookie Clicker. The confirmation now stays inside the notch, where you can cancel or reset your progress. (Reported in issue 15.)

### Mac 2.0.66 · 16 October 2026 · 🃏 Blackjack: no more empty bank

- Fixed Blackjack getting stuck at a bank of 0 after losing everything and quitting. The table now refills to 500 chips when it opens. (Reported in issue 14.)

### Mac 2.0.65 · 14 October 2026 · ✨ Smoother, and kinder to Reduce Motion

- Reordering modules, the tour, theme choices, Home and Claude usage settle without a bounce, and use a quick fade when **Reduce Motion** is on.
- The website responds to a tap at once, follows **Reduce Transparency** and **Increase Contrast**, and its chat panel opens out of its button.

### Mac 2.0.64 · Windows 1.68.0 BETA · 14 October 2026 · 🎥 The printer's camera

- Printer Status has a **Camera** card. On P1 and A1 printers (the A1 mini, for example) **Open camera** shows the live picture, over your own network: nothing goes through the internet or a server, and nothing is saved.
- The X1, P2 and H2 printers send H.264 video the app cannot play yet: **Copy video address** gives the address to open in VLC (switch on *LAN Only Liveview* on the printer first; it does not turn the cloud features off).
- Account-connected printers use the printer's address from its reports and its access code from your account's list. Based on community documentation and tested against a simulated printer, not a real one.

### Mac 2.0.63 · Windows 1.67.0 BETA · 14 October 2026 · 🖨️ Find your printers again

- After signing in with your Bambu account, **Find printers on my account** lists your printers again with the saved sign-in: no need to sign out and in. If you are signed in and have added none, the list appears by itself.
- **Use your token (advanced):** for Google, Apple or Facebook sign-ins when no email code arrives, paste the `token` cookie from makerworld.com instead.

### Windows 1.66.0 BETA · 14 October 2026 · 📜 The Windows app is MIT

- The Windows app (the `NotchWindows` folder) is released under the **MIT licence** again, so the official Windows builds can be signed with a free open-source code-signing programme. The Mac app, the licence server and the website keep the source-available licence. See [NotchWindows/NOTICE.md](NotchWindows/NOTICE.md).

### Windows 1.65.0 BETA · 14 October 2026 · 🔒 Windows hardening

- The Windows app's web view now has a content security policy: it can only load its own files and talk to the services it needs.
- A request that carries a password, a token or a cookie never follows a redirect to a different site.
- The Windows build runs in a protected release environment (tags only) with a pinned build tool.

### Mac 2.0.62 · Windows 1.64.0 BETA · 14 October 2026 · ✈️ Clean start, and a security pass

- **Clean start** on the flight simulator's home screen: spawn on the runway with the battery, beacon and engine off, and do the whole start-up yourself (**Y** battery, **O** beacon, **S** throttle idle, **I** engine, then flaps, gear, brake). The checklist on screen walks you through it. Off, you spawn ready to roll.
- Hardening from a full review: the shared-flying relay is rate-limited per address and shows only pilots in the same part of the world, a fresh random id is made for every flight session, other pilots' data is validated, the Bambu sign-in handles redirects, sign-out and retries more carefully, and the website's admin page has a content security policy.

### Mac 2.0.61 · Windows 1.63.0 BETA · 14 October 2026 · 🖨️ Bambu sign-in without a password

- Signed up to Bambu with Google, Apple or Facebook? Use **Email me a code instead** in Printer Status: no password needed.

### Mac 2.0.60 · Windows 1.62.0 BETA · 14 October 2026 · 🖨️ Bambu account sign-in

- Printer Status can sign in with your Bambu account, so the printer does not need LAN Mode (and keeps its cloud features).
- The password goes only to Bambu and is never saved; signing out deletes the saved token.

### Mac 2.0.59 · Windows 1.61.0 BETA · 14 October 2026 · 🖨️ Printer Status note

- Printer Status explains that LAN Mode turns off the printer's cloud features (Bambu Handy, remote printing, print history).

### Mac 2.0.58 · Windows 1.60.0 BETA · 14 October 2026 · ✈️ Fly with others, procedures, night lights

- **Fly with others** (opt-in): see other Notch pilots with their callsigns.
- Step-by-step procedure for take-off, climb-out, approach and landing.
- Runway and aircraft lights glow at night.

### Mac 2.0.57 · Windows 1.59.0 BETA · 14 October 2026 · ✈️ Messages fit the screen

- The take-off and landing configuration warnings are shorter, and long on-screen messages wrap instead of running off the edge.

### Mac 2.0.56 · Windows 1.59.0 BETA · 14 October 2026 · ✈️ Cold and dark start, ATC, night and fog

- Every flight starts on a runway (the apron start is gone).
- Optional cold-and-dark start with a checklist; **I** starts the engine.
- Air traffic control clearances for take-off, approach and landing, spoken.
- Dawn, dusk and night, and haze or fog.

### Mac 2.0.55 · Windows 1.58.0 BETA · 14 October 2026 · ✈️ ILS approaches and wider taxiways

- ILS on every runway: an on-screen box with the localiser and glideslope needles, and **J** lets the autopilot fly the approach down to 45 m.
- Wider taxiways, and fast ground turns can no longer tip a jet over.
- The autopilot holds its speed properly.

### Mac 2.0.54 · Windows 1.57.0 BETA · 14 October 2026 · ✈️ Plane autopilot and solid aprons

- Autopilot for fixed-wing aircraft: **K** holds heading, height and speed; **, .** turn 5°, **[ ]** change height 50 m.
- Aprons at the new airfields are paved ground, so the nose wheel no longer breaks when turning sharply there.
- Other aircraft show their wheels when low.

### Mac 2.0.53 · Windows 1.56.0 BETA · 14 October 2026 · ✈️ Plane fixes, ground crew and traffic; your feedback

- **No more crash on start.** The bigger fighters (F-15, F-22, Su-27) were dropped onto the runway from too high because the start height ignored the model's size, so they hit it as a crash. Every aircraft now sits down cleanly (a test checks all of them). A helicopter stays put on its pad until you lift off.
- **Ground crew.** Stopped on an apron: **1** refuel, **2** catering, **3** baggage, **4** pushback (a tug pushes you back). Service trucks stand on the aprons. Airliners, business jets and turboprops now start at the **gate** by default (the Start at row has an Automatic setting).
- **Traffic.** Other aircraft cross the sky. They have diamond markers with distance, a **TRAFFIC** readout and "Traffic" call-outs; a pass within 120 m is a **Close call** challenge, and a collision tears a wing off yours and sends the other aircraft down burning. Switch it off in the Fly tab.
- **Configuration errors.** Rolling for take-off or landing without flaps in an airliner, business jet or turboprop gives a "Config, flaps" call-out, and a landing without flaps costs points in Landing mode.
- **Feedback.** About every three to four weeks the open notch asks for an idea, a problem or praise (**Not now** skips it; it is sent only when you press Send). **Settings → Help & Feedback → Count this Mac in the user numbers** (Windows: Settings → Feedback and numbers) is off until you say yes and sends only a random id, the app version, the OS version and your plan. The website has a **What people are asking for** page.

### Mac 2.0.52 · Windows 1.55.0 BETA · 14 October 2026 · 🏝 A much bigger Plane map, and a security pass

- **More airfields.** Four new ones: **Seaside** on the southern plain, and **Coral Island**, **Palm Atoll** and **Lighthouse Cay**, each on its own hilly island in the sea to the south. Each has a runway with markings and lights, an apron with a hangar, a windsock and a helipad (helicopters start there when you choose it).
- **Start anywhere.** A new **Start at** row in the Fly tab picks the airfield for Free Flight. The screen shows the nearest airfield, how far it is and which way to turn.
- **Hardening.** A full code review found and fixed: links such as `notchapple://keepawake?minutes=…` could crash the app with a huge or invalid number; an unreadable saved-keys file could wipe every saved key (a copy is kept now); a restored settings backup could change where your Home Assistant token is sent; PairDrop accepted unlimited sizes and skipped macOS's download warning; plugins could be asked to run every second. On Windows, backups no longer carry tokens or printer codes (and restoring one can't overwrite them), the web helper no longer accepts look-alike local addresses or redirects, only data files can be saved to the temp folder, and VPN profiles lose any lines that could run programs.

### Mac 2.0.51 · Windows 1.54.0 BETA · 14 October 2026 · 🔄 Updates work again, and helicopters fly properly

- **Updates.** "Couldn't reach GitHub" came from GitHub allowing only 60 anonymous requests an hour per address, which a shared network uses up. Notch Apple now reads the newest release from a small file on its website, then from GitHub's release feed, and only then from the API.
- **Helicopters.** The stick now leans the helicopter and it settles at that lean (right goes right, **up goes forward**), the collective (**W / S**) stays where you leave it, the rotor damps vertical motion so a steady collective gives a steady climb, the tail rotor turns at a sane rate, and the blades lie flat in the disc instead of standing up.
- **Helipads.** A helicopter now starts on a **helipad** (one at the airfield, one on the mountain plateau). Landing mode asks you to land on the H. New challenges: **Hover steady**, **On the H**, **Top of the world**.
- **Mountain strip.** Landing and stopping there now counts however you got there (it used to need a take-off from the runway first).
- **Printer Status.** The Bambu tab is now called **Printer Status**, its settings screen is laid out properly, and it lists the steps to connect a printer.

### Mac 2.0.50 · Windows 1.53.0 BETA · 13 October 2026 · 🖨 Bambu Lab printers, and helicopter emergencies

- **Bambu Lab tab.** Watch your 3D printer from the notch, straight from the printer on your Wi-Fi (IP address, access code and serial number from its LAN mode screen). **Green** printing, **yellow** paused, **blue** idle, **gray** offline; the file, a progress bar, time left and live nozzle and bed temperatures. While a print runs it shows beside the closed notch. One printer is free; more need Pro.
- **Safe by default.** The printer signs its own certificate, so Notch Apple remembers the first one it sees and refuses a different one (**Trust new certificate** after a firmware update). Nothing leaves your network; the access code is kept in a file only you can read.
- **Warnings and sounds.** A red glow and a notification when the nozzle is over 300°, the bed over 110°, a heater runs 15° over its target, or the hotend keeps heating with the heater off (heat creep). A soft sound and a tap when a print pauses, finishes or fails. Both can be turned off.
- **Plane: emergency landing.** In a helicopter press **H**: it levels the disc, controls the descent, flares and sets down gently, then hands the controls back (**H** again to take over). A new helicopter panel shows height, climb rate, ground speed, collective and rotor speed.
- **Flight Simulator in the menu bar.** Right-click the menu-bar icon: **Launch Flight Simulator**, then **Pause or Resume**. Also `notchapple://flight` and `notchapple://flight/pause`.
- **Fixes.** A crash that could happen while a small overlay window (the peek, the command palette, the ruler, full-screen lyrics) resized. The app is written **Notch Apple** everywhere. The website now lives in this repository, in `web/`.

### Mac 2.0.49 · Windows 1.52.0 BETA · 10 October 2026 · 🌬 Plane: weather, touchdowns and crashes

- **Weather in the Plane menu.** A **Weather** panel with a **0–90 kt crosswind** (left or right), a **headwind / tailwind** slider and **turbulence** from None to Extreme, plus presets (Calm, Breezy, Crosswind landing, Storm, Hurricane, Random). The panel's wind box shows the wind, gusts, cross and head components and your ground speed.
- **Touchdowns and gear.** Each wheel is a tyre on an **oleo strut** (stiffens as it compresses, damps harder going down, can bottom out), with real **tyre side force** so a crabbed crosswind landing squeals and straightens. Spin-up chirp and **smoke**, **skids and burst tyres** (light planes), differential braking, nosewheel steering, ground spoilers, **reverse thrust (X)** and **tilting bogie trucks** on the big airliners. Bounces, porpoising, one-wheel rolls, wingtip scrapes and **strut damage** depend on how you land, and every touchdown gets a rating.
- **Crashes, even more real.** The plane breaks into a **nose, fuselage, tail, wing panels, engines and gear legs** that tear off where they really would; shallow impacts **skip** before breaking up; **fire** needs a torn tank and a spark; wrecks leave a **gouge**, smoke drifts with the wind, a ditched plane **floats then sinks**. Slow-motion at the big impact, layered crash sounds, and a more detailed crash report.

### Mac 2.0.48 · Windows 1.51.0 BETA · 10 October 2026 · Six more fighter jets

- **Plane: six more fighters** beside the F-35: **F-16 Falcon, F-15 Eagle, F/A-18 Hornet, Eurofighter Typhoon, F-22 Raptor and Sukhoi Su-27**. Each has its own wing shape, tail (single, twin or canted), colours, afterburner and retractable gear; the Typhoon is a delta with canards; the twins have two nozzles. Like the F-35 they only say "Pull up".
- **Flaps:** press **F** again after the last notch and they come back up.

### Mac 2.0.47 · Windows 1.50.0 BETA · 10 October 2026 · ✈️ Plane Sim: far more realistic

- **Flying that behaves.** A proper **stall** (buffet, then a wing drops), **spins** in the light planes, **ground effect**, induced drag, **wind, gusts and turbulence** (worse near the ground and over hills, with a wind arrow), thinner air with height (true versus indicated speed), and heavy planes that respond slowly. Pull too hard or go too fast and the **g-limit** matters: a g readout with a vignette, and wings that fail past it.
- **Real landings.** Each wheel has a **spring and damper**: a hard landing bounces, the nose gear can collapse, tyres can burst, tails can strike, and crosswinds push you sideways. Different surfaces (runway, grass, mud, sand) grip differently.
- **Crashes like real life.** What happens depends on speed, angle and what you hit: gear damage, **belly slides** with sparks, wings and tail **shearing off** on a rough field, a **fireball**, scattered **debris** and a burning **wreck** after a fast impact, **ditching** in water. The wreck keeps its momentum and tumbles until it stops. A **crash report** says what went wrong and whether it was survivable.
- **A new world.** A much **bigger island**: mountains to 1.9 km with snow, a lake, rivers, beaches, farmland, **forests**, villages, a town, a city, roads, pylons, **wind turbines**, a lighthouse and the bridge; detailed rock and snow, a real **sky** with haze and a sun, clouds, and **water** with sun glint and shore foam.
- **A real airfield.** Runway markings and numbers, edge, threshold and approach lights, **PAPI lights** that turn red or white with your glide angle, taxiways, hangars, a tower, a terminal and windsocks.
- **Better models and seven new aircraft.** Rebuilt planes with rounded fuselages, swept wings, engines with fans, **moving flaps, ailerons and rudders**, folding gear and working lights. New: **Cirrus SR22**, **Pilatus PC-12**, **Cessna Citation**, **Embraer E175**, **Airbus A220**, **Boeing 787** and the **F-35 Lightning** (afterburner, 9 g). 15 planes in all, sorted by kind.
- The fly-over cities (Dubai, London, Paris, New York, Tokyo, Sydney, Cairo, San Francisco, or your location) and the leaderboard work in the new world.

### Mac 2.0.46 · Windows 1.49.0 BETA · 10 October 2026 · Drop zones as cards

- **The Shelf, Convert and Share drop zones are now cards**: an icon tile, "Drop a file here" and "or click to browse". Drag a file within about 180 points and the card leans towards it, glows and says "Bring it closer"; over it, "Let go to add it".

### Mac 2.0.45 · 10 October 2026 · Files can reach the notch

- **A dragged file no longer slides underneath the notch.** With *Keep the notch visible in full-screen apps* on, the notch sat above the layer macOS draws dragged files on, so it never received them. While you drag a file the notch now steps below that layer, then goes back up when you let go.

### Mac 2.0.44 · 10 October 2026 · Drop anywhere on the open notch

- **A file dropped anywhere on the open notch** goes to the Shelf (or Convert when that tab is showing), not only inside a tab's own drop area. Drag events are now logged so a drop that fails can be traced.

### Mac 2.0.43 · 10 October 2026 · Dragging a file to the notch, for real

- **Drag a file to the top centre of the screen and the notch opens** for the drop, from a Finder window or the desktop. The 2.0.38 attempt never fired (macOS sends no mouse events to other apps during a drag); it now watches the pointer.

### Mac 2.0.42 · 10 October 2026 · Drops work again

- **Dropping files onto the notch works again** (Shelf, Convert, Share, Launcher, Wallpaper, AI). 2.0.37's new drop handling stopped drops registering; the glow and label stay, on the standard handler.

### Mac 2.0.41 · 10 October 2026 · Cassette mode redone, and a pin that holds

- **Cassette mode** is now the big tape on the Now Playing tab with the controls beside it, and a **Cassette mode in Now Playing** switch in Settings → Extras keeps it on or off for good.
- **The pin holds:** a pinned notch stays open when you click the desktop or another app; only Esc, the close button or the shortcut close it.

### Mac 2.0.40 · 10 October 2026 · The AI provider picker

- The AI tab's **provider** list is now a searchable picker with a hover preview (free or paid, on this Mac, ready or needs a key), matching the model picker.

### Mac 2.0.39 · 10 October 2026 · Cassette mode on the Now Playing tab

- The **Now Playing** tab has a tape button next to Open Player (and Home's card has one too): it swaps the cover for a cassette.

### Mac 2.0.38 · 10 October 2026 · Dragging files to the notch

- **Drag a file to the top centre of the screen and the notch opens** for the drop, even when its closed shape is hidden, covered by a full-screen app or under another window (before, the drag just carried on across the desktop).

### Mac 2.0.37 · Windows 1.48.0 BETA · 10 October 2026 · 🧲 A nicer feel, and two card games

- **Magnetic drop zones** (Shelf, Convert, Share, Launcher, Wallpaper, AI tab): the target leans towards the file you drag, with a glow and a label.
- **Hold to clear** the Shelf or finished to-dos, with an **Undo** that counts down.
- **Searchable model picker** in the AI tab, with a preview card for each model.
- **Cassette mode** for the music player.
- **Blackjack and Solitaire** in Games.
- The pricing page now prints a **receipt** after a confirmed payment.

### Mac 2.0.36 · Windows 1.47.0 BETA · 10 October 2026 · ✈️ A bigger Plane world and a world leaderboard

- **About three times more map**, with plains, ranges and a sea beyond the valley.
- **Fly somewhere real.** On the Fly tab pick Dubai, London, Paris, New York, Tokyo, Sydney, Cairo or San Francisco, press **My location**, or type a city or country (matched to the nearest scenery we have). Each has its landmark beside the runway: Burj Khalifa, Tower Bridge and Big Ben, the Eiffel Tower, the Empire State Building, Tokyo Tower, the Opera House and Harbour Bridge, the pyramids, the Golden Gate Bridge.
- **World leaderboard.** Tick 🌍 when you save a score to post your name, plane and score to a shared top 100 per challenge (all time or this week). Only those three things (and the place you flew) are sent, and only when you choose; the server keeps nothing else. Scores are checked for plausibility, not proven.

### Mac 2.0.35 · 10 October 2026 · 🖼 Live wallpaper (Pro)

- **A video as your wallpaper.** The new **Wallpaper** tab plays a video behind your desktop icons on every display and every desktop. Add your own (up to 60 seconds, up to 4K, drop it on the tab) or get one of six free NASA clips (public domain, downloaded from NASA only when you press Get). It pauses on battery, in Low Power Mode, on sleep or lock, and when windows cover it; it is silent. macOS can't play video on the lock screen, so a still from the video becomes the system wallpaper, and your old wallpaper comes back when you turn it off.

### Mac 2.0.34 · Windows 1.46.0 BETA · 9 October 2026 · Notch Apple AI, included with Pro and Ultimate

- **Notch Apple AI (included)**: choose it in Settings → AI and ask, with no API key to set up. The request goes to Notch Apple's licence server, which checks your key and answers with the project's own AI account (Pro 60 messages a day, Ultimate 200). Your own keys still work with no limit. A copy of the app without a real key can't use it. It needs the server's AI key to be switched on first.

### Mac 2.0.33 · Windows 1.45.0 BETA · 9 October 2026 · Ultimate modules go private

- The Ultimate modules (Mac: Convert, Smart Home, Claude usage, Do It, Purge; Windows: Convert, Smart Home, Claude Usage, Do It) now live in a private repository and are built into the official releases only; they work as before for you. A build from the public source runs without them and those tabs say so. See [docs/PROTECTING_PAID_FEATURES.md](docs/PROTECTING_PAID_FEATURES.md).
- Flight Radar's header fits on the Mac.

### Mac 2.0.32 · Windows 1.44.0 BETA · 9 October 2026 · A new licence, and more of the paid value on the server

- **Source-available licence.** The code is now under the Notch Apple Source-Available License (copyright Aditya Jain): read it, build it, help improve it; no reselling or redistributing it and no unlocking paid features without a key. Versions before 9 October 2026 were MIT and stay MIT for those who have them.
- **Server-held content.** A real key on a registered device gets short-lived signed tokens from the licence server. They unlock **four premium Klick sounds** (Cherry MX Black, Gateron Ink, Alps, Buckling spring), downloaded on demand and never in the repository, and are required for **Clipboard Link** on the relay. Both devices need this update to link. How it works and what is and isn't protected: [docs/PROTECTING_PAID_FEATURES.md](docs/PROTECTING_PAID_FEATURES.md).

### Mac 2.0.31 · Windows 1.43.0 BETA · 9 October 2026 · 🪄 Do It, and lyrics on your screen

- **Do It (Ultimate): the AI does the task on your screen.** A new **Do It** tab: describe what you want ("fill in this worksheet", "find the cheapest option"), press **Start**, and the AI looks at your screen and clicks, types, scrolls and presses keys, one step at a time, telling you what it's doing. A bar at the bottom of the screen shows progress with a **Stop** button, and **Ctrl+Option+Esc** (Mac) / **Ctrl+Alt+Esc** (Windows) stops it from any app. It **asks first** before anything that sends, buys, deletes, posts, or involves passwords and payment, and never types passwords or card numbers; **Confirm every step** lets you approve each action; it stops after 40 steps. It needs a vision-capable model chosen in Settings → AI (Gemini, Claude, ChatGPT…) and, on the Mac, **Screen Recording** and **Accessibility**. Screenshots go to your chosen AI provider while it works, and only then.
- **Lyrics on the side of your screen (Pro).** In **Now Playing**, switch on **Lyrics on screen**: synced lyrics float along the left or right edge of your screen, Spotify-style (the current line big and bright, the lines around it dimmer), above your other apps and ignoring the mouse, fading away when nothing plays. Off by default.

### Mac 2.0.30 · Windows 1.42.0 BETA · 9 October 2026 · GPWS callouts, and games that fit

- **Realistic GPWS and callouts for the airliners in the Plane game**, spoken with your computer's own voice: take-off calls (One hundred knots, V one, Rotate, Positive rate), radio-altimeter calls on the approach (One thousand … Ten, Minimums, Retard) and warnings (Sink rate, Terrain terrain, Pull up, Too low gear / terrain / flaps, Glideslope, Bank angle). A **GPWS voice** switch is in Controls.
- **Games no longer cut off in the notch:** the Mac list scrolls and keeps Sound in view; on Windows every game scales to fit.

### Mac 2.0.29 · Windows 1.41.0 BETA · 9 October 2026 · Flight Radar, Airbus aircraft and retractable gear

- **Flight Radar** tab: a round radar centred on you with every aircraft around you, live (adsb.lol's free feed). Ranges of 25 to 200 nm, click a plane for callsign, type, registration, height, speed and heading. Your location is rounded to about 1 km, and it only asks while the tab is open.
- **Airbus A320, A350 and A380** in the Plane game, and **retractable landing gear** on the airliners (**G**): raise it after take-off, lower it to land, with gear lights, a "too low" warning and belly landings if you forget.

### Mac 2.0.28 · Windows 1.40.0 BETA · 9 October 2026 · Plane: a proper cockpit

- **Round airspeed and altimeter dials** that change with the aircraft (coloured arcs for flaps, normal flying, caution and the never-exceed line; three altimeter hands), an engine gauge (rpm or jet N1 %), fuel and flaps position.
- **Engines that sound like engines:** a piston with a propeller beat on the Cessna and Piper, a spooling jet on the 737, 747 and 777, plus wind, tyres, a stall horn and an overspeed warning.
- **Tail strikes:** rotating too steeply scrapes and damages the tail (weaker pitch and rudder; a hard scrape breaks it off). Flaps go down in notches (**F** / **V**), fuel runs out, and airliners call **ROTATE**.

### Windows 1.39.0 BETA · 9 October 2026 · Updates once a week, if you want

- **Update at most once a week**, like the Mac: off by default, and after updating the notch opens once on a card with the switch so you can turn it on or leave it off. With it on, the notification and the Update button/pill come once a week for the newest version; required security updates still appear straight away and **Check now** always shows the latest. Change it any time in **Settings → Updates**.
- This build also brings the Windows app level with the Mac: **Klick** keyboard sounds (including the Mechanical sound), **Convert**, and the Plane game fixes from Windows 1.37.0 and 1.38.0, which were built but not released on their own.

### Mac 2.0.27 · 9 October 2026 · Updates once a week, if you want

- **Update at most once a week.** Releases have been coming often, so there is now an option to be asked about updates only once a week instead of for every release. **It is off by default**; after updating, the notch shows it on the "What's new" card so you can switch it on or leave it off, and you can change it any time in **Settings → Notch → Updates** or **Settings → Updates**. With it on, the notification, the Update button and the reminders in the notch appear once a week for the newest version. Required security updates still appear straight away, and **Check now** always shows the latest.

### Mac 2.0.26 · 9 October 2026 · Top bar, ⌘E / ⌘J, calmer Tools

- Bordered group for the always-there header buttons, and a **Choose your top bar** step after installing or updating (also in Settings → Notch).
- **⌘E** opens and closes the notch, **⌘J** hides and shows it. Swipe up on the top bar closes the notch. Settings opens on the desktop you are on.
- **Tools** is a set of tiles: tap one to open it.

### Mac 2.0.25 · 9 October 2026 · ⌨️ Klick: a Mechanical sound

- **Klick has a Mechanical sound.** The classic clacky keyboard: a sharp click, a hard clack as the key bottoms out, a ring from the case and a crisp click on release. First in the list, with its own volume. Windows 1.38.0 has it too.

### Mac 2.0.24 · 9 October 2026 · ⌘J opens and closes the notch

- **⌘J** is now the shortcut that opens and closes the notch, for everyone (it replaces ⌘E and ⌃⌥N; anyone still on those moves to ⌘J once, a shortcut you recorded yourself is kept). Change it in Settings → Shortcuts & Hotkeys. While it's on, other apps don't get ⌘J.

### Mac 2.0.23 · 9 October 2026 · ☕ Coffee button, tidier Tools

- **Coffee button.** A cup beside the pin: click it to keep your Mac awake until you click it again (the same Keep Awake as in Tools).
- **Tools is tidier.** The two Keep Awake cards became one (a switch, with **Options** for the time limits and **Allow lid-closed running**), leaving three roomy cards.
- **Convert accepts drops from the notch.** Dragging a file onto the notch while on Convert stays on Convert, the whole tab takes drops, and Shelf files have **Convert…** in their menu. Windows 1.38.0 has the same fix.

### Mac 2.0.24 · Windows 1.38.0 BETA · 9 October 2026 · 🔁 Convert

- **Convert (Ultimate): turn any file into another kind.** A new **Convert** tab: drop files on it (or click **Choose files**). Each file gets a **From** picker (what it is, worked out from its name, and changeable) and a **To** picker (what it should become). Click **Convert**, or **Convert all**. The result is saved **next to the original** ("Report.pdf"), never over anything, with **Open** and **Show** buttons.
  - **Pictures:** PNG, JPEG, HEIC, WebP, GIF, BMP, TIFF, ICO, SVG, AVIF → PNG, JPG, HEIC (Mac), WebP, GIF, BMP, TIFF, ICO or PDF, and several pictures → **one combined PDF**.
  - **PDF** → a PNG or JPG of every page, or its text as Word, RTF, a web page, Markdown or text.
  - **Documents:** Word, Pages (Mac), RTF, OpenDocument, web pages, Markdown and text → PDF, Word, RTF, a web page, Markdown, text or Pages (Mac).
  - **Presentations:** PowerPoint and Keynote (Mac) → PDF, PowerPoint, Keynote (Mac), or a picture of every slide.
  - **Tables:** Excel, Numbers (Mac), CSV, TSV and JSON → Excel, CSV, JSON, TSV, a web page, PDF or Numbers (Mac).
  - **Audio and video:** MP3, M4A, WAV, FLAC, AIFF, Ogg, Opus; MP4, MOV, MKV, WebM, AVI; the sound of a video on its own; a video as a GIF.
  - **Zip** any file or folder, or unzip one. **Make them all** sets one target for every file in the list.
- **How it converts.** As much as possible is done by the computer itself. On the Mac that means Image I/O, PDFKit, the macOS text system, afconvert and AVFoundation, plus Keynote, Pages and Numbers when they're installed. On Windows it's done right in the app (pictures, text, Markdown, Word text, CSV/JSON/Excel tables, audio to WAV), plus Windows' own PDF and picture readers, and Word, PowerPoint and Excel when they're installed. **LibreOffice** (free) and **FFmpeg** (free) add old Office formats and every audio and video format. The tab shows which of these your computer has. When a file needs one, it says so, with a link (and on the Mac, `brew install ffmpeg`; on Windows, `winget install Gyan.FFmpeg`).
- **Windows 1.38.0 also includes 1.37.0's changes** (Klick and the Plane fixes, below).
- **Mac release check fixed.** The new launch check now starts the app from inside the DMG people download, so releases go out again.

### Mac 2.0.21 · 9 October 2026 · Klick asks for the permission it needs

- **Klick asks for Input Monitoring as well as Accessibility.** After an update, some Macs stayed silent because macOS wants both for hearing keys in other apps. Klick now asks for both, shows which one is missing with a button for each, and explains how to reset a permission that looks on but doesn't work after an update.
- Klick skips a click instead of erroring when the sound output is busy or changing (headphones connecting).

### Mac 2.0.20 · Windows 1.37.0 BETA · 9 October 2026 · ⌨️ Klick, and Plane controls that make sense

- **Klick (Pro): your keyboard sounds like a mechanical one.** A new **Klick** tab: switch it on and every key you type, in any app, plays a switch sound. Choose from **Cream** (deep, smooth thock), **Holy Panda** (bassy, tactile), **Blue** (loud and clicky), **Red** (light and linear), **Brown** (gentle bump), **Topre** (muted rubber-dome thock), **Typewriter** (metal clack, with a bell on Enter) and **Bubble** (playful pops). Click a sound to choose it and hear it, and the chosen one gets its own **volume slider** (each sound remembers its own volume). The space bar and Enter sound bigger, like real stabilised keys, and there is an optional key-up sound. Hearing keys in other apps needs Accessibility on the Mac; only the fact that a key was pressed is used, never what you type, and nothing leaves your computer. The sounds are made by `scripts/klick_sounds.py` and shared by both apps.
- **Plane: up climbs.** Moving the cursor **up now climbs** and down dives, and **↑** climbs too. **Invert** in Controls brings back the flight-stick way.
- **Plane: the mouse stays on the notch.** It steers inside a **small ring** in the middle of the view: the edge of the ring is full stick, so a short move is enough (higher sensitivity makes the ring smaller). It takes control once you move the cursor into the middle, so a cursor left anywhere after Take off can't tip the plane, and it lets go when the cursor leaves the game.
- **Plane: keys always work on the Mac.** The arrows, W/S and the rest reach the game even when the notch's keyboard focus is somewhere else.

### Mac 2.0.19 · 9 October 2026 · Fixes the app not opening

- **Fixed:** 2.0.17 and 2.0.18 crashed at launch (the lid-closed Keep Awake tool). If Notch Apple won't open, download this DMG and replace the app.

### Mac 2.0.18 · 9 October 2026 · Lid-closed Keep Awake asks only when used

- The password prompt for Keep Awake (Lid Closed) appears only when you flip the switch; cancelling doesn't repeat it, and opening Tools never asks.

### Mac 2.0.17 · 9 October 2026 · Keep Awake (Lid Closed)

- New tool in Tools: **Keep Awake (Lid Closed)** keeps the Mac running with the lid shut (`pmset disablesleep`). Asks for your password, auto-off under 15% battery, restored on quit.

### Mac 2.0.16 · 9 October 2026 · ⌥A turns the keyboard light off too

- ⌥A now also switches the keyboard backlight off and brings it back with the screen. **Settings → Reset keyboard brightness** fixes it if it is ever left dark.

### Mac 2.0.15 · 9 October 2026 · Edit Home in the notch, AirDrop rebuilt

- **Edit Home in the notch:** the sliders button on Home lets you move, resize (Small / Medium / Large), collapse, remove and add widgets without opening Settings.
- **AirDrop rebuilt:** it now opens from its own anchor window, reports progress, and offers "Open AirDrop window instead" if the system picker still won't show.
- **Up/down scrolling now matches left/right** on the closed notch and the tab bar.

### Mac 2.0.14 · Windows 1.36.0 BETA · 9 October 2026 · PairDrop between Mac and Windows

- **Fixed: PairDrop could not be found.** The Mac only listened while its Share tab was open. It now runs from launch (while the Share module is on), so another device can always send to it or start a chat, and a notification says when something arrives.
- **Windows has a real PairDrop now** (it used to just open a website): Receive shows your 6-digit code, Send takes theirs plus files or folders (any size, with a progress bar, drag and drop, or Choose a file/folder), and Chat opens a private conversation. You can set the name others see. It speaks the same protocol as the Mac and finds it over Bonjour, so **Mac and Windows can send to each other.**
- Tested with the real code on both sides, both ways (up to 30 MB, empty files, wrong codes, chat), and the release pipelines now run those tests. Windows may ask about its firewall the first time: allow private networks.

### Windows 1.35.0 BETA · 9 October 2026 · The Mac 2.0 calculator and to-do priorities

- **An algebra calculator** in Tools → Calculator (ported from the Mac): one step per line, values and functions you define (`a = 5`, `f(x) = x^2 + 1`), equations (`2x + 3 = 11`), quadratics with exact or complex answers, higher degrees, systems (`x + y = 5; x - y = 1`), `solve(a x + b = c, x)`, `expand`, `factor` and `diff`.
- **Tools has three pages:** Utilities, Calculator and the Translator (which used to be its own tab; the tab still works).
- **To-do priorities.** Pick High, Medium or Low with the flag, or type `!!!` / `!!` / `!` or `high:` / `med:` / `low:`. **High priority is red and pinned to the top** (switch "Sort by priority" off for the old order). Your existing tasks keep working as Medium.
- The release pipeline now runs the calculator and to-do tests, and a smoke test of the real screens, before it builds.

### Mac 2.0.13 · Windows 1.34.1 BETA · 8 October 2026 · ⌨️ Plane: M switches the mouse off

- In the Plane game, press **M** to turn mouse steering off and fly with the keys only (arrows, **A**/**D** rudder, **W**/**S** throttle); press it again to turn the mouse back on. The menu is on the pause screen (**P**).

### Mac 2.0.12 · Windows 1.34.0 BETA · 8 October 2026 · ✈️ Plane: crashes, failures and a bigger world

- **Fixed: the plane kept rolling to the right by itself.** Mouse steering read where the cursor *rested*, so a cursor left off-centre (often after clicking Take off) kept the plane banking. The mouse is now a **self-centring stick**: move it to roll or pitch, and it springs back to the middle when you stop. Hands off, the **wings roll back to level** on their own. Keys can no longer get stuck "held" when the game loses focus.
- **Realistic damage.** Clip a tree, a building, a wind-turbine blade or the ground with a wingtip and **that wing tears off**; the plane rolls hard towards the stump. Hit something with the nose or tail, or the ground too hard, and the plane **breaks up**: the wings, tail and fuselage tumble, bounce and burn, and the camera follows the wreck.
- **Failures.** **Engine failure** (glide to a field) or a **bird strike** that leaves it running rough, with smoke trailing behind. Too fast and the wings come off (**overspeed**); pull far too hard and one snaps (**over-G**). A hard landing **collapses the undercarriage** into a belly slide with sparks. A damage panel shows what still works, and failures can be set to off, rare or often in Controls.
- **A much bigger world.** Real terrain: rolling hills and forests, a ring of snowy mountains, a **river canyon** to fly down, a **strip on a plateau** in the hills, a **wind farm** with turning blades, a radio mast, a **town** with streets and taller blocks, and a **bridge** to fly under. Land in the lake and you ditch.
- **New challenges:** Canyon run, Mountain strip, Glider pilot, One-winged and Walked away.

### Mac 2.0.11 · Windows 1.33.1 BETA · 8 October 2026 · ✈️ Plane: mouse flying and new aircraft

- **Fly with the mouse.** Move the cursor left or right to bank and turn, down to pull the nose up (up pushes it down). **W** and **S** are throttle. Games → Plane → **Controls** lists every key and has a mouse **sensitivity** slider, **Invert Y** and a switch to turn mouse steering off.
- **New hangar:** Cessna 172, Piper PA-28, Boeing 737, 747 and 777 (replacing the earlier four). Airliners turn slowly, so plan ahead.

### Mac 2.0.9 · Windows 1.33.0 BETA · 8 October 2026 · ✈️ Plane, speaker balance and a lyrics view

- **Plane, a 3D flight game (Games → Plane).** Pick a plane: the **Sparrow** trainer, the **Mustang** warbird, the **Falcon** jet or the **Stunt Bipe**. Each flies differently. Then choose a challenge:
  - **Hoop Rush:** 90 seconds, 1 point for every hoop you fly through, and the hoops keep coming.
  - **Time Trial:** 12 hoops in order around the valley; fastest time wins.
  - **Landing:** you start on final approach; land softly on the centre line and stop. Points for a gentle, centred touchdown.
  - **Free Flight:** take off from the runway and explore the valley, the town, the lake and the mountains. Fly under the bridge!
- **Realistic, but not too realistic.** Lift comes from speed and angle of attack, so pulling too hard or flying too slow stalls the wing. You turn by banking, flaps add lift and drag, and touchdowns need to be gentle. A friendly autotrim holds your climb or descent when you let go. Chase, cockpit and orbit cameras, engine sound, a horizon, and STALL / PULL UP warnings.
- **Leaderboards and challenges.** A top 10 for each challenge with your name, plane and date, plus 14 challenges to unlock (a loop, a barrel roll, a butter landing, a low pass, flying under the bridge…). Everything stays on your computer.
- **Speaker balance in Now Playing.** While music plays, a slider sends the sound to the left or right speaker, and snaps back to the centre. It uses your Mac's own balance setting (the channel levels on Windows).
- **A lyrics view like Spotify's.** Click the song in Now Playing to see the cover, a progress bar and controls beside big synced lyrics that scroll with the song. The lyrics are Pro; the cover, progress and controls are free.

### Mac 2.0.6 · Windows 1.32.1 BETA · 8 October 2026 · Required bug-fix and security update

This is a **compulsory** update: every Mac on an earlier version is asked to install it.

- **The notch can always be closed with the mouse again.** Pinning it kept it open for good, so clicking outside never closed it, even after a restart. The pin now lasts only until you close the notch (Mac and Windows).
- **A close button on every notch screen,** including the lock, update, tour and what's-new screens, which hide the tab bar. Clicking in Settings or another Notch Apple window also closes the notch now.
- **Security: the hide shortcut moved from `⌘O` to `⌃⌥O`.** As a global shortcut, `⌘O` took "Open…" away from every other app, and pressing it to open a file could hide the notch instead. If you were on `⌘O`, you're moved over once. Change it in Settings → Shortcuts & Hotkeys.
- **The Non-Necessities tab no longer shows twice.** Rearranging tabs could save a tab twice. Saved orders are cleaned up, and a tab can't be saved twice any more.

### Mac 2.0.5 · Windows 1.32.0 BETA · 8 October 2026 · 🎾 Tennis

- **A new Tennis tab, on for everyone (Mac and Windows).** Every ATP and WTA match of the week, live, coming up and finished, with set-by-set scores, tiebreaks and who's serving.
- **Men, Women and Mixed** tabs, each with All, Singles and Doubles. Several tournaments in a week? Pick one from the row of chips.
- **Grand Slams go red:** the Australian Open, Roland Garros, Wimbledon and the US Open get a red banner, a 🏆 Grand Slam badge and a red glow.
- **Go back in time:** ‹ and › move a week at a time, and **🏆 Slams** jumps to any of the last four Grand Slams (or the next one).
- **ATP and WTA top 20** with points and how many places each player moved. If ESPN's rankings can't be reached, a saved list is shown instead.
- **Favourite players:** star them in the top 20, click them in any match, or type a name. Their matches come first, and while one of them plays, their live score shows beside the closed notch (or on the Windows pill), in red during a Grand Slam.
- Free, no account: ESPN's public feed, like Sports and F1. Turn it off in Settings → Modules (Mac) or Settings → Tabs (Windows).

### Mac 1.33.0 · Windows 1.31.0 BETA · 7 October 2026 · Meeting summaries

- **Meeting summaries (Ultimate):** record a calendar meeting from Today, get it transcribed, and an AI summary with Decisions, Action items and Open questions. One click adds it to the meeting's note. It records your microphone only (not other people's audio on a call), shows a reminder to tell everyone, and sends only the transcript to the AI you chose on the Mac (the audio to Gemini on Windows).
- **Windows:** Messenger now shows by default, like on the Mac.

### Windows 1.30.0 BETA · 7 October 2026 · Smoother tab switching and screen fixes

- **Smoother tab switching:** the highlight glides between tabs, the tab name opens and closes smoothly, and the page slides in from the direction you're going. It also works in Lite mode. (Issue #6.)
- **Fixed:** overlapping cards in Tools, a stray "null" in VPN, a squeezed output box in Translator, and cut-off hourly weather labels in Today.

### Windows 1.29.0 BETA · 7 October 2026 · Brightness gauge and notification peek

- **Brightness gauge** (laptop screens, off by default): shows the brightness on the pill when it changes.
- **Notification peek** (experimental, off by default): flashes the newest Windows notification beside the pill. It reads Windows' own notification list on your PC, read-only, and stores or sends nothing. It may not work on every PC; if it can't, it turns itself off and says why.
Both are in Settings → General → On the pill.

### Mac 1.32.0 · Windows 1.28.0 BETA · 7 October 2026 · Pinned notes, emoji search, named timers

- **Pinned notes on Today:** pin a note in Notes and it shows on Today (up to three).
- **Emoji and symbol search:** in the command palette type `emoji heart` or `:fire`; Return (Enter on Windows) copies it.
- **Pro:** **named timers** (`Pasta 10m`, `Egg 1:30`), **focus time by project**, **meeting notes** started from a calendar event, and **full-screen lyrics** (a full-screen window on the Mac; on Windows the lyrics fill the notch).
- **Links shelf:** Shelf → Links saves a link to read later. Only web addresses are accepted and nothing is fetched.

### Mac 1.31.0 · 7 October 2026 · Claude usage, Smart Home and more

- **Claude usage tracker (Ultimate):** your current 5-hour window, today and this week, read from Claude Code's own logs on your Mac. Weekly budget alert and a daily summary.
- **Smart Home (Ultimate):** lights, switches and scenes from Home Assistant on your own network.
- **Clipboard link:** send copied text between your Mac and Windows PC with a shared code, sealed end to end. Anything that looks like a secret is never sent.
- **Developer tools**, **wellbeing** (breaks, breathing, bedtime) with a **habit tracker (Pro)**, **daily focus goal**, **countdowns**, **music sleep timer**, **quick capture** (⌃⌥J), **panic hide** (⌃⌥⇧P) and **quick answers** in the command palette.
- **Light/dark switch** for macOS in the notch menu and command palette.
- **Optional screen flash for Claude Code** (Settings → Extras → Claude Code, off by default): a half-second green or yellow wash over every screen.
- Keys record a generic device label ("Mac (macOS 26.0)") so the admin panel can tell devices apart. Your computer's own name is never sent.

### Windows 1.27.0 BETA · 7 October 2026

Claude Code dot, Claude usage tracker, Smart Home, clipboard link, developer tools, wellbeing and habits, panic hide, quick capture, Cookie Clicker, Runner, Breakout and Memory, repeating to-dos with snooze and a "3 due" badge, stay-awake presets, snippet variables, quick answers, text size and skins, and low-battery, low-disk and internet warnings.

### 1.24.0 · 4 October 2026 · Notch Apple on your iPhone

- **Ultimate · [iPhone companion](docs/FEATURES.md#iphone-companion):** send text and links to the notch, see the Mac's battery and music, and control music, timers and Keep Awake. It works over your Wi-Fi with no server, and every message is encrypted.
- **Shortcuts on iPhone:** "Send to Mac notch" and "Get Mac status", including from the share sheet.
- **Pro · Browser video:** speed (0.5× to 3×) and skip 10 seconds for video and podcasts in Safari, Chrome, Arc, Brave or Edge.
- Support email: **notchapples.support@gmail.com**.

### 1.23.1 · 4 October 2026 · Pro and Ultimate are on sale

- Buy **Pro ($1)** or **Ultimate ($5)** on the [pricing page](https://adityajaindxb.github.io/NotchApples/pro.html). Your signed key is shown and emailed, and works on up to 3 Macs.
- **Every future update is included** for buyers, 2.0 and beyond. Add an optional tip at checkout if you'd like.
- Students can ask for a free Pro promo code.

### 1.23.0 · 4 October 2026 · The finishing touches

- **Peek:** rest the pointer on the closed notch for a one-line glance (what's playing, your next event or the weather). Click to open.
- **Swipe down to open** (Settings → Notch), and a **countdown** beside the notch 15 minutes before your next event.
- **Undo** for deleting notes, to-dos, clipboard items, shelf files and Home widgets (⌘Z works too).
- **Focus:** with a Shortcuts automation the notch stays quiet or steps aside while a Focus is on; with Pro it switches to the matching profile. [How](docs/FEATURES.md#focus).
- **AppleScript:** `tell application "Notch Apple" to run notch command "timer?minutes=5"`.
- **Pro:** Do Not Disturb toggle, send to-dos to Things or Todoist, drag-and-drop in Home.

### 1.22.0 · 4 October 2026 · Trust, and a few more extras

- **Settings → Privacy:** every permission, everywhere Notch Apple can connect to and when, and what it keeps on this Mac, with Delete buttons.
- **Settings → Help & Feedback:** feedback, and a bug report you read in full and submit yourself on GitHub.
- **Crash reports, off by default:** after a crash, review the macOS report (name and home folder removed) and send it if you like.
- **Pro:** a 12-hour and 7-day forecast for up to six cities, a meeting-time planner in World Clock, mic mute, and top apps by CPU.
- **Ultimate:** beta channel, priority support, and notes and to-dos synced through iCloud.

### 1.21.0 · 4 October 2026 · Make it yours

- **Pro · Home:** a dashboard tab of widgets (clock, weather, battery, next event, Now Playing, timer, to-do, markets) in small, medium or large.
- **Pro · Profiles:** Work, Study, Gaming or your own; each chooses your tabs and theme and switches by the app in front or the time of day.
- **Pro · Per-app rules:** hide the notch in an app, or open a tab when an app comes forward.
- **Pro · Style:** animation styles and speed, open/close sounds and haptic feel, rounded/serif/monospaced text, menu bar icon.
- **Ultimate · [Plugin SDK](docs/PLUGINS.md):** plugins show beside the notch (`activity:` lines), become Home widgets and keep running in the background.
- **Ultimate · Plugin gallery:** install community plugins from [plugins/](plugins) in one click, after reading their source.

### 1.20.0 · 4 October 2026 · Get more done

- **To-do list** in the Notes tab, saved on this Mac.
- **Pro · Notes and Reminders:** Markdown preview and `#tags`; your Apple Reminders in To-do, ticked off right there.
- **Pro · Command palette (⌃⌥P):** search and run tabs, timers, snippets, saved prompts, apps and Settings, or ask the AI.
- **Pro · Text expander:** give a snippet an abbreviation like `;sig` and type it in any app (off until you turn it on; needs Accessibility).
- **Pro · Screen tools:** screenshot markup, a screen ruler, and unit and currency conversion in the calculator (`5 km to mi`, `100 usd to eur`).
- **Pro · Shelf and clipboard:** shelf folders, auto-expiry and Share; up to 5,000 clipboard items and apps whose copies are never saved.
- **Ultimate · Scripting:** [`scripts/notch`](scripts/notch) for Terminal and more `notchapple://` commands.

### 1.19.0 · 4 October 2026 · A smarter assistant

- **Apple Intelligence** as an AI provider: free, private, on this Mac (macOS 26+ with Apple Intelligence on).
- **Pro · Web search with sources:** turn on the globe and answers search DuckDuckGo first, then cite what they used. Only your question is sent to DuckDuckGo.
- **Pro · Personas and saved prompts:** Tutor, Concise, Code reviewer, Writing coach, or your own.
- **Pro · Slash commands:** `/summarize`, `/explain`, `/eli5`, `/fix`, `/translate fr: …`, `/code`, `/web`, `/persona`, `/help`.
- **Pro · Voice:** dictate questions (on this Mac when supported) and have answers read aloud.
- **Pro · Clipboard AI:** summarise, fix, translate or explain a copied item; the result is copied back.
- **Ultimate · Automations:** prompts that run on a schedule (say a weekday-morning calendar summary), delivered as a notification and saved in History.

### 1.18.0 · 4 October 2026 · More live activities

- **Meeting pulse:** a soft glow beside the notch when a video call is about to start, with Join one click away.
- **Pro · Markets:** a watchlist of stocks and crypto with today's change and a chart; pin one beside the notch.
- **Pro · Live flight status:** altitude and speed of a tracked flight while it's in the air, pinned beside the notch.
- **Pro · More teams:** follow up to five more teams in Sports; live scores take turns beside the notch.
- **Ultimate · [Live Activities API](docs/REFERENCE.md#live-activities-api):** show your own builds, uploads or anything else beside the notch from Terminal, Shortcuts or an app.
- **Ultimate · Two at once:** two activities share the notch, one in each ear.

### 1.17.0 · 4 October 2026 · A notch that fits how you work

- **Settings → Notch:** hover delay, **hide in fullscreen apps** (videos, games, presentations), and optionally hide while the screen is recorded.
- **Keyboard and gestures:** ⌘1–⌘9 jump to a tab, ⌘[ / ⌘] step through them; long-press the closed notch for quick actions; swipe on the tab bar to change tabs, swipe up to close.
- **Welcome tour** for new installs in four steps: permissions, your tabs, your look, quick tour.
- **Search in Settings**, optional sounds and trackpad haptics (off by default), stronger contrast with Increase Contrast.
- **Pro:** resize the open notch with a live preview (or pinch it), edge trigger zones, tabs per display, remappable gestures, eight new themes (22 in all) and a theme editor with import/export (`.notchtheme`).

### 1.16.0 · 4 October 2026 · Free, Pro and Ultimate

- **Three tiers, each paid once.** Free stays complete. **Pro is $1** and **Ultimate is $5**, with no subscription, no account and every future update included. [Compare tiers](https://adityajaindxb.github.io/NotchApples/pro.html).
- **AI is free now:** ask anything, follow-ups, Markdown/math/code rendering, with your own free key or on-device Ollama. Asking about your screen (⌃⌥S), selected text, images and PDFs, and AI History are Pro.
- **Signed product keys** (`NTCH-PRO-…` / `NTCH-ULTM-…`), checked on your Mac, offline. They're shown at checkout and emailed to you, work on up to 3 Macs, and can be activated with one click (`notchapple://activate?key=…`).
- **Settings → License:** your tier, the key, Deactivate this Mac, Lost my key?, Upgrade to Ultimate ($4), Compare tiers, Terms and refunds.
- **Locked features say what they do** and which tier they need, with a small 🔒 PRO badge, and never block anything free.
- **Moved to Pro:** Launcher, Snippets, Mirror, Focus timer, meeting alerts, download progress, rain alerts, lyrics, and automatic sync across Macs. Backup and restore, F1, sports, clipboard history, window snapping, AirDrop, screenshots, Shortcuts and the world clock stay free.
- **Already bought Pro?** Your `NOTCH-…` key or access code keeps working as Pro. Donors and anyone who paid $2 get Ultimate free; [ask here](https://github.com/AdityaJainDXB/NotchApples/issues/new?labels=payment&title=Early%20supporter%20Ultimate).

### 1.15.3 · 3 October 2026

- **Clearer cricket scores:** each side's score under its name, LIVE or Result between them, and the match status ("West Indies require 166 runs") on its own line.

### 1.15.2 · 3 October 2026 · Windows, charts and a full view

- **Window capture:** hold the capture button and pick **Window under the pointer** (or make it the default in Settings → AI). Captures just that window, even if others overlap it.
- **Charts and tables** are recognised ("Looks like a chart or table") and suggest Explain, Summarize and Extract.
- **Open full view:** the conversation in a resizable window for long answers.
- **First-run setup** in the AI tab: pick free Gemini or private Ollama, Test connection, then try your first capture.
- **Settings → AI → Temperature**, and **Settings → Appearance → Settings window** (System, Light or Dark).

### 1.15.1 · 3 October 2026 · Match day, cricket and games

- **Sports:** match alerts (a notification 30 minutes before kick-off, and a flash in the notch on goals and at full time), a **league table** next to the fixtures, and **match details** (goalscorers, cards and lineups); click any score.
- **Cricket:** India's internationals and the IPL. **National teams:** World Cup, qualifiers, Nations League, Euro, Copa América, Asian Cup and friendlies.
- If ESPN is down or changes, Sports says **unavailable** instead of showing an empty tab.
- **Notch Games** *(add-on)*: 2048, Snake and a reaction test for short breaks.
- Fixed: an old "Update available" notification could stay after you'd already updated.

| | |
| --- | --- |
| ![Sports](docs/screenshots/sports.png) | ![Match details](docs/screenshots/sports-detail.png) |
| **Sports**: your team, fixtures and a league table | **Match details**: goals, cards and lineups |
| ![League table](docs/screenshots/sports-table.png) | ![India cricket](docs/screenshots/sports-cricket.png) |
| **League table** next to the fixtures | **Cricket**: India's internationals and the IPL |
| ![Games](docs/screenshots/games.png) | |
| **Notch Games**: 2048, Snake, reaction test | |

### 1.15.0 · 3 October 2026 · See it, capture it, understand it

- **Capture anything** with <kbd>⌃⌥S</kbd> (change it in Settings → Shortcuts & Hotkeys): a region on the display under the pointer, Retina-sharp with the exact size shown, the whole display, or every display. Esc or right-click cancels.
- **Any input:** paste an image or text (<kbd>⌘⇧V</kbd>), drop an image or PDF on the AI tab, or use the text selected in another app.
- **Modes:** Solve, Explain, Explain simply, Answer only, Hint, Summarize, Translate, Extract text (on your Mac), Rewrite, Code and Ask, with suggestions from a quick on-device look at the capture.
- **Streaming answers** with **Stop** (keeps what's written), **Retry** (with a new provider if you switched), **Edit**, **Copy** and export to Markdown or text. Follow-ups remember the image.
- **Readable maths** instead of raw LaTeX, code blocks with Copy, and tables.
- **History** keeps the image, mode and model; search it, reopen and continue, export, and pick how long to keep it.
- **Settings → AI:** Test connection, a "reads images" badge, a Privacy summary and capture defaults. Retired models switch to a current one automatically.
- **F1:** a favourite team; qualifying gaps and best laps.
- **What's New** in Settings → About, shown once after updating.

#### New in 1.34.1

- **PairDrop transfers complete** (1.34.0 dropped every file partway). Tested over real loopback connections, and the release pipeline now runs that test.

#### New in 1.34.0 — HUGE UPDATE for Efficiency & Modular Design

- **Home** replaces Today: always-on Devices, Notifications and Quick Add, optional Claude usage, and Clipboard, Now Playing and Quick Notes that open on click.
- **Claude usage** as green / yellow / red lights for the 5-hour window and the week, a detail arrow, a 5-second notch badge, and Pin to Home.
- **Algebra calculator** (equations, systems, factor, diff, variables) and the **Translator** inside Tools.
- **Non-Necessities**: ten rarely-used tabs in one; **Settings → Modules & Layout** to place every feature.
- **PairDrop rebuilt** (any size, folders, progress, confirmed delivery, wrong-code limit), plus **private chat** and a custom name.
- A **compulsory guided tour** after updating, ending with the layout chooser.

#### New in 1.33.2

- **Update works from anywhere.** Fixed "Can't write to …/AppTranslocation/…": when Notch Apple is opened from the DMG or Downloads, the update now installs into Applications.

#### New in 1.33.1

- **Patch log in the notch.** After an update the notch opens on what changed, with switches for new optional features and a Got it button. No separate window.
- **Gemini fallback.** A failed Gemini request is retried on the next Gemini model (up to four), with a short notice in the chat and a toast in the notch.

#### New in 1.32.5 (includes 1.32.1 to 1.32.4, which never built)

- **⌥A** blacks out the screen and brings it back; **update reminders** every 4th or 5th notch open; a **what's new window** with switches after updating; and **no more locked permission screen**.

#### New in 1.32.4

- **No more locked screen.** The required-permission screen is removed; the notch always shows your tabs. Turn Accessibility on in Settings → Permissions for the volume and brightness gauge, ⌥A and window snapping.

#### New in 1.32.3

- **Update reminders.** With an update waiting, every 4th or 5th time you open the notch it offers Update or Skip for now. Required updates have no skip.

#### New in 1.32.2

- **Required updates.** A release can be marked required; the open notch then shows only an Update now screen until you update. Settings and the menu bar keep working, and being offline never blocks you.
- **"What's new" window after updating** with a switch for each new optional feature, shown once.

#### New in 1.32.1

- **⌥A blacks out the screen and brings it back.** Option+A takes the built-in display's brightness to zero; press it again to restore the previous level. Switch it off in Settings if you type "å".
- **Fixed "Accessibility needed" when it was already on.** After an update macOS kept a stale entry; Notch Apple now clears it once per version and asks again. There is also an **It's already on: fix it** button on the setup screen.

#### New in 1.30.3

- **Add your VPN app, nothing else.** In the VPN tab click **VPN app** and pick the app you already use (Proton VPN, NordVPN, ExpressVPN, Mullvad, Surfshark, WireGuard, Tunnelblick, Tailscale… or any app). The power button opens it and turns green when your Mac has a VPN tunnel up. The custom address/username/password form is gone.
- **A required setup step.** Notch Apple needs the Accessibility permission (the volume and brightness gauge, window snapping, snippets and selected text depend on it). Until it is on, the open notch shows a setup screen; once granted, the gauge starts straight away.

#### New in 1.30.2

- **Fixed the notch sitting below the top of the screen** (1.30.0 and 1.30.1). A window-level change made for full-screen apps had lowered it under the menu bar; it is flush at the top again.
- **Fixed double volume and brightness pop-ups.** Notch Apple's gauge no longer shows on top of the macOS pop-up when "Hide the macOS pop-ups" is on but Accessibility isn't allowed yet.

#### New in 1.30.1

- **Cookie Clicker buildings unlock as you bake** (locked goals first, like the original).

#### New in 1.30.0 — a huge update

- **Claude Code status dot.** Green for 4 seconds when a Claude Code task finishes; yellow for 4 seconds when it needs your input or approval, or finishes with warnings or errors. Beside the closed notch and in the open notch's header. Settings → Notch Extras → Claude Code adds the two hooks to `~/.claude/settings.json` (after saving a copy); scripts can use `open -g "notchapple://claude-code?status=done"` or `status=attention`.
- **Pin** in the notch header: keeps it open while you drag files in.
- **A new VPN page:** one big power button, a discreet server picker, your own custom VPNs (IKEv2, OpenVPN, WireGuard) with passwords kept in Notch Apple's private file. The VPN badge is removed from the header.
- **AirDrop:** drops work anywhere on the card, files from Finder and the Desktop are read correctly, errors are shown, and a new **Text / code** tab sends strings and snippets (as text or a file).
- **Two new games:** Cookie Clicker (click multipliers, auto-clickers, saved progress) and an arcade Runner.
- **Live scores** are now inside the Sports tab; the Live tab is now **Parcels & Flights** (off by default; "Not recommended - limited usefulness for most situations, low compatibility").
- **Full-screen apps:** the notch is re-asserted as a full-screen transition settles and can't be hidden with the app, including on Macs without a hardware notch.

#### New in 1.29.0

- **Lid Fold (off by default).** Fold your desktop like a closing laptop lid: it tilts, frosts and dims, then returns. Settings → Lid Fold has **Preview**, a **timed demo** and a **⌃⌥F** fold-and-hold hotkey; on MacBooks with a lid-angle sensor, **Follow the lid** folds as you close the screen. Click, **Esc** or the hotkey always removes it; folds end by themselves (Preview about 4 s, demo 12 s, hotkey 30 s); errors, sleep, lock and display changes remove it too. It takes one still snapshot per display (needs Screen Recording; without it Preview uses a plain backdrop) and nothing leaves your Mac.
- **Acknowledgements** in Settings → About, with the licences of the projects Lid Fold builds on: Still (MIT) and LidAngleSensor (Apache 2.0). See `LICENSES/`.

#### New in 1.28.1

- **Smoother window switching.** Switching tabs now has the Duo blur-morph: the new page slides in from the side it sits on in the tab bar, coming into focus out of a blur, while the old page blurs and fades away. The two overlap while they swap, so nothing jumps. (Duo animations off or Reduce Motion on keeps the plain switch.)

#### New in 1.28.0

- **Choose and arrange your tabs by dragging.** The welcome tour asks which tabs you want and lets you put them in order by **dragging cards**: the other cards make room as you drag, **+** adds a tab, **✕** removes one, and a card dragged up into the row lands exactly where you drop it. No up and down arrows. The same organizer replaces the arrows in **Settings → Appearance → Notch tabs and order**, and it is the same list as Settings → Modules.
- **Purge menu.** The Purge tab is now a small menu: *Free up space* opens Purge, *Review removed apps* opens Purge's leftovers review, and if Purge isn't installed the tab asks *Do you want to install Purge?* Cleaning itself still happens inside Purge (it has no way for other apps to start a clean).

#### New in 1.27.3

- **Duo animation fixed.** Opening and closing the notch now has the Dynamic Island blur-morph: the shape grows out of the notch with a soft overshoot while its contents come into focus out of a blur, and on closing the contents blur away quickly as the notch tucks back in (no bounce). Reduce Motion still gives a plain fade.

#### New in 1.27.2

- **Notch switches in Settings → Modules.** *Use iPhone Duo animations* and *Keep the notch visible in full-screen apps* are now at the top of Settings → Modules as well as in Settings → Notch, so they're easy to find. Both are on by default.

#### New in 1.27.1

- **The notch stays visible in full-screen apps, by default.** *Keep the notch visible in full-screen apps* (Settings → Notch → Stepping aside) is now on out of the box, so the notch stays put when an app goes full screen, including on Macs without a hardware notch like the base M1. Turn it off there if you'd rather it step aside.

#### New in 1.27.0

- **Tidier Settings.** **Permissions** and **Privacy** are now one entry, **Privacy & Permissions**: choose it and pick which one to open (a switch at the top moves between them). **Focus** timer settings moved into **Notch → Focus**, so there is one sidebar row fewer to scroll past. Old links still open the right page.
- **Snake without the lag.** Quick taps are queued in order (two turns per move) instead of dropped, keys are read directly from the system, the game ticks off the main thread, and the board is one fast canvas.
- **Two new games:** **Breakout** (mouse or ← → moves the paddle, click or Space launches, three lives, faster levels) and **Memory** (repeat the pattern of lights, one more each round). Every game keeps its best score, and one **Sound** switch in the Games sidebar covers them all.

#### New in 1.26.1

- **Purge instead of our own cleaner.** The Ultimate *Cache Cleaner* tab from 1.26.0 is now the **Purge** tab: it opens the [Purge](https://github.com/jithin-sabu/purge-app) app (a separate disk cleaner) from the notch, or links you to it if it isn't installed. Notch Apple no longer scans or deletes anything itself.
- **Tab-bar swipe fixed.** A two-finger sideways swipe over the tab bar used to scroll the tabs *and* switch to the next one. It now only scrolls. Prefer the old behaviour? Settings → Notch → *Swipe on the tab bar switches tabs*.

#### New in 1.26.0

- **iPhone Duo animations** (on by default). The open panel springs out of the notch with a soft bounce, the highlight slides between tabs as one shape, and the page you switch to scales and de-blurs into place, like the Dynamic Island. Turn them off in Settings → Notch → *Use iPhone Duo animations*. With Reduce Motion on, everything is a short fade.
- **Cache Cleaner** (Ultimate). A new tab that scans **app caches, Xcode derived data, logs and old temporary files**, shows a storage bar split by category, and clears what you tick in one click, keeping a running total of the **space freed**. It only touches those four places in your own folders, and never Apple's own caches. Switch it on in Settings → Modules or in the welcome tour. Without Ultimate the tab shows what it does and how to unlock it.
- **Keep the notch visible in full-screen apps** (Settings → Notch → Stepping aside). For Macs without a hardware notch, like the base M1, where the notch used to disappear when an app went full screen: it now stays on top of full-screen Spaces.
- **Welcome tour:** the tab picker also offers Translator, Mac Stats and Cache Cleaner, and your choices are the same switches as Settings → Modules.

#### New in 1.25.0

- **Your own hot corners.** Settings → Notch → Hot corners: push the pointer into any corner of the screen to open a **website**, an **app**, a **file or folder**, run a **Shortcut**, open **Mission Control**, or open and close the notch. Choose a different action for each corner, how long the pointer must rest there, and optionally a key to hold (⌥, ⌘, ⌃ or ⇧) so you never trigger one by accident. A corner fires once per visit; move out and back to fire it again. Corners where two displays meet are ignored. They work next to macOS's own hot corners: in System Settings → Desktop & Dock → Hot Corners, set a corner to “–” if you give it to Notch Apple. Free for everyone.

#### New in 1.24.3

- **Anonymous rooms work again.** The free public relays were refusing messages (ntfy.sh's daily quota) or unreachable on many networks. Rooms now go through Notch Apple's own relay (a Cloudflare Worker that forwards encrypted messages live and stores nothing), with the public relays as backups. Everyone in a room should update.

#### New in 1.24.2

- **Messenger rooms fix:** everyone in a room now sees everyone's messages, even when their networks block different relays. Each Mac connects to all relays at once and drops duplicates. Works with people still on older versions too.

#### New in 1.24.1

- **Bug fix:** Messenger and AI chat now open scrolled to the latest message instead of the oldest.

#### Windows 1.26.5 BETA

- **Choose your features on first launch, one at a time.** A welcome flow goes through the tabs one by one: a picture of what it does, what plan it needs, and **Turn on** or **Not now** (with a progress bar and a Back button). Pro and Ultimate tabs are shown too; turning one on tells you it has to be bought, with the price, the flyer and a link to the website (and a box for your key if you already have one). Run it again any time from Settings → Tabs → *Choose with pictures…*.
- **No more jumping at startup.** The notch used to appear at Windows' default spot and move twice before settling. It now stays hidden until its final position is applied.
- **Opening no longer flashes the wrong size.** The notch now waits until the page has actually reached its new size before showing the content, on opening and closing.
- **Updates are more reliable.** The installer now starts a couple of seconds after the app closes, so it can no longer fail with "Failed to kill Notch Apple".
- Glass (see-through notch) stays off by default.

#### Windows 1.26.4 BETA

- Fixes 1.26.3: the pill could turn into a solid black rectangle after the notch closed, and the open notch could look see-through without being blurred. Glass is now an opt-in experiment, and turning it off keeps the window transparent.
- Adds the blur-to-focus transition when opening and switching tabs.

#### Windows 1.26.3 BETA

- **It grows out of the notch.** Opening now morphs the panel out of the pill's own shape (and closing shrinks it back in), instead of the window just jumping to full size. Performance mode *Lite* and Animations *Off* skip the motion.
- **Fades and blur.** Opening fades and scales the notch in (and closing fades it out), and switching tabs fades the old page out as the new one fades in, all in about a quarter of a second. Content also comes into focus out of a soft blur as the notch opens and as you switch tabs, like the Mac, and menus, toasts and dialogs get a real backdrop blur. **Glass** (the desktop showing through behind the open notch, Settings → Appearance → Style) is experimental and off by default: Windows does not let an app blur the desktop behind a custom rounded window the way macOS does.
- **A proper notch.** The closed pill now has squircle bottom corners and concave "ears" that flow into the top edge of the screen, and the time is crisp white, semibold and exactly centred. When something is playing or running, it shows on the left and right as before.
- **Settings stays put.** The Settings gear is pinned at the top right of a fixed header, so it never scrolls away with the tabs. The tab strip scrolls on its own and fades at the edges.
- **Softer, rounder look.** Cards, buttons and menus use larger continuous (squircle) corners, the open notch has a layered material with a top highlight, and a soft diffused shadow separates it from the desktop. Margins are roomier (24 px).
- **Update button, like the Mac.** When a new version is ready, an **Update** button (and **Not now**, which hides it for that version) appears in the open notch, next to the notification and the card in Settings → Updates.
- Windows cannot blur your desktop behind a rounded, shadowed window the way macOS does, so the material is drawn in layers instead of using Mica or Acrylic.

#### Windows 1.26.2 BETA

- **Updates install in one step.** *Install and restart* now runs the installer with just a progress bar and reopens Notch Apple when it finishes, instead of walking you through the installer pages again. The "update ready" notification now points to Settings → Updates.
- **Lighter on small machines.** On a PC with 6 GB of memory or less (including small virtual machines), Notch Apple starts its web engine in a low-memory mode: smaller caches and a cap on the page's JavaScript heap. Site isolation stays on.

#### Windows 1.26.1 BETA

- **Smoother and lighter.** The notch opens and closes without the jump: the window now resizes in one step, and the pill and panel are hidden while it does, so neither is ever drawn at the wrong size. Switching tabs no longer animates layout, and the playing-bars animation no longer re-lays out the page every frame.
- **Performance mode** (Settings → Appearance → Style). *Auto* measures how fast your screen draws right after the first open and, on slow graphics (a virtual machine, an old laptop), turns off the glows and looping animations by itself. Choose *Full* or *Lite* to force it.
- **Frame readout:** press **Ctrl+Shift+F** to show frames per second, the slowest recent frame, long tasks and memory, so slowness can be measured and reported.

#### Windows 1.26.0 BETA

- **Looks like the Mac app:** a new tab bar with one consistent icon set (the open tab shows its name), a Settings sidebar with coloured section tiles, rounder cards, and 20 tabs on by default instead of 9.
- **Updates have their own section** (Settings → Updates): current version, Check now, release notes and **Install and restart**. Beta builds now count as updates, so you'll be offered every new Windows build automatically.
- **Sports:** cricket (India's internationals and the IPL) and badminton (the BWF World Tour calendar). The "Next match" card no longer squashes over the fixture list.
- **Smoother start:** background services now start one at a time instead of all at once. The theme picker no longer jumps back to the top when you pick a colour.
- **Mac only:** iCloud and Apple Reminders sync, trackpad gestures, the screen ruler and the iPhone companion (7 of the 64 Pro and Ultimate features need Apple services).

#### Windows 1.25.0 BETA

The Windows app is **rebuilt from scratch** to match the Mac app. It's a beta: please report anything that doesn't work to notchapples.support@gmail.com.

- **New tabs:** Now Playing (with lyrics), F1, Timer, Games, Markets, Home, Audio (volume per app), Snippets, Voice Notes, Screen Time, Quick Add, Messenger (encrypted rooms that work with the Mac app), Mirror, VPN, Devices, Live, Actions, Plugins, Share and window snapping.
- **Like the Mac:** live activities on the closed pill (timer, music, live scores, meetings, downloads), the Windows Hello lock, the Ctrl+K command palette, 22 themes plus your own, in-app updates, and backup and restore.
- **Fixed:** clipboard history now records in the background (text, images and files); Focus and Timer keep running when the notch is closed; Keep Awake holds; the pill hides over fullscreen videos and games and can sit left, centre or right; clicking elsewhere closes the panel; opening the app twice no longer makes a second pill; AI, weather and sports are no longer blocked; real app icons and Store apps in the Launcher; instant search.
- **Free, Pro and Ultimate match the Mac.** Clipboard, Translator, PC Stats and Shelf are now free on Windows too.
- **Mac only:** iCloud and Apple Reminders sync, trackpad gestures, the screen ruler and the iPhone companion.

#### Windows 1.24.0

- **Free, Pro and Ultimate on Windows too.** The Windows app no longer needs a code to open. Free covers Today, AI, Sports, Browser, Search, To-do, Notes, World Clock and Tools; Pro adds Launcher, Clipboard, Focus, Translator, PC Stats and Shelf.
- **One key for Mac and Windows:** `NTCH-PRO-…` / `NTCH-ULTM-…` keys from the website work in Settings → Access (3 devices per key). Old `NOTCH-XXXX-XXXX` codes still work as Pro.
- **New:** a To-do tab, a unit converter in Tools, and a **Ctrl + K** command palette.

The full list for every release is on the [website](https://adityajaindxb.github.io/NotchApples/#new) and in the [GitHub releases](https://github.com/AdityaJainDXB/NotchApples/releases).

<details>
<summary><b>Earlier releases</b></summary>

#### New in 1.14.6

- **Sports** (Mac and Windows, on for everyone): follow your team and everything it plays. **Everyone tracks Barcelona by default**, with the next match and a countdown, every competition it plays in (La Liga, Champions League, cups), recent results, and the live score beside the closed notch during the match. Pick any other team in **Change**, or tap a team in the fixtures list. Browse the next two weeks of fixtures and scores in La Liga, the Premier League, Serie A, the Bundesliga, Ligue 1, the Champions League, the Europa League, Liga Portugal, the Eredivisie, MLS, the NBA, NFL, MLB and NHL. Free, no account (ESPN's public feed).

#### New in 1.14.5

- **F1** *(add-on)*: Formula 1 in the notch: the live running order during sessions, then the full classification with gaps, tyres, laps and the flag, plus the weekend schedule in your time zone with a countdown, and driver and team standings. Click a driver to follow them, and during a session their position and the lap show beside the closed notch.
- **Updates**: when a new release is out you get a notification, an **Update** button in the notch and a card in Settings → Updates: choose **Update** or **Not now**. Turn automatic checks off there if you prefer.
- Donate in Bitcoin, Ethereum, Solana or Litecoin: see [Donate](README.md#donate-).

#### New in 1.14.3

- Same features as 1.14.2, with the short-lived free trial build replaced. Nothing that was free became paid.

#### New in 1.14.2

- **Nothing that was free became paid.** Now Playing, windows, clipboard, shelf, focus, tools and the rest stay free forever; Pro is the same features as before.
- **Get Pro on the website**: a product key for $1 in crypto (Bitcoin, Ethereum, Solana or Litecoin) (or $2 to cover fees and support the high school developers), or free with a promo code. Keys are made instantly, work once, on one Mac. [Get Pro →](https://adityajaindxb.github.io/NotchApples/pro.html)
- Product keys (NOTCH-XXXX-XXXX-XXXX) are checked online and re-verified against the blockchain; older access codes keep working.

</details>
