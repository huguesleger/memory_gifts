import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_state.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/widgets/calendar_day.dart';

class CalendarGrid extends StatelessWidget {
  const CalendarGrid({super.key});

  static const int _weekLength = 7;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<BirthdayPickerCubit, BirthdayPickerState>(
        builder: (context, state) => GridView.count(
          crossAxisCount: _weekLength,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.1,
          children: [
            ...t.profileSetup.weekdays.map(_weekday),
            ..._days(state.visibleMonth).map(
              (day) => day.match(
                () => const SizedBox.shrink(),
                (day) => CalendarDay(
                  day: day,
                  isSelected: state.isSelected(day),
                  isSelectable: state.isSelectable(day),
                  onSelected: context.read<BirthdayPickerCubit>().selectDay,
                ),
              ),
            ),
          ],
        ),
      );

  Widget _weekday(String label) => Center(
    child: Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.ink2.withValues(alpha: 0.6),
      ),
    ),
  );

  List<Option<DateTime>> _days(DateTime month) => [
    ...List.filled(DateTime(month.year, month.month).weekday - 1, const None()),
    ...List.generate(
      DateTime(month.year, month.month + 1, 0).day,
      (index) => Some(DateTime(month.year, month.month, index + 1)),
    ),
  ];
}
