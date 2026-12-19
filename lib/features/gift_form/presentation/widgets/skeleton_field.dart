import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SkeletonField extends StatelessWidget {
  const SkeletonField({super.key, this.barWidthFactor = 0.66});

  final double barWidthFactor;

  @override
  Widget build(BuildContext context) => Container(
    height: 58,
    padding: const EdgeInsets.symmetric(horizontal: 18),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: AppRadius.fieldBorder,
      border: Border.all(color: AppColors.violet100, width: 1.5),
    ),
    alignment: Alignment.centerLeft,
    child: FractionallySizedBox(
      widthFactor: barWidthFactor,
      child: Container(
        height: 20,
        decoration: BoxDecoration(
          borderRadius: AppRadius.chipBorder,
          gradient: const LinearGradient(
            colors: [AppColors.violet100, AppColors.violet50],
          ),
        ),
      ),
    ),
  );
}
