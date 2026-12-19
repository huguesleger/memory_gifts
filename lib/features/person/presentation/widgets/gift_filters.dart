import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_cubit.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_state.dart';
import 'package:memory_gifts/features/person/presentation/model/gift_filter.dart';
import 'package:memory_gifts/features/person/presentation/widgets/filter_pill.dart';
import 'package:memory_gifts/features/person/presentation/widgets/occasion_filter.dart';

class GiftFilters extends StatelessWidget {
  const GiftFilters({super.key, required this.state});

  final PersonLoaded state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PersonCubit>();
    FilterPill pill(GiftFilter filter, String label) => FilterPill(
      label: state.countFor(filter) == 0
          ? label
          : '$label · ${state.countFor(filter)}',
      isSelected: filter.runtimeType == state.filter.runtimeType,
      onTap: () => cubit.selectFilter(filter),
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          pill(const AvailableFilter(), t.person.available),
          const SizedBox(width: AppSpacing.s),
          pill(const ReservedFilter(), t.person.reserved),
          const SizedBox(width: AppSpacing.s),
          pill(const BoughtFilter(), t.person.bought),
          const SizedBox(width: AppSpacing.s),
          OccasionFilter(selected: state.occasion),
        ],
      ),
    );
  }
}
