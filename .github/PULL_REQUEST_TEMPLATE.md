## What this changes

<!-- One or two sentences. Link the issue: Fixes #123 -->

## How I checked it

<!-- Tick what applies and say what you ran. "Not run" is fine if you say why. -->

- [ ] Mac logic tests: `scripts/run-app-tests.sh`
- [ ] Swift packages: `scripts/run-package-tests.sh Packages/NotchKit` (and `FoldCore`)
- [ ] Windows and server tests: `scripts/run-windows-smoke.sh`
- [ ] Site gate: `scripts/gate-site.sh` (if `web/` changed)
- [ ] Tried it in the running app

## Release and docs

- [ ] User-visible change: added `release-notes/`, `WhatsNew.swift`, `CHANGELOG.md` and the README "What's new" entry (see `CLAUDE.md`)
- [ ] Updated `docs/HANDOFF.md` if something is left open
- [ ] Not a release, so none of the above applies

## Safety

- [ ] No secrets, keys, tokens or licence codes in the diff
- [ ] Nothing from the private Ultimate modules is committed (see `.gitignore`)
- [ ] Licence, signing or update-key changes are called out above and need the owner's approval
