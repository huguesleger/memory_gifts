import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SetupProgressBar extends StatelessWidget {
  const SetupProgressBar({super.key, required this.step, required this.total});

  final int step;
  final int total;

  @override
  Widget build(BuildContext context) => Row(
    children: List.generate(
      total,
      (index) => Expanded(
        child: Container(
          height: 6,
          margin: EdgeInsets.only(left: index == 0 ? 0 : AppSpacing.s),
          decoration: BoxDecoration(
            color: index < step ? AppColors.violet600 : AppColors.violet100,
            borderRadius: AppRadius.pillBorder,
          ),
        ),
      ),
    ),
  );
}
