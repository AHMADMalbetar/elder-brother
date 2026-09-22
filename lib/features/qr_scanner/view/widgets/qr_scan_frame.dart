import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';

/// Animated gold corner brackets and scan line for the 250×250 window.
class QrScanFrame extends StatefulWidget {
  const QrScanFrame({super.key, this.size = 250, this.detected = false});

  final double size;
  final bool detected;

  @override
  State<QrScanFrame> createState() => _QrScanFrameState();
}

class _QrScanFrameState extends State<QrScanFrame>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _scanLineController;
  late final Animation<double> _pulseOpacity;
  var _motionEnabled = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _pulseOpacity = Tween<double>(begin: 1, end: 0.82).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _scanLineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncMotion();
  }

  @override
  void didUpdateWidget(covariant QrScanFrame oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.detected != widget.detected) _syncMotion();
  }

  void _syncMotion() {
    final shouldAnimate = !AppMotion.reduceMotion(context) && !widget.detected;
    if (_motionEnabled == shouldAnimate) return;
    _motionEnabled = shouldAnimate;

    if (shouldAnimate) {
      _pulseController.repeat(reverse: true);
      _scanLineController.repeat();
    } else {
      _pulseController
        ..stop()
        ..value = 0;
      _scanLineController
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _scanLineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return AnimatedScale(
      scale: widget.detected ? 0.985 : 1,
      duration: AppMotion.duration(context, AppMotion.micro),
      curve: AppMotion.enterCurve,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: Listenable.merge([_pulseController, _scanLineController]),
          builder: (context, _) {
            final lineY = _scanLineController.value * widget.size;
            final lineOpacity =
                1 - (2 * (_scanLineController.value - 0.5).abs());

            return Stack(
              clipBehavior: Clip.none,
              children: [
                FadeTransition(
                  opacity: _pulseOpacity,
                  child: CustomPaint(
                    size: Size(widget.size, widget.size),
                    painter: _CornerBracketsPainter(color: colors.primary),
                  ),
                ),
                if (_motionEnabled)
                  Positioned(
                    top: lineY,
                    left: 0,
                    right: 0,
                    child: Opacity(
                      opacity: lineOpacity.clamp(0.12, 0.72),
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              colors.primary,
                              Colors.transparent,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: colors.primary.withValues(alpha: 0.35),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                Center(
                  child: AnimatedSwitcher(
                    duration: AppMotion.duration(context, AppMotion.micro),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(scale: animation, child: child),
                    ),
                    child: widget.detected
                        ? Container(
                            key: const ValueKey('qr-detected'),
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: colors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              color: colors.onPrimary,
                              size: 32,
                            ),
                          )
                        : const SizedBox.shrink(key: ValueKey('qr-scanning')),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CornerBracketsPainter extends CustomPainter {
  _CornerBracketsPainter({required this.color});

  final Color color;

  static const double _arm = 32;
  static const double _stroke = 4;
  static const double _radius = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;

    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(0, _arm)
        ..lineTo(0, _radius)
        ..quadraticBezierTo(0, 0, _radius, 0)
        ..lineTo(_arm, 0),
      paint,
    );

    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - _arm, 0)
        ..lineTo(size.width - _radius, 0)
        ..quadraticBezierTo(size.width, 0, size.width, _radius)
        ..lineTo(size.width, _arm),
      paint,
    );

    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(0, size.height - _arm)
        ..lineTo(0, size.height - _radius)
        ..quadraticBezierTo(0, size.height, _radius, size.height)
        ..lineTo(_arm, size.height),
      paint,
    );

    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - _arm, size.height)
        ..lineTo(size.width - _radius, size.height)
        ..quadraticBezierTo(
          size.width,
          size.height,
          size.width,
          size.height - _radius,
        )
        ..lineTo(size.width, size.height - _arm),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CornerBracketsPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
