import 'package:flutter/material.dart';

class HaloInputBorder extends OutlineInputBorder {
  const HaloInputBorder({
    super.borderSide,
    super.borderRadius,
    required this.haloColor,
    this.haloWidth = 4,
  });

  final Color haloColor;
  final double haloWidth;

  @override
  HaloInputBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
    double? gapPadding,
  }) => HaloInputBorder(
    borderSide: borderSide ?? this.borderSide,
    borderRadius: borderRadius ?? this.borderRadius,
    haloColor: haloColor,
    haloWidth: haloWidth,
  );

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {
    canvas.drawRRect(
      borderRadius
          .resolve(textDirection)
          .toRRect(rect)
          .inflate(borderSide.width / 2 + haloWidth / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = haloWidth
        ..color = haloColor,
    );
    super.paint(
      canvas,
      rect,
      gapStart: gapStart,
      gapExtent: gapExtent,
      gapPercentage: gapPercentage,
      textDirection: textDirection,
    );
  }
}
