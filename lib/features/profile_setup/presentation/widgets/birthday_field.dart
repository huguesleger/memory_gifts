import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/birthday_picker_sheet.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';

class BirthdayField extends StatelessWidget {
  const BirthdayField({super.key, required this.birthday});

  static final DateFormat _format = DateFormat('dd / MM / yyyy');

  final Option<DateTime> birthday;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        t.profileSetup.birthday,
        style: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
      const SizedBox(height: AppSpacing.s + 2),
      InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: () => _pick(context),
        child: InputDecorator(
          decoration: const InputDecoration(
            suffixIcon: Icon(
              LucideIcons.calendarDays,
              color: AppColors.violet600,
            ),
          ),
          child: Text(
            birthday.match(() => t.profileSetup.birthdayHint, _format.format),
            style: GoogleFonts.inter(
              fontSize: 16,
              color: birthday.isSome()
                  ? AppColors.ink
                  : AppColors.ink2.withValues(alpha: 0.75),
            ),
          ),
        ),
      ),
    ],
  );

  Future<void> _pick(BuildContext context) {
    final cubit = context.read<ProfileSetupCubit>();
    return showBirthdayPicker(
      context,
      initial: birthday,
    ).then((picked) => picked.map(cubit.updateBirthday));
  }
}
