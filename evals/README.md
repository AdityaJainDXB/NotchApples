# Evals and test map

This project's checks live next to the code they test. This folder is the index, so an agent (or person) can find every suite and how to run it without searching. Nothing here duplicates a test.

| What it checks | Where | How to run |
|---|---|---|
| Mac app logic (about 90 XCTest files: games, licence, updates, NotchAI, plugins, Friends, companion) | `NotchAppleTests/` | `scripts/run-app-tests.sh` (no Xcode needed); CI runs real XCTest |
| Swift packages `NotchKit` and `FoldCore` | `Packages/*/Tests` | `scripts/run-package-tests.sh Packages/NotchKit` (and `FoldCore`); CI: `.github/workflows/packages-check.yml` |
| Windows app logic and screen smoke test (jsdom) | `NotchWindows/tests/` | `scripts/run-windows-smoke.sh` |
| Licence server (keys, tokens, revocation, promo and redeem flows) | `server/license-worker/test/` | `node server/license-worker/test/test.mjs` |
| Room relay (pass check, scores) | `server/room-relay/test/` | `node server/room-relay/test/pass.test.mjs` and `scores.test.mjs` |
| Windows Rust crates | `NotchWindows/src-tauri` | `cargo test` on a machine with the Rust toolchain; CI: `windows-ci.yml` |
| Website (links, copy, gate) | `web/`, `scripts/check-site.mjs` | `scripts/gate-site.sh`; `npm test` in `web/` runs Playwright |
| Release readiness | `scripts/launch-check.sh` | run before a release |

## Known gaps

- `run-windows-smoke.sh` fails on this Mac for a known reason (12 test files import CommonJS from ESM); the same files fail on a clean `HEAD`. Run it in CI or fix the imports.
- The isolated runtime test of the app (launching a built copy and driving it) has never been done; see `docs/HANDOFF.md`.
- No eval fixtures exist for NotchAI answers yet. If you add some, put them in this folder as plain files (a prompt, the expected behaviour, how to score it) and add a row above.
