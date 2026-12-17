import 'dart:math';

import 'package:flutter/material.dart';

class DashedCirclePainter extends CustomPainter {
  const DashedCirclePainter({
    required this.color,
    required this.fill,
    this.strokeWidth = 3,
    this.dashCount = 28,
  });

  final Color color;
  final Color fill;
  final double strokeWidth;
  final int dashCount;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(strokeWidth / 2);
    final sweep = 2 * pi / dashCount;
    final stroke = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(rect.center, arcRect.width / 2, Paint()..color = fill);
    for (var index = 0; index < dashCount; index++) {
      canvas.drawArc(arcRect, index * sweep, sweep * 0.55, false, stroke);
    }
  }

  @override
  bool shouldRepaint(DashedCirclePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.fill != fill;
}
