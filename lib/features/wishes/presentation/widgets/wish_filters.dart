import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/filter/filter_pill.dart';
import 'package:memory_gifts/features/wishes/presentation/cubit/wishes_cubit.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_filter.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_texts.dart';

class WishFilters extends StatelessWidget {
  const WishFilters({super.key, required this.selected, required this.total});

  static const List<WishFilter> _filters = [
    AllWishes(),
    BirthdayWishes(),
    ChristmasWishes(),
    OtherWishes(),
  ];

  final WishFilter selected;
  final int total;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WishesCubit>();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.paddingHorizontal,
      child: Row(
        children: [
          for (final (index, filter) in _filters.indexed) ...[
            if (index > 0) const SizedBox(width: AppSpacing.s),
            FilterPill(
              label: filterLabel(filter, total),
              isSelected: filter.runtimeType == selected.runtimeType,
              onTap: () => cubit.select(filter),
            ),
          ],
        ],
      ),
    );
  }
}
