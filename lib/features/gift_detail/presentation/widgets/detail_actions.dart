import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/cubit/gift_detail_cubit.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';

class DetailActions extends StatelessWidget {
  const DetailActions({
    super.key,
    required this.status,
    required this.isPending,
    required this.isLocked,
  });

  final DetailStatus status;
  final bool isPending;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftDetailCubit>();
    Option<VoidCallback> enabled(VoidCallback action) =>
        isPending || isLocked ? const None() : Some(action);
    final buttons = switch (status) {
      DetailAvailable() => [
        AppButton.primary(
          label: t.giftDetail.take,
          isLoading: isPending,
          onPressed: enabled(cubit.reserve),
        ),
      ],
      DetailReservedByMe() => [
        AppButton.primary(
          label: t.giftDetail.bought,
          icon: const Some(Icon(LucideIcons.check, size: 22)),
          isLoading: isPending,
          onPressed: enabled(cubit.markBought),
        ),
        AppButton.tonal(
          label: t.giftDetail.release,
          onPressed: enabled(cubit.release),
        ),
      ],
      DetailBoughtByMe() => [
        AppButton.primary(
          label: t.giftDetail.offered,
          isLoading: isPending,
          onPressed: enabled(cubit.markGiven),
        ),
        AppButton.tonal(
          label: t.giftDetail.cancelPurchase,
          onPressed: enabled(cubit.cancelPurchase),
        ),
      ],
      DetailReservedBy() ||
      DetailBoughtBy() ||
      DetailGiven() ||
      DetailHidden() => const <Widget>[],
    };
    return buttons.isEmpty
        ? const SizedBox.shrink()
        : SafeArea(
            minimum: const EdgeInsets.fromLTRB(
              20,
              AppSpacing.s,
              20,
              AppSpacing.m,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (index, button) in buttons.indexed) ...[
                  if (index > 0) const SizedBox(height: AppSpacing.m - 4),
                  button,
                ],
              ],
            ),
          );
  }
}
