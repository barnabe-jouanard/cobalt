# Cobalt

An unbranded Chromium 159 build for Android (`fr.xinolab.cobalt`) tailored for daily-driver use on phones and tablets.

## Features

- **Zero-VPS Google Sync (`0001`, `0002`):** Pure-Java on-device `gpsoauth` client (`GpsOAuthClient`) + isolated `:local_signin` WebView flow (`LocalGoogleSignInActivity`) and `LocalAccountManagerDelegate`. Syncs Bookmarks, History, Synced Tabs, Extensions, Reading List, Preferences, and Device Info directly with Google Sync without Google Play Services bindings or external servers.
- **Full Chrome Extensions on Android (`0003`):** Built on Chromium 159 `is_desktop_android = true` with adapted phone/tablet extension patches (MV2 + MV3, Chrome Web Store auto-Desktop-Site, off-store CRX installs, phone toolbar/popups, responsive `chrome://extensions`).
- **Android Password Manager Integration & Clean UX (`0004`):**
  - Unblocks Android's native Autofill framework (`Google Password Manager`, 3P managers) while stripping Chromium's broken GMS-only built-in password UI/sync prompts.
  - Disables Android Mirror account consistency so normal web Google Sign-In (`accounts.google.com`, Gmail, YouTube) works cleanly without native account-picker loops.
  - Strips the broken unbranded NTP Discover feed card.
  - Promotes Google Discover, Google News, and Gmail external links cleanly into integrated Custom Tabs when Cobalt is set as default browser and stock Chrome is disabled.
  - Disables Chrome OS User-Agent spoofing so desktop-mode / tablet tabs report standard Linux/Android rather than `CrOS`.
- **Cobalt Branding (`0005`):** Dedicated package ID (`fr.xinolab.cobalt`) and launcher/Custom-Tab label (`Cobalt`), allowing side-by-side installation alongside stock Chrome or upstream Chromium.

## Known Limitations

- **Passkeys with Google Password Manager:** Android's Credential Manager enforces a provider-maintained allowlist (`privileged_apps.json`) matching `(package_name, SHA-256 signing certificate)`. Google Play Services' `PasswordAndPasskeyService` rejects self-signed / independently signed browser APKs. Standard password autofill via Android Autofill works normally; third-party/OEM Credential Manager providers that accept non-Google browsers (such as Samsung Pass or custom-allowlist password managers) can handle passkeys if enabled in Android Settings.
- **No Play Store Distribution:** Distributed exclusively via GitHub Releases.

## Upstream Base

- **Chromium tag:** `159.0.8154.33`
- **Commit:** `ab2e5d8ad16ca47ad4361c9517225f1ac884d255`
- **Target:** Android `arm64` (`chrome_public_apk`)

## Building from Source

1. Check out Chromium at commit `ab2e5d8ad16ca47ad4361c9517225f1ac884d255` with `depot_tools` (`target_os = ['android']`).
2. Apply the patch series:
   ```bash
   ./scripts/apply-patches.sh /path/to/chromium/src
   ```
3. Copy `config/args.gn.template` to `<chromium_src>/out/arm64/args.gn` and optionally configure your own release keystore (`android_keystore_path`, `android_keystore_name`, `android_keystore_password`). Never commit keystores or passwords.
4. Build:
   ```bash
   ./scripts/build.sh /path/to/chromium/src
   ```

## Installing & OTA Updates

- Download `Cobalt-arm64-*.apk` from GitHub Releases and verify against `SHA256SUMS.txt`.
- For automatic updates on Android, add this repository to [Obtainium](https://github.com/ImranR98/Obtainium) (with a read-only GitHub PAT while the repository is private).
- **Optional Google Discover / News Custom Tabs Takeover (No Root):**
  1. Set Cobalt as the default browser in Android Settings (or `adb shell cmd role add-role-holder android.app.role.BROWSER fr.xinolab.cobalt 0`).
  2. Disable stock Chrome for user 0 (`adb shell pm disable-user --user 0 com.android.chrome`, reversible with `pm enable com.android.chrome`).

## Attribution & Licensing

- Patches in this repository are licensed under `BSD-3-Clause` (SPDX-License-Identifier: `BSD-3-Clause`), matching upstream Chromium.
- Upstream Chromium source is copyrighted by The Chromium Authors under Chromium's BSD-style license.
- Extension phone/tablet compatibility patches (`0003`) are adapted from [`jqssun/android-titanium-browser`](https://github.com/jqssun/android-titanium-browser) (`v159.0.8154.58`).
- Android Autofill and Credential Manager integration patches (`0004`) draw on architectural patterns from GrapheneOS Vanadium.
- "Chrome", "Chromium", and "Google" are trademarks of Google LLC; Cobalt is an independent unbranded build not affiliated with Google.
