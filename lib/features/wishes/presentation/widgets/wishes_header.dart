import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class WishesHeader extends StatelessWidget {
  const WishesHeader({
    super.key,
    required this.showSubtitle,
    required this.onAdd,
  });

  final bool showSubtitle;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              t.wishes.title,
              style: AppTypo.displayTitle.copyWith(fontSize: 32),
            ),
          ),
          if (showSubtitle)
            AppButton.tonal(
              label: t.wishes.add,
              icon: const Some(Icon(LucideIcons.plus, size: 20)),
              isExpanded: false,
              onPressed: Some(onAdd),
            ),
        ],
      ),
      if (showSubtitle) ...[
        const SizedBox(height: AppSpacing.m - 4),
        Row(
          spacing: AppSpacing.s + 2,
          children: [
            const Icon(LucideIcons.lock, size: 18, color: AppColors.ink2),
            Expanded(
              child: Text(
                t.wishes.subtitle,
                style: AppTypo.body.copyWith(fontSize: 15.5),
              ),
            ),
          ],
        ),
      ],
    ],
  );
}
