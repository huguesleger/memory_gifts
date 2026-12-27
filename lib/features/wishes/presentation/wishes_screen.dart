import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';
import 'package:memory_gifts/features/wishes/presentation/cubit/wishes_state.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wish_filters.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wish_grid.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wishes_empty.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wishes_header.dart';

class WishesScreen extends StatelessWidget {
  const WishesScreen({
    super.key,
    required this.state,
    required this.uid,
    this.isLoading = false,
  });

  static const double _bottomBarSpace = 120;

  final WishesLoaded state;
  final String uid;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    void add() => openGiftForm(context, recipientId: Some(uid));
    final isEmpty = state.wishes.isEmpty;
    final visible = state.visible;
    return ColoredBox(
      color: AppColors.violet50,
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            0,
            AppSpacing.xl,
            0,
            _bottomBarSpace,
          ),
          children: [
            Padding(
              padding: AppSpacing.paddingHorizontal,
              child: WishesHeader(showSubtitle: !isEmpty, onAdd: add),
            ),
            if (isEmpty) ...[
              const SizedBox(height: AppSpacing.xl),
              WishesEmpty(onAdd: add),
            ] else ...[
              const SizedBox(height: AppSpacing.l),
              if (state.showFilters) ...[
                AppSkeletonizer(
                  enabled: isLoading,
                  child: WishFilters(
                    selected: state.filter,
                    wishes: state.wishes,
                  ),
                ),
                const SizedBox(height: AppSpacing.l - 4),
              ],
              AppSkeletonizer(
                enabled: isLoading,
                child: WishGrid(wishes: visible),
              ),
              if (visible.isEmpty)
                Padding(
                  padding: AppSpacing.paddingAll,
                  child: Text(
                    t.wishes.filteredEmpty,
                    textAlign: TextAlign.center,
                    style: AppTypo.body,
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
