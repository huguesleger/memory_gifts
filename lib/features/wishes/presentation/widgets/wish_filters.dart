import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/wishes/presentation/cubit/wishes_cubit.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_filter.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_texts.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wish_filter_chip.dart';

class WishFilters extends StatelessWidget {
  const WishFilters({super.key, required this.selected, required this.wishes});

  static const List<WishFilter> _filters = [
    AllWishes(),
    ChristmasWishes(),
    BirthdayWishes(),
    OtherWishes(),
  ];

  final WishFilter selected;
  final List<Gift> wishes;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WishesCubit>();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.paddingHorizontal,
      child: Row(
        spacing: AppSpacing.s + 2,
        children: [
          for (final filter in _filters)
            WishFilterChip(
              label: filterLabel(filter),
              count: wishes.where(filter.accepts).length,
              isSelected: filter.runtimeType == selected.runtimeType,
              onTap: () => cubit.select(filter),
            ),
        ],
      ),
    );
  }
}
