import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_tile_frame.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/tile_chip.dart';

class ChristmasTile extends StatelessWidget {
  const ChristmasTile({super.key, required this.entry, required this.today});

  final ChristmasEntry entry;
  final DateTime today;

  @override
  Widget build(BuildContext context) => BirthdayTileFrame(
    entry: entry,
    accent: isSoon(entry) ? AppColors.mintDark : AppColors.violet600,
    track: isSoon(entry) ? AppColors.mint : AppColors.violet100,
    onTap: const None(),
    avatar: const CircleAvatar(
      backgroundColor: AppColors.white,
      child: Icon(LucideIcons.treePine, size: 28, color: AppColors.mintDark),
    ),
    details: [
      Text(
        t.birthdays.christmas,
        style: AppTypo.sectionTitle.copyWith(fontSize: 20),
      ),
      Text(
        entryDate(entry.date, today),
        style: AppTypo.body.copyWith(fontSize: 15),
      ),
      const SizedBox(height: AppSpacing.m - 4),
      TileChip(
        label: coveredLabel(entry),
        background: AppColors.apricotLight,
        foreground: AppColors.apricotDark,
      ),
    ],
  );
}
