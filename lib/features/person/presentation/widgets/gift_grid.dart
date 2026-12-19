import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_state.dart';
import 'package:memory_gifts/features/person/presentation/model/gift_filter.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_card.dart';

class GiftGrid extends StatelessWidget {
  const GiftGrid({super.key, required this.state});

  final PersonLoaded state;

  String get _emptyMessage => state.overview.isMe
      ? t.person.emptyMine
      : switch (state.filter) {
          AvailableFilter() => t.person.emptyAvailable,
          ReservedFilter() => t.person.emptyReserved,
          BoughtFilter() => t.person.emptyBought,
        };

  @override
  Widget build(BuildContext context) {
    final gifts = state.visibleGifts;
    return SliverPadding(
      padding: AppSpacing.paddingHorizontal,
      sliver: gifts.isEmpty
          ? SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.l),
                child: Text(
                  _emptyMessage,
                  style: AppTypo.body.copyWith(fontSize: 15),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.m - 2,
                crossAxisSpacing: AppSpacing.m - 2,
                mainAxisExtent: state.overview.isMe ? 222 : 296,
              ),
              itemCount: gifts.length,
              itemBuilder: (_, index) => GiftCard(
                item: gifts[index],
                index: index,
                isMe: state.overview.isMe,
                isPending: state.pendingIds.contains(gifts[index].gift.id),
              ),
            ),
    );
  }
}
