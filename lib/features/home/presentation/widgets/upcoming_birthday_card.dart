import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/upcoming_ideas_chip.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class UpcomingBirthdayCard extends StatelessWidget {
  const UpcomingBirthdayCard({
    super.key,
    required this.birthday,
    required this.user,
    required this.colors,
  });

  final UpcomingBirthday birthday;
  final AppUser user;
  final (Color, Color) colors;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 168,
    child: Material(
      color: colors.$1,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardBorder,
        side: BorderSide(color: colors.$2.withValues(alpha: 0.18), width: 1.5),
      ),
      child: InkWell(
        borderRadius: AppRadius.cardBorder,
        onTap: () => pushPage(
          context,
          PersonPageRoute(person: birthday.person, user: user),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.m + 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PersonAvatar(
                initial: birthday.person.initial,
                photoUrl: birthday.person.photoUrl,
                size: 52,
                background: AppColors.white,
                foreground: colors.$2,
              ),
              const SizedBox(height: AppSpacing.m - 4),
              Text(
                birthday.person.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypo.sectionTitle.copyWith(fontSize: 20),
              ),
              ...birthday.person.birthday.match(
                () => const <Widget>[],
                (date) => [
                  Text(
                    birthdayDateLabel(date),
                    style: AppTypo.body.copyWith(fontSize: 15),
                  ),
                ],
              ),
              Text(
                daysLeftLabel(birthday.daysLeft),
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: colors.$2,
                ),
              ),
              const Spacer(),
              UpcomingIdeasChip(birthday: birthday, color: colors.$2),
            ],
          ),
        ),
      ),
    ),
  );
}
