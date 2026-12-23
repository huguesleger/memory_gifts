import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class GivenConfetti extends StatelessWidget {
  const GivenConfetti({super.key});

  static const List<(Alignment, Color, double)> _pieces = [
    (Alignment(0.02, -0.9), AppColors.apricotLight, -0.6),
    (Alignment(-0.6, -0.82), AppColors.pink, -0.5),
    (Alignment(0.65, -0.78), AppColors.violet300, 0.8),
    (Alignment(-0.84, -0.7), AppColors.apricot, 0.3),
    (Alignment(0.82, -0.56), AppColors.apricot, -0.2),
    (Alignment(0.74, -0.27), AppColors.apricotLight, 0.1),
    (Alignment(-0.9, -0.36), AppColors.pink, 1.1),
  ];

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      for (final (alignment, color, angle) in _pieces)
        Align(
          alignment: alignment,
          child: Transform.rotate(
            angle: angle * math.pi / 2,
            child: Container(
              width: 9,
              height: 18,
              decoration: BoxDecoration(
                color: color,
                borderRadius: AppRadius.chipBorder,
              ),
            ),
          ),
        ),
    ],
  );
}
