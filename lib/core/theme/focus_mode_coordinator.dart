import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:flutter/services.dart';

enum FocusModeReason { focusTheme, videoPlayback }

enum FocusCapability { activated, permissionRequired, unsupported, failed }

/// Coordinates app-owned focus requests so video playback and the Focus theme
/// cannot accidentally restore the system policy while another request is
/// still active.
class FocusModeCoordinator {
  FocusModeCoordinator._();

  static final FocusModeCoordinator instance = FocusModeCoordinator._();

  static const MethodChannel _channel = MethodChannel(
    'elder_brother/video_focus_mode',
  );

  final Set<FocusModeReason> _reasons = <FocusModeReason>{};
  Future<void> _transition = Future<void>.value();
  bool _foreground = true;
  bool _nativeActive = false;

  bool get hasFocusReason => _reasons.isNotEmpty;

  Future<FocusCapability> capability() async {
    try {
      final granted = await _channel.invokeMethod<bool>(
        'isPolicyAccessGranted',
      );
      return granted == true
          ? FocusCapability.activated
          : FocusCapability.permissionRequired;
    } on MissingPluginException {
      return FocusCapability.unsupported;
    } on PlatformException {
      return FocusCapability.failed;
    }
  }

  Future<void> openPolicySettings() async {
    try {
      await _channel.invokeMethod<void>('openPolicyAccessSettings');
    } on MissingPluginException {
      // iOS and unsupported platforms provide their own guidance dialog.
    } on PlatformException {
      // Permission settings are best effort and never block the app.
    }
  }

  Future<FocusCapability> acquire(FocusModeReason reason) {
    if (_reasons.add(reason)) {
      AppToast.beginSilence();
    }
    return _enqueue(_sync);
  }

  Future<void> release(FocusModeReason reason) {
    if (_reasons.remove(reason)) {
      AppToast.endSilence();
    }
    return _enqueue(_sync);
  }

  Future<void> setForeground(bool foreground) {
    _foreground = foreground;
    return _enqueue(_sync).then((_) {});
  }

  Future<FocusCapability> _enqueue(Future<FocusCapability> Function() task) {
    final result = _transition.then((_) => task());
    _transition = result.then(
      (_) {},
      onError: (Object error, StackTrace stack) {},
    );
    return result;
  }

  Future<FocusCapability> _sync() async {
    final shouldBeActive = _foreground && _reasons.isNotEmpty;
    if (!shouldBeActive && _nativeActive) {
      try {
        await _channel.invokeMethod<bool>('exitFocusMode');
      } on MissingPluginException {
        // no-op
      } on PlatformException {
        // best effort; in-app silence is still reference counted
      }
      _nativeActive = false;
      return FocusCapability.activated;
    }
    if (!shouldBeActive || _nativeActive) {
      return FocusCapability.activated;
    }

    try {
      final activated = await _channel.invokeMethod<bool>('enterFocusMode');
      _nativeActive = activated == true;
      return _nativeActive
          ? FocusCapability.activated
          : FocusCapability.permissionRequired;
    } on MissingPluginException {
      // iOS cannot turn Focus on programmatically, but the caller can still
      // use the in-app silence and present manual Focus instructions.
      _nativeActive = false;
      return FocusCapability.unsupported;
    } on PlatformException {
      _nativeActive = false;
      return FocusCapability.failed;
    }
  }
}
