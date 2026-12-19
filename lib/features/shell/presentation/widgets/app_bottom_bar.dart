import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';
import 'package:memory_gifts/features/shell/presentation/widgets/add_idea_button.dart';
import 'package:memory_gifts/features/shell/presentation/widgets/bottom_bar_tab.dart';

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({super.key, required this.tab});

  final AppTab tab;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ShellCubit>();
    BottomBarTab item(AppTab target, IconData icon, String label) =>
        BottomBarTab(
          icon: icon,
          label: label,
          isSelected: target.runtimeType == tab.runtimeType,
          onTap: () => cubit.select(target),
        );
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(
        AppSpacing.m,
        0,
        AppSpacing.m,
        AppSpacing.m - 4,
      ),
      child: Container(
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.heroBorder,
          border: Border.all(color: AppColors.violet100),
          boxShadow: [
            BoxShadow(
              color: AppColors.violet600.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            item(const HomeTab(), Icons.home_outlined, t.shell.home),
            item(
              const ReservationsTab(),
              Icons.shopping_cart_outlined,
              t.shell.reservations,
            ),
            const AddIdeaButton(),
            item(
              const WishesTab(),
              Icons.favorite_border_rounded,
              t.shell.wishes,
            ),
            item(
              const GroupsTab(),
              Icons.people_outline_rounded,
              t.shell.groups,
            ),
          ],
        ),
      ),
    );
  }
}
