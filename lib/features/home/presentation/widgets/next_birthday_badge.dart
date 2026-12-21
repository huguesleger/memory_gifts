import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/days_chip.dart';

class NextBirthdayBadge extends StatelessWidget {
  const NextBirthdayBadge({super.key, required this.birthday});

  final UpcomingBirthday birthday;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.s + 2,
    children: [
      Container(
        padding: const EdgeInsets.all(2),
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
        ),
        child: PersonAvatar(
          initial: birthday.person.initial,
          photoUrl: birthday.person.photoUrl,
          size: 38,
          background: AppColors.pinkLight,
          foreground: AppColors.pinkDark,
        ),
      ),
      Flexible(
        child: DaysChip(
          label: birthday.person.birthday.match(
            () => daysLeftLabel(birthday.daysLeft),
            (date) => t.home.heroDate(
              when: daysLeftLabel(birthday.daysLeft),
              date: birthdayDateLabel(date),
            ),
          ),
          background: AppColors.apricot,
          foreground: AppColors.ink,
        ),
      ),
    ],
  );
}
