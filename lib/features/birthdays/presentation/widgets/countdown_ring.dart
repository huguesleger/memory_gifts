import 'dart:math';

import 'package:flutter/material.dart';

class CountdownRing extends StatelessWidget {
  const CountdownRing({
    super.key,
    required this.progress,
    required this.color,
    required this.track,
    required this.child,
    this.size = 76,
  });

  final double progress;
  final Color color;
  final Color track;
  final Widget child;
  final double size;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _RingPainter(progress: progress, color: color, track: track),
    child: SizedBox.square(
      dimension: size,
      child: Padding(padding: const EdgeInsets.all(8), child: child),
    ),
  );
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.color,
    required this.track,
  });

  static const double _stroke = 5;

  final double progress;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(_stroke / 2);
    Paint stroke(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawArc(rect, 0, 2 * pi, false, stroke(track))
      ..drawArc(rect, -pi / 2, 2 * pi * progress, false, stroke(color));
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color || old.track != track;
}
