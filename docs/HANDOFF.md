# Handoff (updated 27 December 2026)

For the next agent (or person) picking this up. Read `CLAUDE.md` first: its release, README and safety rules apply. Facts below were true when written; check them (`gh release list`, `gh run list`, `gh pr list`) before relying on them. Things that are already pushed and finished are not listed here; they are in the Releases page, `CHANGELOG.md` and git history.

## 1 January 2027: 2.2.98, the New Year update

The owner asked for a New Year pop-up with an animation, better effect shaders, and a 15-second clip. See `docs/NEW_YEAR.md`.

- **The pop-up:** `NotchWindows/src/js/newyear/` (scene.js, play.js, play.html) is shared by both apps. Mac window: `NewYearAnimation.swift`; rules: `NewYearLogic.swift` and `services/newyear.js` (same tests). Once a year, 1 to 7 January, or live at midnight.
- **Shaders:** `LiquidMetalCore.h` (the filled capsule is now lit by a real slope), `VoxelWall.metal` and its WebGL twin `voxelwall-gl.js`. The Windows liquid metal is the bundled metal-fx library and was left alone.
- **Fixed from the 27 December list:** spreadsheet columns in `NotchAIOfficeReader`, Bambu `double()`, `KeychainHelper` saving over an unreadable file, `NotchAITaskStore` and `MCPStore`. The rest of that list is still open, `ConvertData.swift` included.
- **Not tried:** the pop-up inside the installed Mac app or on a real Windows PC. It was run in WebKit (a test window) and in Chrome.

## 27 December 2026 weekly routine (2.2.97)

Audit of the changes since 23 December plus the Mac Core and Modules. Fixed in 2.2.97: chat-room `chunk` count overflow (WebP2PManager), `SIGPIPE` ignored at launch (MCP and Piper helpers), MCP read handler cleared at EOF, companion sessions end when a phone is removed or the companion is switched off, Claude streaming `max_tokens` 8192 and no `temperature`, Windows flight feeds can no longer mix after a key change, `x-apikey` added to the strict redirect list.

- **MEDIUM, not changed:** spreadsheet column/row overflow (`NotchAIOfficeReader.swift:311`, `ConvertData.swift:115-140`); Bambu `double()` accepts NaN/1e300 (`BambuStatusLogic.swift:153`); `KeychainHelper.load()` returns `[:]` on any read error so the next `set` can wipe `secrets.json`; `NotchAITaskStore` and `MCPStore` overwrite an undecodable file; `RemoteView.swift:168-191` can leave an `SCStream` running; `ClosedLidAwake` kills a stale pid as root; `RequiredSetup.swift:74` `waitUntilExit()` on main; synchronous AppleScript on main (Notifications reply, agent browser tools, BrowserMedia); two-viewer limit race; Removing a pinned flight does not unpin it (paid lookups continue); Windows pinned flight can keep showing "Added" until redraw; Mac FlightAware request uses `URLSession.shared` (no redirect guard, possible `Cache.db` copy).
- **Owner to confirm:** `UpdateSigning.requireSignature` is still false; Bambu access codes fall back to UserDefaults if secrets.json cannot be written.
- #177 and #183 stay open until tried with a real FlightAware key and real Netflix. Dependabot: `rustls-webpki` HIGH still comes only via `rumqttc`.
- `scripts/gate-site.sh` was flaky under load this run (consent and image-load tests); passed on a quiet run.

## 2.2.96: smoother notch (25 December 2026)

The owner asked for the notch to run "like butter" on every laptop. `UI/NotchMotion.swift` is set for about 0.6 s on open and 0.4 s on close; `LiquidMetalCapsule` and the AI orb pause while it is set. Hovered metal and the Duo outline have no frame-rate cap now. Not measured with Instruments; ask the owner how it feels.

## 25 December 2026: 2.2.95, flights and Netflix

- **#177:** with the user's own FlightAware AeroAPI key, a tracked flight shows on time or late, gate, terminal and times, on both platforms (`FlightLogic.swift`, `flightlogic.js`, same test cases). Without a key it stays on adsb.lol. On Windows a plane on the ground no longer says "In the air · 0 ft".
  - **Never mix the feeds.** FlightAware's personal licence (July 2026, "Shall Not" 12) forbids using its data with, or as a backfill to, another live flight feed. With a key set, the tracker never asks adsb.lol, not even after an error.
  - **Lookups cost money** ($0.005 each, $5 free a month), so each computer stops at 30 a day. An admin key has no cap.
  - **Owner's decision, 25 December:** ship it as part of Pro. The same licence is for personal use only ("Shall Not" 1); the key is the user's own. FlightAware has not been asked.
- **#183:** in Chrome, Arc, Brave and Edge, skipping on Netflix now presses Netflix's own 10-second button, because its player is out of reach there. Safari still uses the player.
- **Not tried:** a real FlightAware key, and real Netflix. Netflix was tested on a stand-in page under Chrome's script isolation.
- **#141** needs no code: Brevo, Settings, Security, Authorised IPs, "Deactivate for API keys" (owner), then test "Lost my key?".

## 25 December 2026: 2.2.94, the rest of #169

The owner said "solve the issues, if it says remove then remove". On both apps unless noted:

