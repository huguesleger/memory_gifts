import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/next_birthday_badge.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class NextBirthdayTexts extends StatelessWidget {
  const NextBirthdayTexts({
    super.key,
    required this.birthday,
    required this.user,
  });

  static const int _soonDays = 1;
  static const double _textWidth = 0.6;
  static const double _subtitleWidth = 0.72;

  final UpcomingBirthday birthday;
  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final name = birthday.person.displayName;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NextBirthdayBadge(birthday: birthday),
        const SizedBox(height: AppSpacing.m),
        FractionallySizedBox(
          widthFactor: _textWidth,
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                birthday.daysLeft <= _soonDays
                    ? t.home.heroNow(name: name)
                    : t.home.birthdayOf(name: name),
                style: GoogleFonts.outfit(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                  height: 1.15,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        FractionallySizedBox(
          widthFactor: _subtitleWidth,
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                birthday.myReservation.match(
                  () => availableIdeasLabel(birthday.availableIdeas),
                  (reservation) => switch (reservation.status) {
                    ToBuy() => t.home.reservedToBuy,
                    Bought() => t.home.reservedToWrap,
                  },
                ),
                style: GoogleFonts.inter(
                  fontSize: 15,
                  height: 1.35,
                  color: AppColors.white.withValues(alpha: 0.82),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.l - 4),
        AppButton.light(
          label: t.home.seeList,
          isExpanded: false,
          onPressed: Some(
            () => pushPage(
              context,
              PersonPageRoute(person: birthday.person, user: user),
            ),
          ),
        ),
      ],
    );
  }
}
