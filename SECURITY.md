# Security policy

## Reporting a problem

Please do not open a public issue for a security problem. Either use GitHub's private form ([report a vulnerability](https://github.com/AdityaJainDXB/NotchApples/security/advisories/new)) or email **notchapples.support@gmail.com**. Include:

- what you found and where (app version, macOS or Windows version, the file or screen involved),
- the steps to reproduce it,
- what an attacker could do with it.

Never include a real licence key, access code, token or password in the report. Redact screenshots.

You should get a first reply within a few days. This is a small project run by one owner, so there is no bug bounty and no fixed fix deadline, but reports are read and acted on, and you will be credited in the release notes if you want to be.

## What is in scope

- The Mac app (`NotchApple/`) and the Windows app (`NotchWindows/`), including the updater, plugins, `notchapple://` links and the companion connection.
- The licence server (`server/license-worker`) and the room relay (`server/room-relay`).
- The website (`web/`).

Private modules (the Ultimate features) live in a separate private repository and are not part of this repository, but a problem that reaches them through the app is still in scope.

## Supported versions

Only the newest release is supported. Mac and Windows share one version number; update through the in-app updater (or `brew upgrade --cask notch-apple` on Mac, the latest installer on Windows) before reporting.

## What the repository already does

- Secret scanning, push protection, Dependabot alerts and security updates, and private vulnerability reporting are enabled on GitHub.
- Update downloads are signed; see `docs/PROTECTING_PAID_FEATURES.md` and `docs/HANDOFF.md` for the current state of signature enforcement.
- `.github/dependabot.yml` keeps GitHub Actions, npm, Cargo and Swift package versions current.
- Secrets, signing keys and Firebase client config are kept out of git (see `.gitignore`).
