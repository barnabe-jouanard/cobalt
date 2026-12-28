<p align="center"><img src="assets/cobalt-icon-rounded.png" width="112" alt="Cobalt rounded app icon"></p>

<h1 align="center">Cobalt</h1>

<p align="center">Custom unbranded Chromium for Android with full desktop extensions, direct Google Sync, and integrated Discover/Search Custom Tabs.<br>No Google Play Services bindings, no relay server, no root.</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-v1.0-2563EB" alt="Cobalt v1.0">
  <img src="https://img.shields.io/badge/Chromium-159.0.8154.115-4285F4?logo=googlechrome&amp;logoColor=white" alt="Chromium 159.0.8154.115">
  <img src="https://img.shields.io/badge/Android-10%2B%20arm64-3DDC84?logo=android&amp;logoColor=white" alt="Android 10+ arm64">
  <img src="https://img.shields.io/badge/license-BSD--3--Clause-blue" alt="BSD-3-Clause license">
  <a href="https://buymeacoffee.com/clascheur" rel="nofollow"><img src="https://img.shields.io/badge/Buy_Me_A_Coffee-clascheur-ffdd00?logo=buymeacoffee&amp;logoColor=000" alt="Buy Me A Coffee"></a>
</p>

<p align="center"><a href="#what-it-does">Features</a> · <a href="#get-started">Get started</a> · <a href="#updates">Updates</a> · <a href="#build-from-source">Build</a> · <a href="#how-it-works">How it works</a> · <a href="#credits">Credits</a></p>

> **Independent unbranded Chromium build.** Not affiliated with, endorsed by, or supported by Google. "Chrome", "Chromium", and "Google" are trademarks of Google LLC. No proprietary Google source or signing keys are distributed in this repository.

> **Status (`v1.0` · Chromium `159.0.8154.115`):** First public-ready non-debuggable release (`debuggable_apks = false`). Built on the December 17, 2026 M159 security fixes (including Critical `CVE-2026-155242` and updated V8, Skia, PDFium, ANGLE, Dawn, FFmpeg, libvpx, and WebRTC rolls) with zero-VPS Google Sync, full MV2/MV3 extensions, local-only extension toggles, Android Autofill, Google Discover/News/Search Custom Tabs, `Co²⁷` adaptive/monochrome icons, and dual update support (native in-app popup + Obtainium). See the [changelog](CHANGELOG.md).

## What it does

- **Sync directly without GMS or a VPS.** Pure-Java `gpsoauth` client (`GpsOAuthClient`) and isolated `:local_signin` WebView flow (`LocalGoogleSignInActivity`) sync Bookmarks, History, Synced Tabs, Extensions, Reading List, Preferences, and Device Info directly with Google Sync.
- **Run full Chrome extensions on Android.** MV2 and MV3 support on phones and tablets with automatic Desktop Site on the Chrome Web Store, off-store CRX installs, toolbar popups, and responsive `chrome://extensions`.
- **Keep mobile battery sane.** Extension ON/OFF toggles stay strictly local per Android device while still syncing installs from desktop Chrome — newly synced extensions arrive disabled by default.
- **Use Android's real password manager.** Enables Android Autofill (Google Password Manager and 3P managers) while stripping Chromium's broken GMS-only password prompts and sync errors.
- **Clean daily-driver browsing.** Removes the broken unbranded NTP Discover card, disables `CrOS` User-Agent spoofing (`X11; Linux x86_64` + `platform: "Android"`), and promotes Google Discover, News, Search, and Gmail links cleanly into integrated Custom Tabs.
- **Install side-by-side.** Dedicated package ID (`fr.xinolab.cobalt`), label (`Cobalt`), and `Co²⁷` adaptive/monochrome icon live peacefully next to stock Chrome.
- **Stay updated your way.** Supports both Cobalt's native in-app popup updater (SHA-256 verified) and [Obtainium](https://github.com/ImranR98/Obtainium).

| Component | Status in `v1.0` |
| --- | --- |
| Chromium base | `159.0.8154.115` (`e5982cbe73`), `arm64`, Android 10+ (`minSdk 29`) |
| Google Sync | Direct on-device auto-refresh (`sync v1.0`), no VPS or GMS required |
| Extensions | MV2 + MV3, phone toolbar/popups, local-only ON/OFF toggles |
| Passwords & Passkeys | Passwords via Android Autofill; GMS passkeys blocked by allowlist (see limits) |
| Custom Tabs takeover | Discover, News, Google Search & Gmail promoted cleanly (no root) |
| Updates | In-app GitHub Releases popup (`0007`) + Obtainium config (`config/obtainium.json`) |

## Get started

