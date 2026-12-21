import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/next_birthday_texts.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NextBirthdayCard extends StatelessWidget {
  const NextBirthdayCard({
    super.key,
    required this.birthday,
    required this.user,
  });

  static const String _illustration =
      'assets/illustrations/onboarding_surprise.png';
  static const double _illustrationSize = 200;

  final UpcomingBirthday birthday;
  final AppUser user;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: AppColors.violet600,
      borderRadius: AppRadius.heroBorder,
    ),
    child: Stack(
      children: [
        Positioned(
          right: -AppSpacing.xl,
          bottom: -AppSpacing.m,
          child: Skeleton.keep(
            child: Image.asset(
              _illustration,
              width: _illustrationSize,
              height: _illustrationSize,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.l - 2),
          child: NextBirthdayTexts(birthday: birthday, user: user),
        ),
      ],
    ),
  );
}
