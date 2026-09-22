# Elder Brother

Flutter learning application with protected online and offline course video playback.

## Protected video integration

The app implements the `/api/v1` protected-media contract:

- stable installation device registration;
- short-lived signed online playback sessions;
- protected offline-license creation;
- immediate private MP4 download with size and SHA-256 verification;
- per-download AES-256-CTR + HMAC-SHA256 encryption in the app sandbox;
- encryption keys stored separately in platform secure storage;
- plain temporary MP4 deletion before server completion is confirmed;
- completion retry without creating a second license record;
- trusted server-clock offset, refresh, revocation, and deletion handling;
- authenticated range playback from encrypted `.ev1` files through an ephemeral loopback data source that decrypts requested bytes in memory only.

No bearer token is attached to signed media URLs, and signed URLs, tokens, or encryption keys are not logged.

## API configuration

The default API base URL is:

```text
https://elder-brothers.mustafafares.com/api/v1
```

Override it at build time:

```bash
flutter run --dart-define=API_BASE_URL=https://your-host.example/api/v1
```

## Required authentication state

Protected JSON requests read the Sanctum access token from the existing `token` key in `SharedPreferencesHelper`. The existing authentication feature must store the backend token there after login.

## Development

The repository currently depends on a local package:

```yaml
common_package:
  path: ../../mine/common_package
```

That package must exist before running Flutter commands.

```bash
flutter pub get
flutter analyze
flutter test
```

## Security notes

Offline files are stored in application support storage, never in public Downloads or Gallery folders. Playback verifies the encrypted file SHA-256 and EV1 HMAC before opening a random, header-protected loopback range stream. The implementation does not recreate a complete plain MP4 on disk.

This MVP does not prevent screen recording, runtime extraction, rooted/jailbroken-device attacks, or a modified application. Platform DRM remains the stronger future option.
