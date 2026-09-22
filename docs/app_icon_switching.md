# App icon switching

The launcher icon picker is implemented through the `elder_brother/app_icon`
MethodChannel. `AppIconCatalog` in `lib/core/app_icon/app_icon_option.dart` is
the Dart source of truth for IDs, labels, previews, and native names. The
selected ID is stored locally under `app_icon`; it is not sent to the server.

The currently registered identifiers are `default` (Android
`.IconDefaultAlias`, iOS `nil`/the primary `AppIcon` set).

## Current state

The catalog now exposes three bundled choices:

- `default` / Focus gold: the primary icon and the default after installation.
- `day` / Day blue: the `AppIconDay` iOS set and `IconDayAlias` Android alias.
- `night` / Night mint: the `AppIconNight` iOS set and `IconNightAlias`
  Android alias.

The in-app mark follows the selected visual theme. The launcher selection is
stored locally under `app_icon` and remains independent from that theme.

## Adding an icon

1. Add the source artwork and a square opaque preview under `assets/`.
2. Add matching density resources, adaptive foreground/background layers, and a
   disabled Android `activity-alias`; map the stable ID in `MainActivity.kt`.
   Keep a disabled clone of the manifest-enabled gold alias so returning to the
   default icon does not require disabling the alias that launched the task.
3. Add an iOS `.appiconset` and include its name in
   `ASSETCATALOG_COMPILER_ALTERNATE_APPICON_NAMES` for every build
   configuration.
4. Add the same stable ID to `AppIconCatalog.options`, including the preview,
   iOS set name, and Android alias name.
5. Add localized `profile.*` labels and test switching, relaunching, and reset.

The Android implementation enables the selected alias before retiring other
aliases and uses `DONT_KILL_APP`. Alternate aliases are reset to their
manifest-default (`DEFAULT`) state. The alias that owns the current task is
left enabled while the app is visible and cleaned up from `onStop`, because
some OEM launchers finish the current task when that alias is disabled in the
foreground. This keeps the Flutter activity and its persisted session alive.
The release application ID is `com.elder.brother`, while the Kotlin/manifest
namespace remains `com.example.elder_brother`; `MainActivity` therefore passes
the release ID as the `ComponentName` package and the fully qualified
namespace name as its class. Keeping this split is required for the aliases to
resolve on installed release builds.
iOS delegates to
`UIApplication.setAlternateIconName`, so Apple's confirmation behavior is
preserved. `AppIconCatalog.byNativeId` maps platform names back to stable IDs,
and a failed native operation is not persisted.

## Remaining asset work

The current build includes all three icon sets, Android density resources, and
manifest aliases. Test on a real launcher because icon caches can delay
Android's visual refresh; iOS may show its native confirmation UI.
