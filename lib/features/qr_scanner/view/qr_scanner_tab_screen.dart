import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/view/course_details_screen.dart';
import '../../main/navigation/main_tab_navigation.dart';
import 'manager/bloc/qr_bloc.dart';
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
  late final QrBloc _qrBloc;
  var _handlingScan = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _qrBloc = getIt<QrBloc>();
    // autoStart: true — MobileScanner starts after its own debug attach/stop
    // handshake. Manual start with autoStart:false raced that and left a black
    // placeholder (camera never opened).
    _scannerController = MobileScannerController(
      autoStart: true,
      detectionSpeed: DetectionSpeed.normal,
      detectionTimeoutMs: 350,
      formats: const [BarcodeFormat.qrCode],
      facing: CameraFacing.back,
      autoZoom: true,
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
        .map((b) => b.rawValue?.trim())
        .whereType<String>()
        .firstWhere((v) => v.isNotEmpty, orElse: () => '');
    if (raw.isEmpty) return;

    if (!mounted) return;
    setState(() => _handlingScan = true);
    await _scannerController.stop();
    if (!mounted) return;
    _qrBloc.add(RedeemCodeEvent(code: raw.trim()));
  }

  Future<void> _restartScanner() async {
    if (mounted) {
      setState(() => _handlingScan = false);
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
    MainTabNavigation.instance.jumpToTab(
      0,
      duration: AppMotion.duration(context, AppMotion.standard),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scannerController.dispose();
    _qrBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BlocProvider.value(
      value: _qrBloc,
      child: MultiBlocListener(
        listeners: [
          BlocListener<QrBloc, QrState>(
            listenWhen: (p, c) => p.redeemStatus != c.redeemStatus,
            listener: (context, state) async {
              switch (state.redeemStatus) {
                case BlocStatus.loading:
                  Loading.show(context);
                case BlocStatus.failed:
                  Loading.close();
                  AppToast.showToast(
                    context: context,
                    message:
                        state.errorMessage ?? 'qr_scanner.redeem_failed'.tr(),
                    type: ToastificationType.error,
                  );
                  await _restartScanner();
                case BlocStatus.success:
                  Loading.close();
                  final courseId = state.redeem?.courseIdString ?? '';
                  AppToast.showToast(
                    context: context,
                    message:
                        state.redeem?.message ??
                        'qr_scanner.redeem_success'.tr(),
                    type: ToastificationType.success,
                  );
                  _qrBloc.add(ClearQrEvent());
                  if (courseId.isNotEmpty && mounted) {
                    final route = context.pushRoute<void>(
                      '/course-details',
                      arguments: CourseDetailsScreenParam(
                        courseId: courseId,
                        isSubscribed: true,
                      ),
                    );
                    if (route != null) {
                      await route;
                    }
                    await _restartScanner();
                    return;
                  }
                  await _restartScanner();
                case BlocStatus.init:
                case null:
                  break;
              }
            },
          ),
        ],
        child: Scaffold(
          backgroundColor: colors.brandDark,
          body: LayoutBuilder(
            builder: (context, constraints) {
              final size = Size(constraints.maxWidth, constraints.maxHeight);

              return Stack(
                fit: StackFit.expand,
                children: [
                  MobileScanner(
                    controller: _scannerController,
                    onDetect: _onQrDetected,
                    tapToFocus: true,
                    errorBuilder: (context, error) =>
                        _ScannerErrorView(error: error),
                  ),
                  const QrScannerOverlay(
                    scanWindowSize: QrScannerTabScreen.scanWindowSize,
                  ),
                  Center(
                    child: QrScanFrame(
                      size: QrScannerTabScreen.scanWindowSize,
                      detected: _handlingScan,
                    ),
                  ),
                  Positioned(
                    left: AppTheme.screenMargin,
                    right: AppTheme.screenMargin,
                    top:
                        size.height / 2 +
                        QrScannerTabScreen.scanWindowSize / 2 +
                        48,
                    child: Column(
                      children: [
                        Text(
                          'qr_scanner.hint'.tr(),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(color: colors.textPrimary),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'qr_scanner.subtitle'.tr(),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: colors.onSurfaceVariant),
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
                        final torchReady =
                            state.isInitialized &&
                            state.isRunning &&
                            state.torchState != TorchState.unavailable;
                        return QrScannerTopBar(
                          torchOn: state.torchState == TorchState.on,
                          torchEnabled: torchReady,
                          onClose: _onClose,
                          onToggleTorch: () {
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
        ),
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
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: colors.textPrimary),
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
