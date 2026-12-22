import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// CustomPainter dùng chung để vẽ các đường cong nét đứt trang trí nền.
class DashedCurveBackgroundPainter extends CustomPainter {
  const DashedCurveBackgroundPainter({
    this.showTopDot = true,
    this.showBottomCurve = true,
    this.showBottomDot = true,
  });

  final bool showTopDot;
  final bool showBottomCurve;
  final bool showBottomDot;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = AppColors.splashLine
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final topPath = Path()
      ..moveTo(0, size.height * 0.21)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 0.19,
        size.width * 0.52,
        size.height * 0.24,
      )
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.29,
        size.width,
        size.height * 0.17,
      );
    _drawDashedPath(canvas, topPath, linePaint);

    if (showTopDot) {
      canvas.drawCircle(
        Offset(size.width * 0.19, size.height * 0.205),
        4.5,
        Paint()..color = AppColors.splashDotPeach,
      );
    }

    if (showBottomCurve) {
      final bottomPath = Path()
        ..moveTo(0, size.height * 0.72)
        ..quadraticBezierTo(
          size.width * 0.35,
          size.height * 0.70,
          size.width * 0.65,
          size.height * 0.74,
        )
        ..quadraticBezierTo(
          size.width * 0.85,
          size.height * 0.76,
          size.width,
          size.height * 0.66,
        );
      _drawDashedPath(canvas, bottomPath, linePaint);

      if (showBottomDot) {
        canvas.drawCircle(
          Offset(size.width * 0.82, size.height * 0.735),
          4.5,
          Paint()..color = AppColors.splashDotMint,
        );
      }
    }
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    const dashWidth = 6.0;
    const dashSpace = 6.0;
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        canvas.drawPath(
          metric.extractPath(distance, next.clamp(0, metric.length)),
          paint,
        );
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant DashedCurveBackgroundPainter oldDelegate) =>
      oldDelegate.showTopDot != showTopDot ||
      oldDelegate.showBottomCurve != showBottomCurve ||
      oldDelegate.showBottomDot != showBottomDot;
}