- **#171, #175 removed:** AI personas, the AI tab's microphone and read-aloud, the ruler and screenshot markup. Saved prompts stay, and so do NotchAI's own voice and the Translator's read-aloud. Saved persona data is left in place, unused.
- **#173:** Home takes three kinds of widget and starts with three. On the Mac a profile can bring its own; the automatic switching was already there. A larger layout someone already has stays until they edit it. `Profile` and `HomeWidget` are decoded with `try?`, so a new non-optional field would wipe saved profiles; a test guards it. Windows has no profiles.
- **#173, the Home tab (Mac):** Clipboard, Now Playing and Quick Notes start in Non-Necessities, not on Home, and Home takes three cards. They move for everyone who never placed them; a place someone chose is kept. The date, weather, battery and next-event lines stay.
- **#174:** the owner chose to keep all 22 themes. Closed.
- **#178:** Klick stays, all thirteen sounds are in Pro. Opening the tab fetches the four that download. They stay on the server on purpose (`docs/PROTECTING_PAID_FEATURES.md`); do not commit them here.
- **#179 (Mac):** transcription progress, how sure the recogniser was, and saving a note as Markdown.
- **#182:** a one-screen editor with buttons for the fields, and `{cursor}` on Windows.
- **#183:** Browser, Launcher and browser video are already three separate modules, and the shelf already reorders by dragging. Nothing more to change there.
- **Launch crash (Mac), found on the way:** `ClosedLidAwake` waited for `pmset` with `waitUntilExit()`, which runs the main run loop while SwiftUI is drawing. It aborted one of seven launches of a test copy. 2.2.93 has it too.
- **Not tried:** a real recording (needs the Speech permission), `{cursor}` on a real Windows PC and Mac app, the four sounds with a real key, Netflix skipping.
- **Still open:** #141 (the Brevo setting, owner), #177 (built since, see the top; needs a try with a real key), #169 (parent). #183 (Netflix skipping built since; needs a try on real Netflix in Chrome). Close the others once a release has them.
- **Licence worker deployed on 25 December, at the owner's request:** `49bce47d` (was `7f0bba35`; `wrangler rollback` returns to it). Settings and secrets unchanged.

## 24 December 2026: 2.2.93, and where #169 stands

PRs #170, #191, #192 and #193 and the private repository's PR #3 are merged. 2.2.93 takes them in, plus one more round on the #169 issues.

- **Correction:** Markets, Voice Notes, Screen Time, Klick and flight status are in this repository (`Modules/Markets`, `Modules/Pro`, `Modules/Klick`, `Modules/Live`). The issues that call them private are wrong.
- **Done in this round:** #171 citations, #172 allowance (the worker already sent `x-ai-remaining`; no server change), #174 six themes first (`ThemeID.featured`; none removed), #176, #177 states, #179, #180, #183 finding the video, #184 skipped sessions, #185 save status, #186 Pro page list.
- **No gate or delay for flights:** the free adsb.lol feed only has position, height and speed. Gates and delays now come from the user's own FlightAware key (see the top).
- **Left then (see 25 December above):** #173 dashboard and profiles, #175 ruler and markup, #178 whether the four downloaded Klick sounds should be bundled, #181 a rule for what counts as ambiguous, #182 the editor redesign and {cursor} on Windows, #171 personas and voice. #141 still waits on the Brevo setting.
- **Dependabot:** #187 passes its own tests but does not update `src-tauri/Cargo.lock`, so a `--locked` build of the app fails; update that file with it. #189 needs a Windows build, and the `release` environment only allows `main` and release tags, so a build started on a Dependabot branch is refused. #190 changes the release workflows; merge it between releases.
- **Windows parser:** Quick Add's parsing moved to `services/quickaddlogic.js` so Node can test it. Before, "tomorrow", "today" and weekdays threw an error in Quick Add and To-do.
- **Not tried:** snippet paste and {cursor}, Netflix skipping (it needs page scripts; Chrome is thought to run AppleScript JavaScript apart from the page, where the Netflix player is not visible, so there it says to skip in the Netflix window), and a microphone recording.

## 23 December 2026 weekly routine (2.2.92)

2.2.92 is released on Mac and Windows (win-v2.2.92, pre-release); not installed on the owner's Mac. Old releases pruned (v2.2.73, win-v2.2.80; far more than four of each remain). It is a small release: two memory leaks (Flight Simulator window listeners; a blank Browser web view made while closed).