1. Download `Cobalt-arm64-*.apk` and `SHA256SUMS.txt` from [Releases](https://github.com/barnabe-jouanard/cobalt/releases).
2. Verify the checksum:
   ```sh
   sha256sum -c SHA256SUMS.txt
   ```
3. Install directly on Android or via ADB:
   ```sh
   adb install -r Cobalt-arm64-v1.0-chrome159.apk
   ```
4. *(Optional)* Let Google Discover, News, Search, and Gmail open articles in Cobalt Custom Tabs (no root):
   ```sh
   adb shell cmd role add-role-holder android.app.role.BROWSER fr.xinolab.cobalt 0
   adb shell pm disable-user --user 0 com.android.chrome
   ```

> **Google Play Protect note:** Self-signed Chromium forks that request `REQUEST_INSTALL_PACKAGES` (standard Chromium Android) can trigger a Play Protect warning on first install. See [`docs/UPDATING.md`](docs/UPDATING.md) and [`SECURITY.md`](SECURITY.md) for verification details.

## Updates

Cobalt supports **two** update paths out of the box:

- **Built-in popup updater (`0007`):** Silently checks GitHub Releases every 12 hours on main browser launch, and on demand under **Settings → Cobalt Updates**. Compares both the Cobalt version and the 4-part Chromium version, downloads the APK with progress, verifies SHA-256 against `SHA256SUMS.txt`, and hands off to Android's `PackageInstaller`.
  - Works with zero config once the repository is public; while private, paste a fine-grained read-only PAT (`Contents: Read`) under **Cobalt Updates → GitHub Token**.
- **Obtainium:** Import [`config/obtainium.json`](config/obtainium.json) via **Obtainium → Import/Export → Import**.

Full setup, manual checklist, and Custom Tabs revert commands live in [`docs/UPDATING.md`](docs/UPDATING.md).

## How it works

```mermaid
flowchart LR
    SignIn[":local_signin WebView\n(EmbeddedSetup)"] --> Master["On-device sync-master.json\n(0600, private files/)"]
    Master --> OAuth["GpsOAuthClient\n(pure Java, no GMS)"]
    OAuth --> Sync["Google Sync\n(clients4.google.com)"]
    Patches["0001–0007 patch series\n(on Chromium 159.0.8154.115)"] --> APK["Cobalt arm64 APK\n(fr.xinolab.cobalt)"]
    GH["GitHub Releases\n(+ SHA256SUMS.txt)"] --> Updater["In-app Updater / Obtainium"]
    Updater --> APK
```

## Build from source

1. Check out Chromium at tag **`159.0.8154.115`** (`e5982cbe73ad11a203eb68b4c9ca5147251f7056`) with `depot_tools` (`target_os = ['android']`).
2. Apply the patch series:
   ```sh
   ./scripts/apply-patches.sh /path/to/chromium/src
   ```
3. Copy [`config/args.gn.template`](config/args.gn.template) to `<chromium_src>/out/arm64/args.gn` and optionally point to your own release keystore (never commit keystores or passwords).
4. Build:
   ```sh
   ./scripts/build.sh /path/to/chromium/src
   ```

| Read more | Contents |
| --- | --- |
| [`docs/UPDATING.md`](docs/UPDATING.md) | Obtainium import, manual install, Custom Tabs takeover & release checklist |
| [`patches/README.md`](patches/README.md) | Full `0001`–`0007` patch index and upstream Chromium pin |
| [`CHANGELOG.md`](CHANGELOG.md) | Version history across beta builds |
| [`SECURITY.md`](SECURITY.md) | Release signing, token hygiene, and `debuggable_apks` note |

## Known limitations

- **Passkeys with Google Password Manager:** Android's Credential Manager enforces a provider allowlist (`privileged_apps.json`) matching `(package_name, SHA-256 signing certificate)`. Google Play Services rejects independently signed browser APKs for passkey operations. Standard password autofill via Android Autofill works normally; third-party/OEM Credential Manager providers (such as Samsung Pass) can handle passkeys if enabled in Android Settings.
- **No Play Store distribution:** Distributed exclusively via GitHub Releases.

## Credits

- **[`jqssun/android-titanium-browser`](https://github.com/jqssun/android-titanium-browser)** (`v159.0.8154.58`) — phone/tablet extension compatibility patches adapted into `0003-android-extensions.patch`.
- **GrapheneOS Vanadium** — architectural patterns for Android Autofill and Credential Manager wiring in `0004-android-autofill-and-credman.patch`.
- **The Chromium Authors** — upstream Chromium engine and Android shell.

## License

Patches and scripts in this repository are licensed under **`BSD-3-Clause`** (`SPDX-License-Identifier: BSD-3-Clause`), matching upstream Chromium.
