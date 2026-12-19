import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_state.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/widgets/month_arrow.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/widgets/period_chip.dart';

class MonthNavigator extends StatelessWidget {
  const MonthNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BirthdayPickerCubit>();
    return BlocBuilder<BirthdayPickerCubit, BirthdayPickerState>(
      builder: (context, state) => Row(
        children: [
          MonthArrow(
            icon: LucideIcons.chevronLeft,
            tooltip: t.profileSetup.previousMonth,
            onPressed: state.canGoPrevious
                ? Some(cubit.previousMonth)
                : const None(),
          ),
          const Spacer(),
          PeriodChip(
            label: t.profileSetup.months[state.visibleMonth.month - 1],
            value: state.visibleMonth.month,
            options: t.profileSetup.months
                .mapWithIndex((name, index) => (index + 1, name))
                .toList(),
            onSelected: cubit.selectMonth,
          ),
          const SizedBox(width: AppSpacing.s),
          PeriodChip(
            label: '${state.visibleMonth.year}',
            value: state.visibleMonth.year,
            options: state.years.map((year) => (year, '$year')).toList(),
            onSelected: cubit.selectYear,
          ),
          const Spacer(),
          MonthArrow(
            icon: LucideIcons.chevronRight,
            tooltip: t.profileSetup.nextMonth,
            onPressed: state.canGoNext ? Some(cubit.nextMonth) : const None(),
          ),
        ],
      ),
    );
  }
}
