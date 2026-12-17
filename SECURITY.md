# Security & Privacy Policy

- **Release Signing:** Official Cobalt builds are signed with a private release keystore kept strictly outside this repository. Never commit `.keystore`, `.jks`, `.pass`, or `args.gn` files containing signing credentials.
- **Sync Credentials:** On-device Sync tokens (`sync-master.json`, `sync-token-cache.json`) reside solely inside the app's private Android data directory (`files/`). Never commit or share token files, screenshots containing tokens, or verbose auth logs.
- **Debuggability Note:** Beta releases (`v1.0-beta.*`) are built with `debuggable_apks = true` to support local profile migration and ADB diagnostics. Production `v1.0` releases should switch `debuggable_apks = false` once migration is complete.
