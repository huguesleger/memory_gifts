import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/header_profile.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/open_my_profile.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/useful_info_progress_card.dart';
import 'package:memory_gifts/features/home/presentation/widgets/notification_bell.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class FamilyHeader extends StatelessWidget {
  const FamilyHeader({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    void edit() => openMyProfile(context, user: user);
    return ColoredBox(
      color: AppColors.violet600,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          MediaQuery.paddingOf(context).top + AppSpacing.l,
          20,
          AppSpacing.xl + AppRadius.hero,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    t.family.title,
                    style: AppTypo.displayTitle.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
                NotificationBell(user: user, isOnColor: true),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            HeaderProfile(user: user, onEdit: edit),
            const SizedBox(height: AppSpacing.l),
            UsefulInfoProgressCard(info: user.usefulInfo, onComplete: edit),
          ],
        ),
      ),
    );
  }
}
