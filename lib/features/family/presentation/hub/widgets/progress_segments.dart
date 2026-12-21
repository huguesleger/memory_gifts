import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class ProgressSegments extends StatelessWidget {
  const ProgressSegments({super.key, required this.filled});

  final List<bool> filled;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.s - 2,
    children: [
      for (final isFilled in filled)
        Expanded(
          child: Container(
            height: 7,
            decoration: BoxDecoration(
              color: isFilled
                  ? AppColors.apricot
                  : AppColors.white.withValues(alpha: 0.25),
              borderRadius: AppRadius.pillBorder,
            ),
          ),
        ),
    ],
  );
}
