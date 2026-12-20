import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/add_wish_card.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wish_card.dart';

class WishGrid extends StatelessWidget {
  const WishGrid({super.key, required this.wishes, required this.onAdd});

  final List<Gift> wishes;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    padding: AppSpacing.paddingHorizontal,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: AppSpacing.m - 2,
      crossAxisSpacing: AppSpacing.m - 2,
      mainAxisExtent: 236,
    ),
    itemCount: wishes.length + 1,
    itemBuilder: (_, index) => index == 0
        ? Skeleton.keep(child: AddWishCard(onTap: onAdd))
        : WishCard(gift: wishes[index - 1], index: index - 1),
  );
}
