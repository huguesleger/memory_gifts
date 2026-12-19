import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/days_chip.dart';

class EntryTrailing extends StatelessWidget {
  const EntryTrailing({
    super.key,
    required this.daysLeft,
    this.showChevron = true,
  });

  static const int _soonDays = 30;

  final int daysLeft;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final soon = daysLeft <= _soonDays;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        DaysChip(
          label: daysLeftLabel(daysLeft),
          background: soon ? AppColors.apricot : AppColors.violet100,
          foreground: soon ? AppColors.ink : AppColors.violet700,
        ),
        if (showChevron) ...[
          const SizedBox(height: AppSpacing.s),
          const Icon(LucideIcons.chevronRight, color: AppColors.violet300),
        ],
      ],
    );
  }
}