- **Waiting on the owner:** PR #170 (Quick Add and snippets) and Dependabot #187 to #190 are open; #141 is unchanged; the 16 ideas from #169 are issues #171 to #186 (all but #181 labelled `needs-design`).
- **Not fixable yet:** the HIGH `rustls-webpki` alert. The old copy comes only from `rumqttc` 0.25.1, the newest release.
- **MEDIUM (audit), not changed:** `.github/workflows/claude.yml` has no author check of its own (it relies on the action's write-access check); both Claude workflows use tags, not commit SHAs; in the worker, a KV failure after the key is stored releases the promo claim, so the code could be used twice.
- **MEDIUM (audit), not changed:** with the 128x128 screen signature a blinking text cursor can read as a "slight" change, and `isProgress` counts that for a plain click or key press, so Do It's stall detection may not fire in a text field. Needs a try with a live model (both platforms).
- **Audit false alarm, do not chase:** `closesOrQuits`, `screenChange`, `outcomeNote` and `ClaudeTranscript` look unused in this repository but are called by the private Mac and Windows modules.
- **Weekly triage:** `scripts/triage-issues.mjs` has no rule for labels, so #169 and #171 to #186 come back as `attempt`; treat `needs-design` ones as waiting.
- **LOW, not changed:** the Flight Simulator does not call `loseContext()` on close; `web/pro.html` puts the server's order URI in a link unchecked; `closesOrQuits` does not split keys written with `-` or spaces; `Monitor::new` on Windows can panic only if sysinfo starts returning errors there.
- **Tests:** `node --test` run inside this checkout fails 12 files because of `~/package.json` on the owner's Mac; run it from a copy elsewhere.
- **Local copies of the private modules** in this checkout can be older than the private repository; releases fetch the current ones (`scripts/fetch-premium.sh`).

## 22 December 2026: issues #141 and #169 (released in 2.2.93)

- **#141 (code side only):** "Lost my key?" and the Mac and Windows email-code screens now say where to write when nothing arrives. The worker's answer is still the same for buyers and non-buyers. Mail itself is still blocked by the Brevo setting (backlog below), and the new worker wording needs a deploy from a copy with `private/`. Keep #141 open.
- **#169 item 12 (Quick Add):** repeats ("every Monday", "every mon and wed", "every 2nd Tuesday" = second Tuesday of the month, "every other week", "every 3 days", "every weekday"), "Dinner in 3 days" keeps its title, and on the Mac a repeat in a named zone ("3pm EST") keeps that zone's days. On Windows a repeating entry goes to the calendar in Auto mode, because to-dos don't repeat there, and time zones are still not read. "next friday" on Windows now means the same day as on the Mac (next week's), in the To-do tab too; the Mac rule was probed from a Tuesday only.
- **#169 item 13 (Snippets):** fuzzy search by name on both; Mac warns about abbreviations that clash, and the longest match now wins. Added 23 December: folders, `{cursor}` and a password/key/card warning (Mac; Windows has the warning and strips `{cursor}`). Not done: folders on Windows, a redesigned editor; not tried in the running app.
- **#169 items 5 and 15, already partly there:** the command palette has one fuzzy-ranked search field, and Focus has 25/5 defaults with a long break every fourth round. Nothing changed; speed and polish were not judged.
- **#169, the other items:** not started. Those that remove features or change what people pay for (themes 22 to 6, ruler/markup, personas/voice, Klick and its sounds, the Pro page) need the owner's decision. The owner commented "@claude Do it all" on the issue; the Claude action stopped without changes. Keep #169 open.
- **Checked:** 976 Mac tests, 83 worker tests, all 78 Windows test files (from a full copy of the repository), and a Debug build of the Mac app (scratch copy with the private modules and an empty GoogleService plist). Not seen in the running app, not run on Windows.
- **Before release:** release notes, What's New, CHANGELOG and README.
- `xcodegen generate` in a worktree without the private modules drops their entries from the project file; add new files to `project.pbxproj` without regenerating, or regenerate where they are present.

## 17 December 2026: 2.2.91 (Mac and Windows)

2.2.91 is released on both platforms (PR #164, plus the private repository's PR #2). It closes #153, #154 and #155, and takes in Dependabot #158 to #161 and the Claude Code workflows (#163). Sections below about open PRs and missing releases are history.

- **#154:** Claude transcripts are read incrementally (`ClaudeTranscript` in `ClaudeUsageLogic.swift`, used by the private `ClaudeUsageView.swift`). First scan of 1.9 GB: peak memory 514 MB to 35 MB.
- **#146, #135, #142:** closed at the owner's request with a note to reopen. Their fixes are in #164, #137 (2.2.82) and 2.2.86; no reporter has confirmed them, and #135 was never reproduced.
- **Also merged:** Dependabot #165 (cookie) and #166 (rustls), lock file only, after the release.
- **#141:** in Brevo (Settings, Security, Authorised IPs) blocking is on for API keys with no address approved, and no mail was logged from 10 to 17 December. Cloudflare Workers have no fixed address to approve, so blocking for API keys has to be switched off; that is the owner's call.
  - **Backlog (owner, 17 December):** wait until the owner is back in Dubai, because the confirmation code does not reach them in India. Then: Brevo, Settings, Security, Authorised IPs, "Deactivate for API keys", enter the code, and test with "Lost my key?" on the pricing page.
- **Not tried on real hardware or live services:** Do It with an AI model; the memory saved by releasing a closed browser page; media controls, Bambu printer and UI Automation after the Windows library updates.
- **Actions updates (#160)** were merged after the release, so the next release is their first run.
- **Dependabot alerts (4, on `rustls-webpki` 0.102.8):** pinned by `rumqttc` 0.25.1, the newest there is. It uses that copy only for an error type (`tls.rs`); TLS checking goes through 0.103.15. Nothing to update until `rumqttc` moves; dismissing the alerts is the owner's call.
- **Dependabot #167** (which replaced #160) is merged; no PRs were open on 17 December.
- **Deployed on 17 December, with the owner's approval:** license worker `7f0bba35` (was `1aeb57c9`) and room relay `2620b94a` (was `4108794c`); `wrangler rollback` returns to the old ones. Deploy the worker only from a copy that has `private/` (the game), which a fresh worktree does not.
- **2.2.91 is installed** on the owner's Mac (ad-hoc signed, so Accessibility and Screen Recording must be granted again). 2.2.90 is in the Trash.
- `teleprompter-2` has nothing that is not on main, and `teleprompter`'s files match main. Both branches are still there.

## 16 December 2026: ECC harness audit fixes

Ran the ECC harness audit (`ecc@ecc` 2.2.3, `harness-audit.js repo`): 25/39 before. Added, uncommitted: `SECURITY.md`, `.github/PULL_REQUEST_TEMPLATE.md`, `.github/dependabot.yml` (version updates for Actions, npm, Cargo and Swift packages), `.claude/settings.json` (registers the existing `guard-bash.sh` hook for everyone), `.claude/memory.md`, `evals/README.md` (an index of the existing test suites, not new tests) and secret patterns in `.gitignore`. Open for the owner: Dependabot security alerts are still disabled in the repository settings (`dependabot.yml` does not turn them on); `SECURITY.md` tells people to email the support address, so check GitHub's private vulnerability reporting if you want that route too; there are still no NotchAI eval fixtures.

## 16 December 2026: link to EdgeSlide

The README now links to the owner's other app, EdgeSlide (https://adityajaindxb.github.io/EdgeSlide/), in the nav row and in a short "Get another software" section. EdgeSlide is a separate product with its own Whop business, licence worker and signing key; nothing is shared with Notch Apple. Open: the link is README-only; adding it to `web/` needs a deploy and the site gate, so it was left for the owner to decide.

## 13 December 2026 weekly routine (2.2.90)

2.2.88 and 2.2.89 ARE released (Mac and Windows); older text below that calls 2.2.88 "not released" is out of date. 2.2.90 is released, Mac only (Windows stays 2.2.89): two plugin fixes. It is not installed on the owner's Mac. Open:

- **Owner:** run `cd server/license-worker && npx wrangler deploy` (and deploy `server/room-relay`) for the changes made since 2.2.87; the routine never deploys.
- **#141 (key emails):** still the mail provider setup; nothing in the app can fix it.
- **#146 (Do It closes the browser):** likely, not proven: Do It's `pressKey` (private repo, `DoItAgent.swift`) sends any shortcut, including cmd+q and cmd+w, with no confirmation unless "confirm every step" is on. Blocking them edits a protected module, so it needs the owner's approval. Also see #153.
- **MEDIUM, not fixed:** the worker's free promo claim stays "used" if key issue then fails (`worker.js` near line 967); `.github/workflows/license-guard.yml` "Tell the owner" never runs (`hashFiles` cannot read /tmp), and a new-branch push would fail its diff; the Windows updater reads a chunked download whole before its 400 MB check (`net.rs`).
- **LOW:** admin promo list shows a `claiming:` value as a key id; mapped IPv4 addresses are grouped whole; `issue-key-email.sh` sends the admin token to whatever https address `web/api.json` names and shows it in `ps`; Recent screenshots is stopped for all views when one closes.
- Dependabot alerts are disabled on the repository. PR #139 (old docs) is still open. The win-v2.2.89 release has no notes text.

## 2.2.89: follow-up fixes (11 December 2026, Mac and Windows)

- A second audit of 2.2.88 found a bug in my own fix: the revoked-list replay check used the Mac's clock, so a Mac more than two days off would lose its key after 72 hours. Fixed, with the plugin output drain, the update notification, the worker fixes (IPv6 /64, Lost my key skips suspended keys, /promo claim read-back, game devices in their own record), grab and markup link confirms and a companion connection cap.
- **Still open:** two discounted Ultimate keys from one Pro key if two upgrade orders are opened before either is paid (needs a refund decision); support form and admin routes can mail any address; Windows private-game window may reach app commands (R2-08, suspected, W-06 lockdown plan in audit notes); W-03, W-13, W-14; M-01/M-04 signature enforcement; plugin enable step; the Phase 5 runtime testing of the isolated build was never done.

## 2.2.88: audit fixes (11 December 2026, Mac and Windows; PREPARED, NOT RELEASED)

- Branch `audit/2026-12-10`, PR 150. Version, notes, WhatsNew, CHANGELOG and README say 2.2.88. Nothing is merged, tagged, published or deployed.
- **Owner to do before release:** `wrangler deploy` for `server/license-worker` and `server/room-relay` (many worker fixes), merge PR 150, release the Mac build from the signing Mac (`scripts/release.sh` now signs the DMG with the update key), tag `win-v2.2.88`, run `scripts/prune-releases.sh`.
- **Owner decisions open:** Humanizer word allowance metering on the worker (L-04), revoking the old Pro key after an upgrade (L-10), Pro and Ultimate AI daily caps (L-11), a plugin enable step (M-07), turning `requireSignature` on after a signed release is confirmed (M-01/M-04), hand-issuing signed keys to holders of old access codes (L-01), Whop site copy.
- **Still open from the audit:** Windows command lockdown (W-06), Windows updater Authenticode and hash source (W-07), Windows revocation check (L-03), W-08 LibreOffice profile, Mark-of-the-Web (W-14), relay W-13 (hello frame) and W-14 (Durable Object allowance), C-09/C-10 leftovers, M-05, remaining M-13 items, docs and site wording about access codes.
- **Not tested:** the isolated audit build was never launched (Phase 5 runtime testing not done); Windows-only Rust is not compiled on this Mac; the site gate was not rerun.
- Issues #146, #142, #141, #135 are still open; keep #25 open. Nothing was commented on or closed.

## 2.2.87: Friends key and Windows output fixes (6 December 2026, Mac and Windows; weekly routine)

- Fixed from the weekly audit: `FriendIdentity` damaged-seed fallback now derives one stable key from the damaged bytes (was a new random key on every read; tested). Windows `run_with_timeout` now drains stdout and stderr on helper threads (large output no longer stalls until the timeout; Rust test added; not run on a real Windows PC).
- **Open, MEDIUM (not fixed):** (1) Windows command lockdown still open (`run_command`, `convert_write`, `convert_read`, `launch_app`, `open_path` reachable from any local window; needs a `build.rs` AppManifest and per-window permissions, a design decision). (2) Updater: hash and size come from the page, `update_run_installer` runs the temp file unchecked, the download is held in memory with no size cap. (3) `convert.rs` PowerPoint conversion calls `Quit()` on an already open PowerPoint; shared LibreOffice temp folder. (4) `%` in paths is expanded by `cmd /C start` (apps.rs) and the update script. (5) A `notchapple://snippet` link, after its confirm prompt, pastes while Notch Apple is frontmost, so the paste may miss the previous app (note the front app and re-activate it before sending Cmd-V). (6) Worker `humanizerRedeem` claim-then-read does not stop a true concurrent double redeem on KV (needs a Durable Object). (7) `actions.js` and `stats.js` build `cmd` strings from a target or process name without escaping `"`.
- **Open, LOW:** `levels.rs` mutex `unwrap()`; file dialogs `rx.recv()` without timeout.
- Node here fails 12 Windows test files (ESM import of CommonJS modules; same on clean HEAD), so `run-windows-smoke.sh` fails locally; Mac tests 700/0, worker 78 pass, cargo 55 pass, site gate passes.
- #142 has a fix comment waiting for the reporter; #135 and #141 still wait for answers. The weekly GitHub workflow still fails (see the 2.2.86 note).

## 2.2.86: AI freeze fix (29 November 2026, Mac and Windows; weekly routine)

- #135: the 2.2.82 redraw limit only covered the NotchAI tab; the **AI tab** (`ClaudeChatView`) still redrew on every token. Now throttled too (`StreamingReply`, tested). Likely fix, not profiled; keep #135 open until the reporter confirms.
- `notchapple://ask` and unmuting through `notchapple://mic` ask first. Windows: "Lost my key?" link; `levels.rs` releases the capture on errors.
- **Open, MEDIUM, from this audit (not fixed):** (1) Windows commands `run_command`, `convert_write`, `convert_run`, `read_file_base64`, `open_path`, `launch_app` and `http` accept any command, path or host from the webview; no script-injection path was found, but any future one would become full code execution. Lock them down (needs design: plugins and custom Actions use them). (2) Windows updater: hash optional, `update_run_installer` runs a fixed temp file unchecked. (3) `plugins.rs run_with_timeout` loses output over about 4 KB (pipe read only after exit). (4) `FriendsLogic` damaged-seed fallback makes a new key on every access, so Friends fails silently; regenerate once in `FriendsStore.identity()`. (5) Worker redeem: if the `used` write fails the code is blocked for an hour; a top-up payload without a quantity field is credited as 1 (check Whop's field name). (6) Other `notchapple://` actions (note, todo, theme, profile, activity) still run without a prompt.
- **Open, LOW:** `levels.rs` reads 24-bit mixes as 16-bit and `LEVELS.lock().unwrap()`; Desert Heat leaves window listeners on stop (own window, destroyed on close) and builds HTML unescaped from its own constants; Music Wall `stop` does not free WebGL (never called today).
- **Owner:** the "Weekly site update and audit" GitHub workflow has failed every week since 19 Oct: the `audit` job cannot get an OIDC token. Likely fix: pass `github_token: ${{ github.token }}` to both `claude-code-action` steps (keeps that job read-only; adding `id-token: write` would hand it the Claude app's write token). Not changed, because it switches on an unattended job that comments on issues and opens pull requests.
- Worker changes from 2.2.84/2.2.85 still need `cd server/license-worker && npx wrangler deploy` unless already done.

## 2.2.85: audit fixes (28 November 2026, Mac; server needs a deploy)

Fixed from the 2.2.84 audit list: duplicate `case "focus"` in FeatureHub (Shortcuts Focus now works), `record`/`screenshot`/`snippet` links ask first, `try!` on Friends seeds, worker top-up quantity no longer falls back to the payment total, worker word-code redeem claims before writing (narrows the KV race; a Durable Object would close it), adding a second passkey needs an approved verify ticket (`proof`). The suspended-key game download was already blocked in `gameUltimate` (it checks `rec.revoked` and the revoked list), so no change. **Still open for the owner:** (1) `wrangler deploy` from `server/license-worker` for the three worker fixes; the old app still works with the new server except adding a second passkey, which needs 2.2.85. (2) `UpdateSigning.requireSignature` stays false: flip it only once the CI "Sign the DMG" step is confirmed to have `UPDATE_SIGNING_KEY`, or older installs stop updating. (3) Humanizer allowance in UserDefaults and unsigned legacy activation need worker-side metering/signing (design decision). Not built or run here: no Xcode on this Mac (logic tests 698/0 and worker tests 78 pass; app sources type-check except the NotchKit package import).

## 2.2.84: weekly audit fixes (22 November 2026, Mac only)

Fixed from the weekly audit: calculator Int overflow crash, settings-backup import now skips machine-specific keys, admin Humanizer total overflow, stopped AI answers show their full text. **Audit findings left for the owner to decide** (not changed on purpose): (1) Mac Humanizer allowance and credits live in UserDefaults, so they can be edited; the worker would have to meter words. (2) Legacy activation (`license.activated` + `license.codeHash` in secrets.json) is unsigned. (3) `UpdateSigning.requireSignature` is false, so an unsigned DMG is accepted. (4) `notchapple://record`, `screenshot` and `snippet` URLs run with no prompt. (5) `FeatureHub` has `case "focus"` twice, so the Shortcuts Focus branch never runs. (6) Worker (needs `wrangler deploy` for any fix): top-up quantity falls back to the payment total (cap 100 units), KV has no compare-and-swap so a code can be redeemed twice in a race, a suspended (refunded) key can still download the Flight Economy game, the passkey add/remove step does not require an existing passkey. (7) `try!` on Friends key seeds in `FriendsLogic.swift:114`. Issue #135 stays open until the reporter confirms.

## 2.2.83: Desert Heat on the Mac (20 November 2026)

Mac v2.2.82 was published by a CI "Mac build" run from main before PR #134 merged, so it has only the #135 fix. Windows win-v2.2.82 (pre-release) has Desert Heat. 2.2.83 brings Desert Heat to the Mac via the CI "Mac build" workflow (ad-hoc signed, like 2.2.81 and 2.2.82); Windows 2.2.83 has no code changes. The section below is the game's history; where it says 2.2.82 for the Mac, read 2.2.83.

## 2.2.82: Desert Heat (20 November 2026)

The owner asked for a GTA-style open world in Dubai and Abu Dhabi, built from `docs/game/DESERT_HEAT_PROMPT.md`, all stages, then Windows and notch bug fixes and an update. All 11 sections are built (`NotchWindows/src/js/games/desertheat/`, shared by both apps; progress, screenshots and every gap in `docs/game/PROGRESS.md`). 779 Windows-side tests pass, the Mac logic tests pass (693), the whole Mac app type-checks, and every story mission was played start to end by a browser script. **Nothing is merged or released yet:** PR #134 holds everything; after it is merged, tag `win-v2.2.82` on main for Windows (CI builds it; mark it a pre-release, then run `scripts/prune-releases.sh`). **Mac 2.2.82 is NOT released:** run `scripts/release.sh` on the owner's signing Mac (this session's Mac has no signing certificate), then prune and install. **Not checked:** the game inside the installed Mac app (WKWebView) or by hand on a Windows PC; the Windows CI self-test only opens the app. Online multiplayer code is in the game but switched off (`multiplayer.js`, `ENABLED = false`, a test fails if it is turned on); it needs a relay server first. The map region past Jebel Ali (E11, desert, Abu Dhabi) is generated by rules because the map download was blocked in that session.

## Issue #135: AI freezes the notch (20 November 2026, PR #137 merged, ships in 2.2.82 with Desert Heat)

Free-plan user on 2.2.81 says AI freezes or crashes the notch. Not reproduced. Evidence: the chat pushed the whole reply to SwiftUI on every streamed token, and `RichTextView` re-parses all the Markdown each time, on the main thread. Fix: `StreamPublishGate` (in `NotchAIConversationLogic.swift`) limits redraws to about 8 a second; the final text is always pushed. Open: not profiled with `sample` or Instruments; the reporter has not said which provider or whether it is fixed; hosted/Ollama server-side hangs were not ruled out. Do not close #135 until the reporter confirms.

## 2.2.81 is RELEASED on Mac and Windows (19 November 2026)

- **What it is:** only the hello-animation fix (issue #131: the lettering was re-worked out every frame; it is now parsed once and drawn as one GPU layer). Windows has no code change; it moves to 2.2.81 to stay in step.
- **Mac `v2.2.81`:** built by the "Mac build" workflow (run 44462118591, started by hand from `main` after PR #132), published with `NotchApple-2.2.81.dmg` and its `.sig`; the cask commit is `75f8e6f6`.
- **Windows `win-v2.2.81`:** tag on that cask commit, built by the "Windows build" run 44463952770, marked a pre-release; the rolling `windows-latest` assets were refreshed by CI at the same time.
- **Pruned:** `scripts/prune-releases.sh` deleted v2.2.63 and win-v2.2.67 (the tags stay). The newest Mac and Windows releases and `windows-latest` are all still there.
- **Hello animation timed (19 Nov, Debug build, one run each, Instruments "Animation Hitches", test copy with its own bundle id):** 2.2.80 code: 260 frames in the 5.75 s hello (about 45 fps), 28 gaps over 20 ms, a stall of about 0.8 s. 2.2.81 code: 333 frames (about 58 fps), 10 gaps over 20 ms, worst one 158 ms (the first frame, when the window opens), nothing else over 50 ms. The Settings button "Play it now" could not be clicked in the test copy, so the launch-time hello (same `HelloView`) was timed instead. The owner then watched the hello on their Mac (20 November 2026) and said it is not glitchy any more (they did not say which build they ran).
- **Issue #131 is CLOSED and stays closed.** It closed itself 3 seconds after PR #132 merged ("Fixes #131"), before the owner had confirmed; the owner confirmed the fix on 20 November 2026 and chose to leave it closed.
- **Open: Mac 2.2.81 is NOT installed on the owner's Mac (still 2.2.80).** The CI build is ad-hoc signed, but the installed app is signed "Notch Apple Self-Signed", so installing the CI DMG over it would reset the Accessibility and Screen Recording permissions (see "Not done / needs a human", item 2). This Mac has no Self-Signed identity either. Either the owner re-grants after installing, or the next release is built on the signing Mac with `scripts/release.sh`.
- **Open: the website still showed 2.2.80 for both platforms** right after the release (the "Deploy website" run was still going). Check `https://adityajaindxb.github.io/NotchApples/latest.json` says 2.2.81, and redo the Whop site copy (the owner's standing rule: the Whop site must match).

## Waiting on the license server deploy (checked 19 November 2026)

The live worker answers `POST /humanizer/redeem` (400 on a malformed code), so the Humanizer top-up code from 2.2.77 looks deployed. Not confirmed: that the Pro AI limit change (below) is live, and that the Whop webhook sends `payment.succeeded` and `refund.created` for the top-up product (`prod_z1MUAuGyOxU5H`, plan `plan_SUevPE2JR5KDc`). No top-up has been bought yet, so delivery of a WORD- code has never run for real.

**Owner reported (19 Nov): "I'm not receiving a code for my keys."** Not solved yet. Whop's recent payments (checked 19 Nov) show no top-up purchase; the newest paid order is a Notch Apple Pro (UAE) on 14 Nov. Find out which purchase, then check that its plan is in the worker's plan map and that the key email was sent.

## Added on 17 November: Notch Apple AI has no daily limit on Pro (server change, NOT deployed until someone runs `wrangler deploy`)

The owner asked to remove the daily message limit for the lowest paid tier. In `server/license-worker/src/worker.js` (`aiLimit`), Pro now has **no limit** (it only gets one if `AI_LIMIT_PRO` is a number above 0; `wrangler.toml` now says `AI_LIMIT_PRO = "0"`). **Ultimate still has 200 a day**, so Ultimate currently has a lower cap than Pro: ask the owner whether to remove it too (set `AI_LIMIT_ULTIMATE = "0"` there and make the same change for it). `/ai/status` reports `null` for "no limit". 77 server tests pass (one new). The website text (README, `docs/FEATURES.md`, `web/assets/faq.json`, `web/pro.html`, the Ask helper's `knowledge.js`) now says "no daily limit". **To do:** (1) deploy the worker from `server/license-worker` (`npx wrangler deploy`): until then the old 60 a day still applies, because the limit is enforced only on the server; (2) redo the Whop site copy (the `web/` pages changed); (3) the hosted AI uses the project's own provider key, so watch its cost now that Pro is unlimited (`docs/PROTECTING_PAID_FEATURES.md`).

## Racing: the F1 simulation (2.2.71, 14 November 2026)

All four phases of `PLAN.md` are built (`NotchWindows/src/js/games/f1/*.js`, glued into `racing.js`, opt-in via Menu → F1 Weekend, F1 car only). 660 node tests pass (`node --test NotchWindows/tests/*.test.mjs`); headless Chromium runs of a race, the Safety Car / Medical Car / VSC scenarios and the weekend hub were clean. **Not done:** real-device play on a Mac or Windows PC, a full 60-minute practice or 18-minute qualifying played through by hand (tested only up to starting the sessions), pit-lane starters after parc fermé breaks, and driving the Safety Car / Medical Car by hand in a browser (logic is unit-tested). Keys: U telemetry, I MFD, C race control messages, J (old) steering panel.

**F1 game sweep (15 Nov 2026):** the BATT gauge overlap and the "NaN kW" telemetry are fixed (PR #94, merged).

## Still open from 2.2.72 to 2.2.77 (everything else in those releases shipped)

- **ZeroGPT** in the AI Detector needs the owner's API key and docs; it must be opt-in (text leaves the device). The detector is local only.
- **Not seen on real hardware:** liquid metal and widgets on a Windows desktop; Music Wall moving with real sound on Windows (the CI machine has no sound device).
- **Humanizer words are per install:** a redeemed code does not follow a key to another computer.
- **Test copies:** never run a Debug copy with the real bundle id (`com.notchapple.app`) next to the installed app; it can overwrite secrets.json and the Friends vault.

## 2.2.78 and the Teleprompter (18 November 2026)

- **Mac 2.2.78 is released** (update-reminder fix, Voxel Wall renamed Music Wall). **Windows 2.2.78 was never published:** its build failed on a flaky worker test (fixed in `4f004ff8`) and the tag was not moved. The next release (2.2.79) carries the Windows side, so Windows goes 2.2.77 to 2.2.79.
- **Teleprompter (Tools, Mac and Windows) is built as a basic version:** type or paste a script, Start or Pause, speed 1 to 10 (60 to 240 words a minute), text size, mirror. Rules in `TeleprompterLogic.swift` and `teleprompterlogic.js`.
- **Later ideas for the Teleprompter (not built):** follow your voice so it scrolls as you speak; control it from the iPhone companion; a countdown before it starts; a pop-out window that stays on top of other apps; import a script from a file; keep several saved scripts; a speed ramp; keyboard keys for faster, slower, pause.
- **F1 game HUD redesign (released 18 Nov 2026 as Mac 2.2.80 and Windows 2.2.80):** the Racing HUD now has a broadcast-style tower (lap line, flag block, purple fastest-lap row), lap panel, top-centre banners, radio subtitles, sector-coloured minimap, finish card and a white-bar MFD selector, for every track and car. Study of the reference video, what was built and what was left out: `docs/F1_HUD_REDESIGN.md`. Logic in `NotchWindows/src/js/games/f1/hud.js`. Open: play it in the installed Mac app and on a real Windows PC (it was checked only in headless Chromium), and decide whether the tower should default to the gap to the leader.

## Not done / needs a human

1. **The Whop site (`notchapples.whop.site`) must be kept an exact copy of the GitHub site (owner's standing rule: "always update the WHOP site").** Done on 13 Nov 2026 (build `apbu_Nz4KDH0AUMBgE`, in production): it matches `web/` at 2.2.70. Redo it after every site change. The Whop MCP connector cannot publish it; the **`whop` CLI** can (it is installed and signed in; use the `whop` skill). The site is app `app_OiQobGSrhkPBge`, a TanStack Start project serving the pages as raw HTML. Recipe: `whop apps pull --app app_OiQobGSrhkPBge` into an empty folder that is not inside a git repo; copy `web/{index,pro,support,community}.html` into `src/pages/` and `web/{index,terms,thanks,cookie-policy,legacy,admin,passkey}.html`, `robots.txt`, `sitemap.xml`, `llms.txt`, `api.json`, `feedback-summary.json` and the live `latest.json` into `public/`; copy `web/assets/` to `public/notch-assets/`. Every page gets two rewrites: `https://adityajaindxb.github.io/NotchApples/` becomes `https://notchapples.whop.site/`, and relative `assets/` becomes `/notch-assets/` (checked: this reproduces the existing support and community pages byte for byte). Leave out `web/new/` (the liquid-metal page) and the tests. Then `npm install`, and because `whop apps deploy` calls `bun` (not installed) put a one-line `bun` shim that runs `npm "$@"` on PATH, run `whop apps deploy --preview`, then `whop apps builds promote <build id>`. To roll back, promote the previous build (`apbu_hS9lIUzHkG8uL` is the one before this). A preview has no URL, so check the live site after promoting.
2. **Accessibility:** the owner must remove and re-add Notch Apple in System Settings → Privacy & Security → Accessibility once (security setting; an agent must not change it). After that it should survive updates because the app is signed with a fixed certificate (`scripts/setup-signing.sh`).
3. **Screen Recording** must also be allowed for NotchAI Screen awareness, then Notch Apple restarted. The 2.2.69 Screen-button change has **not** been run on a real screen.
4. **Memory/CPU report:** the owner said the app overloaded memory and they quit it. At idle it measured about 0.1% CPU and 80–120 MB; the cause was not reproduced. Ask which tab was open, then profile that (`sample`, `vmmap -summary`).
5. **Issue #65** (revoked Ultimate key): the owner said they will handle it.
6. **Refund wording:** done on 11 Dec 2026 at the owner's choice: terms, pro page and README now say all sales are final (no refunds, except where the law requires one). The Whop site copy is not updated.
7. NotchAI: real-device verification (microphone, speaker, screen, sign-in, a Windows PC) and the Do It test (private branch `notchai-doit-bridge` is not merged) are still open; see `docs/NOTCHAI_ROADMAP.md`.

## Rules to keep

- Never delete the newest Mac (`v*`) or newest Windows (`win-v*`) release; use `scripts/prune-releases.sh`, never `gh release delete`. Mac and Windows share one version number (`docs/VERSIONING.md`).
- Every release: `release-notes/X.md` and `release-notes/win-X.md`, `NotchApple/Core/WhatsNew.swift`, top of `CHANGELOG.md`, README "What's new" (latest three only), then `scripts/release.sh`, tag `win-vX` on the cask commit, mark the Windows release a pre-release, run the prune script, install the Mac build on the owner's Mac.
- NotchAI stays local-first and fails closed; do not touch licensing, Do It, Convert, Smart Home, Claude Usage or Purge without the owner's say-so; no helper app, localhost server or bridge.
- The auto-mode classifier may block merging PRs and posting comments; ask the owner to run `gh pr merge` rather than working around it.
- The Mac Release build needs the private `NotchApples-Premium` modules (`scripts/fetch-premium.sh`); do it in `~/Documents/Software Projects/NotchApples-release`, not in a plain worktree.
