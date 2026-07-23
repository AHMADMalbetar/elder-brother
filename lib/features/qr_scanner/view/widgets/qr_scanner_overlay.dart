import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Dimmed mask with a transparent square cutout for the scan window.
class QrScannerOverlay extends StatelessWidget {
  const QrScannerOverlay({
    super.key,
    this.scanWindowSize = 250,
  });

  final double scanWindowSize;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final left = (constraints.maxWidth - scanWindowSize) / 2;
        final top = (constraints.maxHeight - scanWindowSize) / 2;
        final cutout = Rect.fromLTWH(
          left,
          top,
          scanWindowSize,
          scanWindowSize,
        );

        return CustomPaint(
          size: Size(constraints.maxWidth, constraints.maxHeight),
          painter: _OverlayPainter(
            cutout: cutout,
            borderColor: colors.goldBorder30,
          ),
        );
      },
    );
  }
}

class _OverlayPainter extends CustomPainter {
  _OverlayPainter({
    required this.cutout,
    required this.borderColor,
  });

  final Rect cutout;
  final Color borderColor;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRect(Offset.zero & size)
      ..addRRect(
        RRect.fromRectAndRadius(cutout, const Radius.circular(8)),
      )
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(
      path,
      Paint()..color = Colors.black.withValues(alpha: 0.75),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(cutout, const Radius.circular(8)),
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant _OverlayPainter oldDelegate) {
    return oldDelegate.cutout != cutout ||
        oldDelegate.borderColor != borderColor;
  }
}
