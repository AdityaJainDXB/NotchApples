# Project memory

Durable notes for any agent in this repo. `CLAUDE.md` holds the standing rules (handoffs, releases, README, safety) and `docs/HANDOFF.md` holds what is open right now; read both first. This file only records things that are easy to get wrong and are not obvious from the code. The test map is in `evals/README.md`.

## Things that bite

- **Two repositories.** The Ultimate modules live in the private repo `AdityaJainDXB/NotchApples-Premium`. `scripts/fetch-premium.sh` copies them in for official builds, and their folders are in `.gitignore`. Never commit them; a missing module in a fresh checkout is expected.
- **Firebase config is not in git.** `NotchApple/Resources/GoogleService-Info.plist` is restored by `scripts/ensure_firebase_config.sh`. Do not add it to a commit.
- **Xcode 27.1, cargo and node are installed on this Mac (17 December 2026).** `scripts/typecheck-mac.sh` type-checks the app and `scripts/run-app-tests.sh` runs the logic tests; `mac-build.yml` runs those logic tests before it publishes, and `packages-check.yml` builds the app with xcodebuild. The Windows-only Rust (`media.rs`, `doit_win.rs`) is not compiled here: dispatch `windows-ci.yml` on your branch.
- **Windows code is not compiled on the Mac.** `NotchWindows/src-tauri` Rust is only checked in CI or on a Windows PC.
- **Node here fails 12 Windows test files** (ESM import of CommonJS), on a clean `HEAD` too, so `scripts/run-windows-smoke.sh` fails locally for a known reason.
- **Several sessions work in parallel** (see `.claude/worktrees/`). `git fetch` before starting and expect `main` to move.
- **Deploys are the owner's.** Agents never run `wrangler deploy`, publish releases, change signing or update keys, or turn on `UpdateSigning.requireSignature`.

## Where decisions live

- Release process and version numbering: `CLAUDE.md`, `docs/VERSIONING.md`.
- What paid features are protected and how: `docs/PROTECTING_PAID_FEATURES.md`.
- Open audit findings and owner decisions: `docs/HANDOFF.md` and the "Handoff: what remains" section of `docs/NOTCHAI_ROADMAP.md`.
