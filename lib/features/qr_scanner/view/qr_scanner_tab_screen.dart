import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:toastification/toastification.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../main/navigation/main_tab_navigation.dart';
import 'widgets/qr_scan_frame.dart';
import 'widgets/qr_scanner_overlay.dart';
import 'widgets/qr_scanner_top_bar.dart';

class QrScannerTabScreen extends StatefulWidget {
  const QrScannerTabScreen({super.key});

  static const double scanWindowSize = 250;

  @override
  State<QrScannerTabScreen> createState() => _QrScannerTabScreenState();
}

class _QrScannerTabScreenState extends State<QrScannerTabScreen>
    with WidgetsBindingObserver {
  late final MobileScannerController _scannerController;
  var _handlingScan = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // autoStart: true — MobileScanner starts after its own debug attach/stop
    // handshake. Manual start with autoStart:false raced that and left a black
    // placeholder (camera never opened).
    _scannerController = MobileScannerController(
      autoStart: true,
      detectionSpeed: DetectionSpeed.noDuplicates,
      formats: const [BarcodeFormat.qrCode],
      facing: CameraFacing.back,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Custom controller: lifecycle is our responsibility.
    if (!_scannerController.value.hasCameraPermission) return;

    switch (state) {
      case AppLifecycleState.resumed:
        _scannerController.start();
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        _scannerController.stop();
    }
  }

  Future<void> _onQrDetected(BarcodeCapture capture) async {
    if (_handlingScan) return;
    final raw = capture.barcodes
        .map((b) => b.rawValue)
        .whereType<String>()
        .firstWhere((v) => v.isNotEmpty, orElse: () => '');
    if (raw.isEmpty) return;

    _handlingScan = true;
    await _scannerController.stop();

    if (!mounted) return;
    AppToast.showToast(
      context: context,
      message: 'qr_scanner.scan_success'.tr(args: [raw]),
      type: ToastificationType.success,
    );

    await Future<void>.delayed(const Duration(milliseconds: 1200));
    _handlingScan = false;
    if (mounted) {
      await _scannerController.start();
    }
  }

  Future<void> _toggleTorch() async {
    final state = _scannerController.value;
    if (!state.isInitialized ||
        !state.isRunning ||
        state.torchState == TorchState.unavailable) {
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: 'qr_scanner.torch_unavailable'.tr(),
        type: ToastificationType.info,
      );
      return;
    }

    try {
      await _scannerController.toggleTorch();
    } catch (_) {
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: 'qr_scanner.torch_unavailable'.tr(),
        type: ToastificationType.info,
      );
    }
  }

  void _onClose() {
    MainTabNavigation.instance.jumpToTab(0);
  }

  Rect _centeredScanWindow(Size size) {
    return Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: QrScannerTabScreen.scanWindowSize,
      height: QrScannerTabScreen.scanWindowSize,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.brandDark,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          final scanWindow = _centeredScanWindow(size);

          return Stack(
            fit: StackFit.expand,
            children: [
              MobileScanner(
                controller: _scannerController,
                onDetect: _onQrDetected,
                scanWindow: scanWindow,
                errorBuilder: (context, error) => _ScannerErrorView(error: error),
              ),
              const QrScannerOverlay(
                scanWindowSize: QrScannerTabScreen.scanWindowSize,
              ),
              const Center(
                child: QrScanFrame(size: QrScannerTabScreen.scanWindowSize),
              ),
              Positioned(
                left: AppTheme.screenMargin,
                right: AppTheme.screenMargin,
                top: size.height / 2 +
                    QrScannerTabScreen.scanWindowSize / 2 +
                    48,
                child: Column(
                  children: [
                    Text(
                      'qr_scanner.hint'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: colors.textPrimary,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'qr_scanner.subtitle'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: ValueListenableBuilder<MobileScannerState>(
                  valueListenable: _scannerController,
                  builder: (context, state, _) {
                    final torchReady = state.isInitialized &&
                        state.isRunning &&
                        state.torchState != TorchState.unavailable;
                    return QrScannerTopBar(
                      torchOn: state.torchState == TorchState.on,
                      torchEnabled: torchReady,
                      onClose: _onClose,
                      onToggleTorch: () {
                        // Keep exceptions inside _toggleTorch (not VoidCallback).
                        unawaited(_toggleTorch());
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ScannerErrorView extends StatelessWidget {
  const _ScannerErrorView({required this.error});

  final MobileScannerException error;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isPermission =
        error.errorCode == MobileScannerErrorCode.permissionDenied;

    return ColoredBox(
      color: colors.brandDark,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.screenMargin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isPermission
                    ? Icons.no_photography_outlined
                    : Icons.error_outline,
                size: 56,
                color: colors.onSurfaceVariant,
              ),
              const SizedBox(height: 16),
              Text(
                isPermission
                    ? 'qr_scanner.permission_denied'.tr()
                    : error.errorCode.message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: colors.textPrimary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                isPermission
                    ? 'qr_scanner.open_settings'.tr()
                    : (error.errorDetails?.message ?? ''),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
