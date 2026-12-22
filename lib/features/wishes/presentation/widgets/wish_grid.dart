import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wish_card.dart';

class WishGrid extends StatelessWidget {
  const WishGrid({super.key, required this.wishes});

  final List<Gift> wishes;

  @override
  Widget build(BuildContext context) => Padding(
    padding: AppSpacing.paddingHorizontal,
    child: Column(
      spacing: AppSpacing.m - 2,
      children: [
        for (var index = 0; index < wishes.length; index += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.m - 2,
              children: [
                Expanded(
                  child: WishCard(gift: wishes[index], index: index),
                ),
                Expanded(
                  child: index + 1 < wishes.length
                      ? WishCard(gift: wishes[index + 1], index: index + 1)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
