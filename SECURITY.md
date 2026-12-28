# Security & Privacy Policy

- **Release Signing:** Official Cobalt builds are signed with a private RSA-4096 PKCS12 release keystore kept strictly outside this repository. Never commit `.keystore`, `.jks`, `.p12`, `.pass`, or populated `args.gn` files containing signing credentials.
- **Sync Credentials:** On-device Sync tokens (`sync-master.json`, `sync-token-cache.json`) reside solely inside the app's private Android data directory (`files/`). Never commit or share token files, screenshots containing tokens, or verbose auth logs.
- **Security Updates:** Chromium security releases ship on a 2-week major cadence plus point updates. Check [`CHANGELOG.md`](CHANGELOG.md) and GitHub Releases for the current pinned Chromium version.
- **Debuggability Note:** Release builds (`v1.0-chrome159` and newer) ship with `debuggable_apks = false` so private app data (`files/`, cookies, tokens) cannot be read via ADB `run-as`. Set `debuggable_apks = true` only in local development builds if you need `run-as` diagnostics.
