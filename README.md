<p align="center">
  <img src="assets/cobalt-icon.svg" width="96" height="96" alt="Cobalt icon" />
</p>

<h1 align="center">Cobalt</h1>

<p align="center">
  Custom unbranded Chromium for Android (<code>fr.xinolab.cobalt</code>) with zero-VPS Google Sync, full Chrome extensions, Android Autofill, and integrated Google Discover/Search Custom Tabs.
</p>

<p align="center">
  <strong>Current Release:</strong> <code>v1.0-chrome159</code> &nbsp;·&nbsp;
  <strong>Chromium Base:</strong> <code>159.0.8154.115</code> &nbsp;·&nbsp;
  <strong>Target:</strong> Android <code>arm64</code>
</p>

---

## Highlights

- **Zero-VPS Google Sync (`0001`, `0002`):** Pure-Java on-device `gpsoauth` client (`GpsOAuthClient`) + isolated `:local_signin` WebView flow (`LocalGoogleSignInActivity`) and `LocalAccountManagerDelegate`. Syncs Bookmarks, History, Synced Tabs, Extensions, Reading List, Preferences, and Device Info directly with Google Sync — no Google Play Services bindings and no external relay server.
- **Full Chrome Extensions on Android (`0003`):** Built on Chromium's `is_desktop_android = true` with adapted phone/tablet compatibility patches (MV2 + MV3, Chrome Web Store auto-Desktop-Site, off-store CRX installs, phone toolbar & popups, responsive `chrome://extensions`).
- **Android Autofill & Clean Daily-Driver UX (`0004`):**
  - Unblocks Android's native Autofill framework (Google Password Manager and 3P managers) while stripping Chromium's broken GMS-only password UI/warnings.
  - Disables Android Mirror consistency so standard web Google Sign-In works cleanly without native picker loops.
  - Strips the broken unbranded NTP Discover card.
  - Promotes Google Discover, Google News, Google Search, and Gmail links cleanly into integrated Custom Tabs (no root required).
  - Removes Chrome OS User-Agent spoofing so desktop-mode tabs report `X11; Linux x86_64` with `platform: "Android"` instead of `CrOS`.
- **Cobalt Branding (`0005`):** Dedicated package ID (`fr.xinolab.cobalt`), label (`Cobalt`), and `Co²⁷` adaptive/monochrome launcher icon for clean side-by-side install alongside stock Chrome.
- **Local-Only Extension Toggles (`0006`):** Extension enable/disable state stays strictly local per Android device while still syncing extension installs from desktop Chrome. Newly synced extensions arrive disabled by default so mobile battery isn't drained by heavy desktop extensions.

- **Dual Update Support (`0007` + Obtainium):** Built-in GitHub Releases popup updater (`Cobalt Updates` in Settings + silent 12h launch check, SHA-256 verified against `SHA256SUMS.txt`, `PackageInstaller.Session` handoff) **and** a ready-to-import [Obtainium](https://github.com/ImranR98/Obtainium) profile.

## Automatic Updates (In-App & Obtainium)

Cobalt supports **both** a built-in popup updater and **[Obtainium](https://github.com/ImranR98/Obtainium)**:

- **In-app updater:** Checks `https://api.github.com/repos/barnabe-jouanard/cobalt/releases/latest` every 12 hours on launch (and on demand under **Settings → Cobalt Updates**). Works with zero config once the repo is public; tap **GitHub Token** in the dialog if testing while private.
- **Obtainium (Android standard for GitHub APKs):** Download [`config/obtainium.json`](config/obtainium.json) and import it in **Obtainium → Import/Export → Import**. While this repository is private, add a read-only GitHub PAT (`Contents: Read`) under **Obtainium → Settings → GitHub Personal Access Token**.

Full setup instructions, checksum verification, and optional no-root Custom Tabs takeover commands are in [`docs/UPDATING.md`](docs/UPDATING.md).

## Repository Layout

```text
cobalt/
├── assets/                   # Co²⁷ SVG icon and 512px PNG
├── config/
│   ├── args.gn.template      # GN build args template (no secrets)
│   └── obtainium.json        # Ready-to-import Obtainium OTA config
├── docs/
│   └── UPDATING.md           # Obtainium, manual install, Custom Tabs & release guide
├── patches/
│   ├── 0001..0006-*.patch    # Ordered Chromium patch series
│   └── README.md             # Patch index and upstream base pin
├── scripts/
│   ├── apply-patches.sh      # Check & apply patches to a Chromium checkout
│   ├── build.sh              # Run gn gen + autoninja chrome_public_apk
│   ├── export-patches.sh     # Re-export patches cleanly from a Chromium tree
│   └── release.sh            # Generate SHA256SUMS.txt and publish GitHub Release
├── CHANGELOG.md              # Release history
├── README.md
└── SECURITY.md               # Signing key, token hygiene, and debuggability policy
```

## Upstream Base

- **Chromium tag:** `159.0.8154.115`
- **Commit:** `e5982cbe73ad11a203eb68b4c9ca5147251f7056`
- **In-app build tag:** `v1.0 chrome 159`
- **Target:** Android `arm64` (`chrome_public_apk`)

## Building from Source

1. Check out Chromium at tag `159.0.8154.115` (`e5982cbe73ad11a203eb68b4c9ca5147251f7056`) with `depot_tools` (`target_os = ['android']`).
2. Apply the patch series:
   ```bash
   ./scripts/apply-patches.sh /path/to/chromium/src
   ```
3. Copy `config/args.gn.template` to `<chromium_src>/out/arm64/args.gn` and optionally configure your own local signing keystore (`android_keystore_path`, `android_keystore_name`, `android_keystore_password`). Never commit keystores or passwords.
4. Build:
   ```bash
   ./scripts/build.sh /path/to/chromium/src
   ```

## Known Limitations

- **Passkeys with Google Password Manager:** Android's Credential Manager enforces a provider allowlist (`privileged_apps.json`) matching `(package_name, SHA-256 signing certificate)`. Google Play Services rejects independently signed browser APKs for passkey creation/assertion. Password autofill via Android Autofill works normally; third-party/OEM providers that accept custom browsers (e.g., Samsung Pass) can handle passkeys if enabled in Android Settings.
- **No Play Store Distribution:** Distributed exclusively via GitHub Releases.

## Attribution & Licensing

- Patches and scripts in this repository are provided under **`BSD-3-Clause`** (`SPDX-License-Identifier: BSD-3-Clause`), matching upstream Chromium.
- Upstream Chromium source is licensed under Chromium's BSD-style license.
- Extension phone/tablet compatibility patches (`0003`) are adapted from [`jqssun/android-titanium-browser`](https://github.com/jqssun/android-titanium-browser) (`v159.0.8154.58`).
- Android Autofill and Credential Manager patches (`0004`) draw on architectural patterns from GrapheneOS Vanadium.
- "Chrome", "Chromium", and "Google" are trademarks of Google LLC; Cobalt is an independent unbranded build not affiliated with Google.
