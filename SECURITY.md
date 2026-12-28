# Security & Privacy Policy

- **Release Signing:** Official Cobalt builds are signed with a private RSA-4096 PKCS12 release keystore kept strictly outside this repository. Never commit `.keystore`, `.jks`, `.p12`, `.pass`, or populated `args.gn` files containing signing credentials.
- **Sync Credentials:** On-device Sync tokens (`sync-master.json`, `sync-token-cache.json`) reside solely inside the app's private Android data directory (`files/`). Never commit or share token files, screenshots containing tokens, or verbose auth logs.
- **Security Updates:** Chromium security releases ship on a 2-week major cadence plus point updates. Check [`CHANGELOG.md`](CHANGELOG.md) and GitHub Releases for the current pinned Chromium version.
- **Debuggability Note:** Current `v1.0-chrome159` builds retain `debuggable_apks = true` to support local ADB diagnostics and profile inspection. Flip `debuggable_apks = false` in `args.gn` when building a locked-down release (keeping the same signing keystore preserves in-place upgrades).
