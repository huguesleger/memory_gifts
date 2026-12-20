import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/birthdays/presentation/birthdays_page_route.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/upcoming_birthday_card.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class UpcomingBirthdays extends StatelessWidget {
  const UpcomingBirthdays({
    super.key,
    required this.upcoming,
    required this.user,
    this.isLoading = false,
  });

  final List<UpcomingBirthday> upcoming;
  final AppUser user;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: AppSpacing.paddingHorizontal,
        child: Row(
          children: [
            Expanded(
              child: Text(
                t.home.upcoming,
                style: AppTypo.sectionTitle.copyWith(fontSize: 22),
              ),
            ),
            TextButton(
              onPressed: () =>
                  pushPage(context, BirthdaysPageRoute(user: user)),
              child: Text(
                t.home.seeAll,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.violet600,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.s),
      upcoming.isEmpty
          ? Padding(
              padding: AppSpacing.paddingHorizontal,
              child: Text(t.home.noBirthdays, style: AppTypo.body),
            )
          : AppSkeletonizer(
              enabled: isLoading,
              child: SizedBox(
                height: 214,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: AppSpacing.paddingHorizontal,
                  itemCount: upcoming.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppSpacing.m - 2),
                  itemBuilder: (_, index) => UpcomingBirthdayCard(
                    birthday: upcoming[index],
                    user: user,
                    isNext: index == 0,
                    colors: PersonAvatar
                        .palette[index % PersonAvatar.palette.length],
                  ),
                ),
              ),
            ),
    ],
  );
}
