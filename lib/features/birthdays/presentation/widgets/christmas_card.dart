import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/entry_trailing.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';

class ChristmasCard extends StatelessWidget {
  const ChristmasCard({super.key, required this.entry});

  final ChristmasEntry entry;

  @override
  Widget build(BuildContext context) => Material(
    color: Color.alphaBlend(
      AppColors.mint.withValues(alpha: 0.4),
      AppColors.white,
    ),
    shape: RoundedRectangleBorder(borderRadius: AppRadius.cardBorder),
    clipBehavior: Clip.antiAlias,
    child: MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.mint,
                borderRadius: AppRadius.fieldBorder,
              ),
              child: const Icon(
                LucideIcons.treePine,
                size: 22,
                color: AppColors.mintDark,
              ),
            ),
            const SizedBox(width: AppSpacing.m - 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.birthdays.christmas,
                    style: AppTypo.itemTitle.copyWith(fontSize: 17),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    entryDate(entry.date),
                    style: AppTypo.body.copyWith(fontSize: 14.5),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    availableIdeasLabel(entry.available),
                    style: AppTypo.body.copyWith(
                      fontSize: 14,
                      color: AppColors.ink2.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            EntryTrailing(daysLeft: entry.daysLeft, showChevron: false),
          ],
        ),
      ),
    ),
  );
}
