import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/widgets/stat_card.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class HomeStats extends StatelessWidget {
  const HomeStats({
    super.key,
    required this.reservationCount,
    required this.wishCount,
  });

  final int reservationCount;
  final int wishCount;

  @override
  Widget build(BuildContext context) {
    final shell = context.read<ShellCubit>();
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: LucideIcons.gift,
            iconColor: AppColors.apricotDark,
            iconBackground: AppColors.apricotLight,
            count: reservationCount,
            label: reservationCount > 1
                ? t.home.reservationsMany
                : t.home.reservationsOne,
            onTap: () => shell.select(const ReservationsTab()),
          ),
        ),
        const SizedBox(width: AppSpacing.m - 4),
        Expanded(
          child: StatCard(
            icon: LucideIcons.heart,
            iconColor: AppColors.violet600,
            iconBackground: AppColors.violet100,
            count: wishCount,
            label: wishCount > 1 ? t.home.wishesMany : t.home.wishesOne,
            onTap: () => shell.select(const WishesTab()),
          ),
        ),
      ],
    );
  }
}
