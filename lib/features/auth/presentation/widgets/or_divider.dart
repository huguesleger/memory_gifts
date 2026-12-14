import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.l),
    child: Row(
      children: [
        const Expanded(child: Divider(color: AppColors.violet100)),
        Padding(
          padding: AppSpacing.paddingHorizontal,
          child: Text(label, style: AppTypo.body.copyWith(fontSize: 14)),
        ),
        const Expanded(child: Divider(color: AppColors.violet100)),
      ],
    ),
  );
}
