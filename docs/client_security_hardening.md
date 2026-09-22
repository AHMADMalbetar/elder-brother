# Client security hardening

Protected course details, video playback, the in-app PDF viewer, downloads, and
the study-space tab acquire a shared protected-screen lease. Android maps that
lease to `FLAG_SECURE`. iOS uses it to cover the app during inactive/background
snapshots and while `UIScreen.isCaptured` reports active capture. The video
player pauses when capture starts and is not automatically resumed.

Device root/jailbreak/emulator checks are cached for the process. Debug and
profile workflows remain usable. Release builds hide protected content when a
compromise signal is present. These signals are defense in depth and are not a
substitute for authorization, short-lived media URLs, DRM, or server controls.

Identical mutating API actions (`POST`, `PUT`, `PATCH`, and `DELETE`) share one
in-flight Future and the successful result for four seconds. The identity is a
SHA-256 digest of method, normalized path, sorted parameters, and normalized
body. GET traffic, health checks, device registration, refresh/progress calls,
analytics/event traffic, and multipart/binary transfers are excluded. Failed
transport operations are evicted immediately so normal retries still work.

## Production builds

Keep split debug information outside the repository and back it up securely for
crash symbolication. Do not package or publish it with the application.

```powershell
$symbols = 'D:\secure-build-artifacts\elder-brother\1.0.0+1\android'
flutter build appbundle --release --obfuscate --split-debug-info=$symbols
flutter build apk --release --obfuscate --split-debug-info=$symbols
```

```bash
symbols=/secure-build-artifacts/elder-brother/1.0.0+1/ios
flutter build ipa --release --obfuscate --split-debug-info="$symbols"
```

Android release builds enable R8 code minification and resource shrinking and
explicitly disable debuggability. The checked-in build still has the prior debug
signing fallback for local release validation; configure the private production
keystore in the delivery environment before store distribution. Never commit a
keystore, its passwords, or generated symbol files.

## Manual device checks

- Android: verify screenshots, screen recording, Recent Apps, nested protected
  routes, and restoration after leaving the protected stack on physical devices.
- iOS: verify inactive/background snapshots, capture start/stop, repeated
  foreground transitions, and that video stays paused after capture stops.
- Confirm course streaming, protected offline playback, downloads, external file
  launching, QR scanning, and authentication on both debug and release builds.

Files opened in another application are governed by that application's capture
policy; this app can protect only its own window and Recent Apps snapshot.
