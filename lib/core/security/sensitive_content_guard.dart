import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../di/injection.dart';
import 'device_security_service.dart';
import 'screen_security_service.dart';
import 'security_policy.dart';

class SensitiveContentGuard extends StatefulWidget {
  const SensitiveContentGuard({
    super.key,
    required this.child,
    this.active = true,
    this.onCaptureChanged,
    this.screenSecurityService,
    this.deviceSecurityService,
    this.deferChildUntilReady = true,
  });

  final Widget child;
  final bool active;
  final ValueChanged<bool>? onCaptureChanged;
  final ScreenSecurityService? screenSecurityService;
  final DeviceSecurityService? deviceSecurityService;
  final bool deferChildUntilReady;

  @override
  State<SensitiveContentGuard> createState() => _SensitiveContentGuardState();
}

class _SensitiveContentGuardState extends State<SensitiveContentGuard> {
  final Object _protectionOwner = Object();
  late final ScreenSecurityService _screenSecurity;
  late final DeviceSecurityService _deviceSecurity;

  DeviceSecurityStatus? _deviceStatus;
  bool _ready = false;
  bool _captureActive = false;
  bool _hasRevealedContent = false;
  int _activationGeneration = 0;

  @override
  void initState() {
    super.initState();
    _screenSecurity =
        widget.screenSecurityService ?? getIt<ScreenSecurityService>();
    _deviceSecurity =
        widget.deviceSecurityService ?? getIt<DeviceSecurityService>();
    _captureActive = _screenSecurity.captureActive.value;
    _screenSecurity.captureActive.addListener(_handleCaptureChanged);
    if (widget.active) unawaited(_activate());
  }

  @override
  void didUpdateWidget(covariant SensitiveContentGuard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active == widget.active) return;
    if (widget.active) {
      unawaited(_activate());
    } else {
      _deactivate();
    }
  }

  Future<void> _activate() async {
    final generation = ++_activationGeneration;
    if (mounted) setState(() => _ready = false);
    await _screenSecurity.acquire(_protectionOwner);
    final status = await _deviceSecurity.assess();
    if (!mounted || !widget.active || generation != _activationGeneration) {
      return;
    }
    setState(() {
      _deviceStatus = status;
      _ready = true;
      _captureActive = _screenSecurity.captureActive.value;
    });
    widget.onCaptureChanged?.call(_captureActive);
  }

  void _deactivate() {
    _activationGeneration++;
    _ready = false;
    unawaited(_screenSecurity.release(_protectionOwner));
  }

  void _handleCaptureChanged() {
    final next = _screenSecurity.captureActive.value;
    if (_captureActive == next) return;
    _captureActive = next;
    if (mounted && widget.active) setState(() {});
    if (widget.active) widget.onCaptureChanged?.call(next);
  }

  @override
  void dispose() {
    _activationGeneration++;
    _screenSecurity.captureActive.removeListener(_handleCaptureChanged);
    unawaited(_screenSecurity.release(_protectionOwner));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.active) {
      return widget.deferChildUntilReady ? widget.child : _stackWithCover(null);
    }

    final status = _deviceStatus;
    if (!_ready || status == null) {
      const cover = _SecurityCover(messageKey: 'security.checking');
      return widget.deferChildUntilReady ? cover : _stackWithCover(cover);
    }
    if (!SecurityPolicy.allowsProtectedContent(status)) {
      const cover = _SecurityCover(
        messageKey: 'security.compromised_device',
        icon: Icons.gpp_bad_outlined,
      );
      return widget.deferChildUntilReady ? cover : _stackWithCover(cover);
    }
    if (_captureActive) {
      const cover = _SecurityCover(
        messageKey: 'security.screen_capture_blocked',
        icon: Icons.screen_lock_portrait_outlined,
      );
      return !_hasRevealedContent && widget.deferChildUntilReady
          ? cover
          : _stackWithCover(cover);
    }
    _hasRevealedContent = true;
    return _stackWithCover(null);
  }

  Widget _stackWithCover(Widget? cover) {
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        if (cover != null) Positioned.fill(child: cover),
      ],
    );
  }
}

class _SecurityCover extends StatelessWidget {
  const _SecurityCover({
    required this.messageKey,
    this.icon = Icons.shield_outlined,
  });

  final String messageKey;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: theme.colorScheme.surface,
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 52, color: theme.colorScheme.primary),
                const SizedBox(height: 18),
                Text(
                  messageKey.tr(),
                  textAlign: TextAlign.center,
                  textDirection: Directionality.of(context),
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
