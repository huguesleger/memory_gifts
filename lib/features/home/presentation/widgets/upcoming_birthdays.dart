import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/upcoming_birthday_card.dart';

class UpcomingBirthdays extends StatelessWidget {
  const UpcomingBirthdays({super.key, required this.upcoming});

  final List<UpcomingBirthday> upcoming;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: AppSpacing.paddingHorizontal,
        child: Text(t.home.upcoming, style: AppTypo.sectionTitle),
      ),
      const SizedBox(height: AppSpacing.m - 4),
      upcoming.isEmpty
          ? Padding(
              padding: AppSpacing.paddingHorizontal,
              child: Text(t.home.noBirthdays, style: AppTypo.body),
            )
          : SizedBox(
              height: 184,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: AppSpacing.paddingHorizontal,
                itemCount: upcoming.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.m - 4),
                itemBuilder: (_, index) => UpcomingBirthdayCard(
                  birthday: upcoming[index],
                  colors:
                      PersonAvatar.palette[index % PersonAvatar.palette.length],
                ),
              ),
            ),
    ],
  );
}
