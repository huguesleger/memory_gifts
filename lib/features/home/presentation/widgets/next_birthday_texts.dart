import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/days_chip.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class NextBirthdayTexts extends StatelessWidget {
  const NextBirthdayTexts({
    super.key,
    required this.birthday,
    required this.user,
  });

  final UpcomingBirthday birthday;
  final AppUser user;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      DaysChip(
        label: daysLeftLabel(birthday.daysLeft),
        background: AppColors.apricot,
        foreground: AppColors.ink,
      ),
      const SizedBox(height: AppSpacing.m - 4),
      Text(
        birthday.isMe
            ? t.home.myBirthday
            : t.home.birthdayOf(name: birthday.person.displayName),
        style: GoogleFonts.outfit(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
          height: 1.15,
        ),
      ),
      const SizedBox(height: AppSpacing.xs + 2),
      Text(
        birthday.availableIdeas.match(
          () => t.home.myBirthdayHint,
          availableIdeasLabel,
        ),
        style: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.white.withValues(alpha: 0.82),
        ),
      ),
      const SizedBox(height: AppSpacing.m + 2),
      AppButton.light(
        label: birthday.isMe ? t.home.seeWishes : t.home.seeIdeas,
        isExpanded: false,
        trailing: const Some(Icon(LucideIcons.arrowRight, size: 20)),
        onPressed: Some(
          () => birthday.isMe
              ? context.read<ShellCubit>().select(const WishesTab())
              : pushPage(
                  context,
                  PersonPageRoute(person: birthday.person, user: user),
                ),
        ),
      ),
    ],
  );
}
