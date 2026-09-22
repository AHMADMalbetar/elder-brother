import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ScreenSecurityService {
  ScreenSecurityService() : _channel = const MethodChannel(_channelName);

  @visibleForTesting
  ScreenSecurityService.forTesting(MethodChannel channel) : _channel = channel;

  static const _channelName = 'elder_brother/screen_security';

  final MethodChannel _channel;
  final Set<Object> _owners = <Object>{};
  final ValueNotifier<bool> captureActive = ValueNotifier<bool>(false);

  Future<void>? _initialization;
  Future<void> _platformQueue = Future<void>.value();
  bool _nativeSecure = false;

  bool get hasActiveProtection => _owners.isNotEmpty;

  Future<void> initialize() => _initialization ??= _initialize();

  Future<void> acquire(Object owner) {
    _owners.add(owner);
    return _synchronizeNativeState();
  }

  Future<void> release(Object owner) {
    _owners.remove(owner);
    return _synchronizeNativeState();
  }

  Future<void> _initialize() async {
    _channel.setMethodCallHandler(_handleNativeCall);
    try {
      final captured = await _channel.invokeMethod<bool>('isScreenCaptured');
      captureActive.value = captured ?? false;
    } on PlatformException catch (error) {
      _debugLog('Screen capture state is unavailable: ${error.code}');
    } on MissingPluginException {
      _debugLog('Screen security is unavailable on this platform.');
    }
  }

  Future<dynamic> _handleNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'captureStateChanged':
        captureActive.value = call.arguments == true;
        return null;
      case 'screenshotTaken':
        _debugLog('The operating system reported a screenshot event.');
        return null;
    }
    return null;
  }

  Future<void> _synchronizeNativeState() {
    _platformQueue = _platformQueue.then((_) async {
      await initialize();
      final desired = _owners.isNotEmpty;
      if (desired == _nativeSecure) return;
      try {
        await _channel.invokeMethod<void>(
          desired ? 'enableSecureScreen' : 'disableSecureScreen',
        );
        _nativeSecure = desired;
      } on PlatformException catch (error) {
        _debugLog('Screen security update failed: ${error.code}');
      } on MissingPluginException {
        _debugLog('Screen security is unavailable on this platform.');
      }
    });
    return _platformQueue;
  }

  void _debugLog(String message) {
    if (kDebugMode) debugPrint(message);
  }
}
