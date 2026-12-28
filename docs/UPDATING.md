# Installing & Updating Cobalt

Cobalt is distributed through GitHub Releases (not Google Play). The recommended way to receive automatic updates on Android is **[Obtainium](https://github.com/ImranR98/Obtainium)**.

## Automatic Updates with Obtainium (Recommended)

1. Install **Obtainium** from its official GitHub Releases page (or F-Droid/IzzyOnDroid).
2. Download [`config/obtainium.json`](../config/obtainium.json) to your phone/tablet.
3. Open Obtainium → **Import/Export** → **Import** → select `obtainium.json`.
   - It pre-configures the repository URL (`https://github.com/barnabe-jouanard/cobalt`), the APK filter (`^Cobalt-arm64-.*\.apk$`), and version detection matching Android's `versionName` (`159.0.8154.115`) against the GitHub release title (`Cobalt v1.0 — Chrome 159.0.8154.115`).
4. **While this repository is private:** create a fine-grained GitHub Personal Access Token (PAT) with **read-only `Contents` access** to `barnabe-jouanard/cobalt`, and paste it in Obtainium under **Settings → GitHub Personal Access Token**. Once the repository is made public, no token is required.
5. Tap **Cobalt** → **Check for updates**. Obtainium will compare your installed `versionName` against the latest release and prompt to install updates signed with the same release key.

### Manual Add in Obtainium (Without Importing JSON)

| Setting | Value |
| --- | --- |
| App source URL | `https://github.com/barnabe-jouanard/cobalt` |
| Override source | `GitHub` |
| APK filter regex | `^Cobalt-arm64-.*\.apk$` |
| Use release title as version | Enabled |
| Version extraction regex | `([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)` |
| Match group to use | `$1` |

> **Important:** Do **not** change the signing keystore between releases. Android rejects in-place updates if the signing certificate changes.

## Manual Installation & Checksum Verification

1. Download `Cobalt-arm64-*.apk` and `SHA256SUMS.txt` from the [Releases](https://github.com/barnabe-jouanard/cobalt/releases) page.
2. Verify the download:
   ```bash
   sha256sum -c SHA256SUMS.txt
   ```
3. Install on your device:
   - Directly on Android by tapping the APK, or
   - Over ADB: `adb install -r Cobalt-arm64-v1.0-chrome159.apk`

## Optional: Google Discover / News / Search Custom Tabs Takeover (No Root)

Cobalt exposes `androidx.browser.customtabs.CustomTabsService`. When stock Chrome is disabled and Cobalt is set as the default browser, Google Discover, Google News, Google Search, and Gmail open articles directly in Cobalt Custom Tabs:

```bash
adb shell cmd role add-role-holder android.app.role.BROWSER fr.xinolab.cobalt 0
adb shell pm disable-user --user 0 com.android.chrome
```

Verify Chrome is disabled:

```bash
adb shell pm list packages -d | grep com.android.chrome
```

To revert at any time:

```bash
adb shell pm enable com.android.chrome
```

## Maintainer Release Checklist

1. Bump upstream Chromium tag (e.g. `159.0.8154.115`) in WSL/Linux and run `git apply` with `./scripts/apply-patches.sh`.
2. Update `BUILD_TAG` in `LocalAccountManagerDelegate.java` and re-export changed patches via `./scripts/export-patches.sh`.
3. Run `gclient sync --no-history -D --force` so `DEPS` security rolls (V8, Skia, PDFium, ANGLE, Dawn, FFmpeg, libvpx, WebRTC) are included.
4. Build and stage the signed APK with `./scripts/build.sh /path/to/chromium/src`.
5. Run `./scripts/release.sh <tag> "<release title>" <apk-path> [notes-file]` (include the 4-part Chromium version `X.Y.Z.W` in `<release title>` so Obtainium detects the version accurately).
6. Confirm no secrets, tokens, or personal fallbacks appear in patches or APK strings before publishing.
