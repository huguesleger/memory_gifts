import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/features/gift_detail/presentation/cubit/gift_detail_cubit.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';

List<Widget> statusActions(
  BuildContext context, {
  required DetailStatus status,
  required bool isPending,
  required bool isLocked,
}) {
  final cubit = context.read<GiftDetailCubit>();
  Option<VoidCallback> enabled(VoidCallback action) =>
      isPending || isLocked ? const None() : Some(action);
  return switch (status) {
    DetailAvailable() => [
      AppButton.primary(
        label: t.giftDetail.take,
        icon: const Some(Icon(LucideIcons.hand, size: 22)),
        isLoading: isPending,
        onPressed: enabled(cubit.reserve),
      ),
    ],
    DetailReservedByMe() => [
      AppButton.primary(
        label: t.giftDetail.bought,
        icon: const Some(Icon(LucideIcons.shoppingCart, size: 22)),
        isLoading: isPending,
        onPressed: enabled(cubit.markBought),
      ),
      AppButton.ghost(
        label: t.giftDetail.release,
        onPressed: enabled(cubit.release),
      ),
    ],
    DetailBoughtByMe() => [
      AppButton.primary(
        label: t.giftDetail.offered,
        icon: const Some(Icon(LucideIcons.gift, size: 22)),
        isLoading: isPending,
        onPressed: enabled(cubit.markGiven),
      ),
      AppButton.ghost(
        label: t.giftDetail.cancelPurchase,
        onPressed: enabled(cubit.cancelPurchase),
      ),
    ],
    DetailReservedBy() ||
    DetailBoughtBy() ||
    DetailGiven() ||
    DetailHidden() => const <Widget>[],
  };
}
