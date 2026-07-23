import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Animated gold corner brackets and scan line for the 250×250 window.
class QrScanFrame extends StatefulWidget {
  const QrScanFrame({
    super.key,
    this.size = 250,
  });

  final double size;

  @override
  State<QrScanFrame> createState() => _QrScanFrameState();
}

class _QrScanFrameState extends State<QrScanFrame>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _scanLineController;
  late final Animation<double> _pulseOpacity;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseOpacity = Tween<double>(begin: 1, end: 0.6).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _scanLineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();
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

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: Listenable.merge([_pulseController, _scanLineController]),
        builder: (context, _) {
          final lineY = _scanLineController.value * widget.size;
          final lineOpacity = 1 - (2 * (_scanLineController.value - 0.5).abs());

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
              Positioned(
                top: lineY,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: lineOpacity.clamp(0.2, 1),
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
                          color: colors.primary.withValues(alpha: 0.7),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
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
