import 'package:flutter/services.dart';

import 'package:common_package/common_package.dart';

/// A launcher icon that can be selected by the user.
///
/// Alternate entries are intentionally added only when their native assets
/// have been supplied for both platforms. Keeping the catalog authoritative
/// prevents the settings UI from advertising an icon that cannot be applied.
class AppIconOption {
  const AppIconOption({
    required this.id,
    required this.labelKey,
    required this.previewAsset,
    this.iosIconName,
    this.androidAlias,
    this.isDefault = false,
  });

  final String id;
  final String labelKey;
  final String previewAsset;
  final String? iosIconName;
  final String? androidAlias;
  final bool isDefault;
}

class AppIconCatalog {
  AppIconCatalog._();

  static const defaultIcon = AppIconOption(
    id: 'default',
    labelKey: 'profile.app_icon_focus',
    previewAsset: 'assets/app_icons/previews/focus.png',
    iosIconName: null,
    androidAlias: 'IconDefaultAlias',
    isDefault: true,
  );

  static const dayIcon = AppIconOption(
    id: 'day',
    labelKey: 'profile.app_icon_day',
    previewAsset: 'assets/app_icons/previews/day.png',
    iosIconName: 'AppIconDay',
    androidAlias: 'IconDayAlias',
  );

  static const nightIcon = AppIconOption(
    id: 'night',
    labelKey: 'profile.app_icon_night',
    previewAsset: 'assets/app_icons/previews/night.png',
    iosIconName: 'AppIconNight',
    androidAlias: 'IconNightAlias',
  );

  static const options = <AppIconOption>[defaultIcon, dayIcon, nightIcon];

  static AppIconOption? byId(String? id) {
    if (id == null) return null;
    for (final option in options) {
      if (option.id == id) return option;
    }
    return null;
  }

  /// Resolves the stable catalog entry from a platform-specific icon name.
  /// iOS reports the asset-set name while Android reports the catalog ID.
  static AppIconOption? byNativeId(String? nativeId) {
    if (nativeId == null) return null;
    for (final option in options) {
      if (option.id == nativeId ||
          option.iosIconName == nativeId ||
          option.androidAlias == nativeId) {
        return option;
      }
    }
    return null;
  }
}

/// Platform bridge and persistence for the launcher icon picker.
class AppIconService {
  AppIconService({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(_channelName);

  static const preferenceKey = 'app_icon';
  static const _channelName = 'elder_brother/app_icon';

  final MethodChannel _channel;

  Future<bool> isSupported() async {
    try {
      return await _channel.invokeMethod<bool>('isSupported') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<String?> getCurrentIcon() async {
    try {
      return await _channel.invokeMethod<String>('getCurrentIcon');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  Future<AppIconOption> loadCurrent() async {
    final stored = AppIconCatalog.byId(
      SharedPreferencesHelper.getData(key: preferenceKey)?.toString(),
    );
    final nativeId = await getCurrentIcon();
    return AppIconCatalog.byNativeId(nativeId) ??
        stored ??
        AppIconCatalog.defaultIcon;
  }

  Future<bool> setIcon(AppIconOption option) async {
    try {
      final applied =
          await _channel.invokeMethod<bool>('setIcon', <String, dynamic>{
            'iconId': option.id,
            'iosIconName': option.iosIconName,
            'androidAlias': option.androidAlias,
          }) ??
          false;
      if (!applied) return false;
      await SharedPreferencesHelper.saveData(
        key: preferenceKey,
        value: option.id,
      );
      return true;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> resetToDefault() async {
    try {
      final applied = await _channel.invokeMethod<bool>('resetIcon') ?? false;
      if (!applied) return false;
      await SharedPreferencesHelper.saveData(
        key: preferenceKey,
        value: AppIconCatalog.defaultIcon.id,
      );
      return true;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
