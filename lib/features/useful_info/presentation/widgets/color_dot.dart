import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class ColorDot extends StatelessWidget {
  const ColorDot({super.key, required this.color, this.size = 24});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.ink.withValues(alpha: 0.08)),
    ),
  );
}
