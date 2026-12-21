import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/model/christmas_progress.dart';
import 'package:memory_gifts/features/home/presentation/widgets/highlight_card.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class ChristmasCard extends StatelessWidget {
  const ChristmasCard({super.key, required this.progress});

  final ChristmasProgress progress;

  @override
  Widget build(BuildContext context) => HighlightCard(
    icon: LucideIcons.treePine,
    iconBackground: AppColors.mint,
    iconColor: AppColors.mintDark,
    date: t.home.christmasDate,
    title: switch (progress.daysLeft) {
      0 => t.home.christmasToday,
      1 => t.home.christmasTomorrow,
      final n => t.home.christmasIn(n: n),
    },
    subtitle: progress.covered > 1
        ? t.home.christmasCoveredMany(
            covered: progress.covered,
            total: progress.total,
          )
        : t.home.christmasCoveredOne(
            covered: progress.covered,
            total: progress.total,
          ),
    footer: SizedBox(
      height: 8,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xs + 2,
        children: [
          for (var index = 0; index < progress.total; index++)
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: index < progress.covered
                      ? AppColors.mintDark
                      : AppColors.violet100,
                  borderRadius: AppRadius.pillBorder,
                ),
              ),
            ),
        ],
      ),
    ),
    onTap: () => context.read<ShellCubit>().select(const ReservationsTab()),
  );
}
