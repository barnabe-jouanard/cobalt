# Cobalt Patch Series

Ordered patches applied on top of Chromium **`159.0.8154.115`** (`e5982cbe73ad11a203eb68b4c9ca5147251f7056`).

| Patch | Purpose |
| --- | --- |
| `0001-sync-token-from-file.patch` | Sync token bootstrap & delegation to on-device `sync-master.json` in `SyncAuthManager`. |
| `0002-primary-account-without-gms.patch` | GMS-free primary account & self-refreshing Sync (`GpsOAuthClient`, `LocalAccountManagerDelegate`, isolated `:local_signin` `LocalGoogleSignInActivity`), Settings sign-in wiring, `BUILD_TAG = "v1.0.1 chrome 159"`, and disabled Android Mirror consistency so web Google Sign-In works cleanly. |
| `0003-android-extensions.patch` | Full Android extensions support (MV2 + MV3, Chrome Web Store auto-Desktop-Site, off-store CRX, phone toolbar/popups, responsive `chrome://extensions`), adapted from `jqssun/android-titanium-browser`. |
| `0004-android-autofill-and-credman.patch` | Android Autofill / Google Password Manager enablement, CredMan wiring, stripped built-in GMS password UI/sync prompts, stripped broken NTP Discover card, Google Discover/News/Search/Gmail Custom Tab promotion (including `https://www.google.*` referrers on opt-out intents), and removal of `CrOS` User-Agent spoofing. |
| `0005-cobalt-branding.patch` | Launcher, widget, and Custom Tab `"Running in Cobalt"` branding strings (`channel_constants.xml`) plus the `Co²⁷` adaptive launcher icon, monochrome themed icon, and mipmap densities (`git diff --binary`). |
| `0006-local-extension-sync-state.patch` | Keeps extension enable/disable toggles strictly local per device on Android while still syncing installs/uninstalls; newly synced extensions install disabled by default (`DISABLE_USER_ACTION`). |
| `0007-cobalt-in-app-updater.patch` | Lightweight GitHub Releases in-app popup updater (`CobaltUpdateChecker.java`), throttled 12h launch check, `Cobalt Updates` Settings row, optional private-repo PAT dialog, SHA-256 verification against `SHA256SUMS.txt`, and `PackageInstaller.Session` install flow (zero new manifest permissions). |
