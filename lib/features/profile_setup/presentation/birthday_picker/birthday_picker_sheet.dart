import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/widgets/birthday_picker_actions.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/widgets/calendar_grid.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/widgets/month_navigator.dart';

Future<Option<DateTime>> showBirthdayPicker(
  BuildContext context, {
  required Option<DateTime> initial,
}) => showModalBottomSheet<DateTime>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: AppColors.white,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.hero)),
  ),
  builder: (_) => BlocProvider(
    create: (_) => BirthdayPickerCubit(initial: initial, today: DateTime.now()),
    child: const BirthdayPickerSheet(),
  ),
).then(Option.fromNullable);

class BirthdayPickerSheet extends StatelessWidget {
  const BirthdayPickerSheet({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.m + 2,
        0,
        AppSpacing.m + 2,
        AppSpacing.m,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            child: Text(
              t.profileSetup.birthday,
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          const MonthNavigator(),
          const SizedBox(height: AppSpacing.m),
          const CalendarGrid(),
          const SizedBox(height: AppSpacing.l),
          const BirthdayPickerActions(),
        ],
      ),
    ),
  );
}
