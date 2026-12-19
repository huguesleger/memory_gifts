import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/widgets/notification_benefit_tile.dart';

class NotificationBenefits extends StatelessWidget {
  const NotificationBenefits({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      NotificationBenefitTile(
        icon: LucideIcons.cake,
        iconColor: AppColors.pinkDark,
        iconBackground: AppColors.pinkLight,
        title: t.notificationsSetup.birthdayTitle,
        body: t.notificationsSetup.birthdayBody,
      ),
      const SizedBox(height: AppSpacing.s + 4),
      NotificationBenefitTile(
        icon: LucideIcons.gift,
        iconColor: AppColors.apricotDark,
        iconBackground: AppColors.apricotLight,
        title: t.notificationsSetup.reservedTitle,
        body: t.notificationsSetup.reservedBody,
      ),
      const SizedBox(height: AppSpacing.s + 4),
      NotificationBenefitTile(
        icon: LucideIcons.rotateCcw,
        iconColor: AppColors.violet600,
        iconBackground: AppColors.violet100,
        title: t.notificationsSetup.releasedTitle,
        body: t.notificationsSetup.releasedBody,
      ),
    ],
  );
}
