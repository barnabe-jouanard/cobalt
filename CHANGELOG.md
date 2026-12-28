# Changelog

All notable changes to Cobalt are documented here. Release titles include the exact Chromium 4-part version so Obtainium can match Android's installed `versionName`.

## [v1.0-chrome159] — 2026-12-28 (Chromium `159.0.8154.115`)

- **Release:** First non-debuggable `v1.0` release (`debuggable_apks = false`).
- **Security:** Rebased Cobalt from Chromium `159.0.8154.33` to **`159.0.8154.115`** (`e5982cbe73`), picking up the December 17, 2026 M159 security fixes (including Critical `CVE-2026-155242` and High-severity fixes) plus updated `DEPS` rolls for V8, Skia, PDFium, ANGLE, Dawn, FFmpeg, libvpx, and WebRTC.
- **In-App Updater (`0007`):** Added `CobaltUpdateChecker.java` with a silent 12h launch check on `ChromeTabbedActivity`, a `Cobalt Updates` row in Settings, clean markdown stripping in the update popup notes, proper `-beta.N` / `-rc.N` version comparison alongside Chromium 4-part version comparison, an optional read-only GitHub PAT dialog for private-repo testing (not needed once public), SHA-256 verification against `SHA256SUMS.txt`, and `PackageInstaller.Session` installation (zero new permissions; Obtainium config `config/obtainium.json` remains supported alongside it).
- **Versioning & UI:** `COBALT_VERSION = "v1.0"`, `SYNC_MODULE_VERSION = "v1.0"`, clean two-line `Cobalt:` / `Chromium:` display in both Settings → `Cobalt Updates` and About Chrome → `Application version`.
- **Updates:** Added Obtainium auto-update configuration ([`config/obtainium.json`](config/obtainium.json)), update guide ([`docs/UPDATING.md`](docs/UPDATING.md)), and release automation scripts (`scripts/export-patches.sh`, `scripts/release.sh`).
- **Repository:** Reorganized docs, patch notes, and build scripts for clean `v1.0` releases.

## [v1.0-beta.3] — 2026-12-26 (Chromium `159.0.8154.33`)

- **Extensions Sync:** Added patch `0006-local-extension-sync-state.patch` to keep extension ON/OFF toggles strictly local per Android device while still syncing extension installs from desktop Chrome (newly synced extensions arrive disabled by default).

## [v1.0-beta.2] — 2026-12-26 (Chromium `159.0.8154.33`)

- **Branding:** Integrated the `Co²⁷` adaptive launcher icon, monochrome themed icon, and mipmap density set into patch `0005-cobalt-branding.patch`.
- **Custom Tabs:** Promoted Google Search opt-out intents with `https://www.google.*` referrers into integrated Custom Tabs alongside Discover, News, and Gmail.

## [v1.0-beta.1] — 2026-12-17 (Chromium `159.0.8154.33`)

- Initial Cobalt rebrand (`fr.xinolab.cobalt`, label `Cobalt`, dedicated RSA-4096 release keystore).
- Included zero-VPS Google Sync (`0001`, `0002`), full MV2/MV3 Android extensions (`0003`), Android Autofill/CredMan + Discover/News Custom Tabs + no-`CrOS` UA (`0004`).
