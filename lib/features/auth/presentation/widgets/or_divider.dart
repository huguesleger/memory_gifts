import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.l),
    child: Row(
      children: [
        const Expanded(child: Divider(color: AppColors.violet100)),
        Padding(
          padding: AppSpacing.paddingHorizontal,
          child: Text(t.auth.or, style: AppTypo.body),
        ),
        const Expanded(child: Divider(color: AppColors.violet100)),
      ],
    ),
  );
}
