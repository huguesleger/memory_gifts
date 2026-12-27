import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';
import 'package:memory_gifts/features/home/presentation/widgets/stat_card.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class HomeStats extends StatelessWidget {
  const HomeStats({
    super.key,
    required this.uid,
    required this.reservationCount,
    required this.toBuyCount,
    required this.wishCount,
  });

  final String uid;
  final int reservationCount;
  final int toBuyCount;
  final int wishCount;

  @override
  Widget build(BuildContext context) {
    final shell = context.read<ShellCubit>();
    final isAllBought = reservationCount > 0 && toBuyCount == 0;
    return Row(
      spacing: AppSpacing.m - 4,
      children: [
        Expanded(
          child: StatCard(
            icon: LucideIcons.shoppingCart,
            iconColor: isAllBought ? AppColors.mintDark : AppColors.apricotDark,
            iconBackground: isAllBought
                ? AppColors.mint
                : AppColors.apricotLight,
            title: switch (reservationCount) {
              0 => t.home.reservationCountNone,
              1 => t.home.reservationCountOne,
              final n => t.home.reservationCountMany(n: n),
            },
            action: reservationCount == 0
                ? t.home.nothingReserved
                : isAllBought
                ? t.home.allBought
                : t.home.toBuy,
            isEmpty: false,
            onTap: () => shell.select(const ReservationsTab()),
          ),
        ),
        Expanded(
          child: StatCard(
            icon: LucideIcons.heart,
            iconColor: AppColors.violet600,
            iconBackground: AppColors.violet100,
            title: switch (wishCount) {
              0 => t.home.wishCountNone,
              1 => t.home.wishCountOne,
              final n => t.home.wishCountMany(n: n),
            },
            action: wishCount == 0 ? t.home.toComplete : t.home.myList,
            isEmpty: wishCount == 0,
            onTap: () => wishCount == 0
                ? openGiftForm(context, recipientId: Some(uid))
                : shell.select(const WishesTab()),
          ),
        ),
      ],
    );
  }
}
