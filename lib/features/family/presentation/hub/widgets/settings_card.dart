import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/about_row.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/list_row.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';

class SettingsCard extends StatelessWidget {
  const SettingsCard({
    super.key,
    required this.activeNotifications,
    required this.onNotifications,
    required this.onSignOut,
  });

  final int activeNotifications;
  final VoidCallback onNotifications;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) => CheckListCard(
    rows: [
      ListRow(
        leading: const IconSquare(
          icon: LucideIcons.bell,
          background: AppColors.violet100,
          foreground: AppColors.violet600,
        ),
        title: t.family.notifications,
        trailing: Some(activeLabel(activeNotifications)),
        onTap: onNotifications,
      ),
      const AboutRow(),
      ListRow(
        leading: const IconSquare(
          icon: LucideIcons.logOut,
          background: AppColors.pinkLight,
          foreground: AppColors.error,
        ),
        title: t.family.signOut,
        titleColor: AppColors.error,
        hasChevron: false,
        onTap: onSignOut,
      ),
    ],
  );
}
