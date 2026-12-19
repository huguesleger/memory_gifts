import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/days_chip.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class UpcomingBirthdayCard extends StatelessWidget {
  const UpcomingBirthdayCard({
    super.key,
    required this.birthday,
    required this.user,
    required this.isNext,
    required this.colors,
  });

  final UpcomingBirthday birthday;
  final AppUser user;
  final bool isNext;
  final (Color, Color) colors;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 156,
    child: Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardBorder,
        side: BorderSide(
          color: isNext ? AppColors.violet600 : AppColors.violet100,
          width: isNext ? 2 : 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: AppRadius.cardBorder,
        onTap: () => pushPage(
          context,
          PersonPageRoute(person: birthday.person, user: user),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.m - 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PersonAvatar(
                initial: birthday.person.initial,
                photoUrl: birthday.person.photoUrl,
                background: colors.$1,
                foreground: colors.$2,
              ),
              const SizedBox(height: AppSpacing.m - 4),
              Text(
                birthday.isMe ? t.home.me : birthday.person.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypo.itemTitle.copyWith(fontSize: 17),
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
              const SizedBox(height: AppSpacing.s + 2),
              DaysChip(
                label: daysLeftLabel(birthday.daysLeft),
                background: isNext
                    ? AppColors.apricotLight
                    : AppColors.violet100,
                foreground: isNext
                    ? AppColors.apricotDark
                    : AppColors.violet700,
              ),
              ...birthday.availableIdeas.match(
                () => const <Widget>[],
                (count) => [
                  const SizedBox(height: AppSpacing.s + 2),
                  Text(
                    shortIdeasLabel(count),
                    style: AppTypo.body.copyWith(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
