import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/next_birthday_texts.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class NextBirthdayCard extends StatelessWidget {
  const NextBirthdayCard({
    super.key,
    required this.birthday,
    required this.user,
  });

  final UpcomingBirthday birthday;
  final AppUser user;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.l - 2),
    decoration: BoxDecoration(
      color: AppColors.violet600,
      borderRadius: AppRadius.heroBorder,
    ),
    child: NextBirthdayTexts(birthday: birthday, user: user),
  );
}
