import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/list_row.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/create_group_page_route.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/join_group_page_route.dart';

Future<void> showJoinOrCreateSheet(BuildContext context) {
  void open(BuildContext sheetContext, Widget page) {
    Navigator.of(sheetContext).pop();
    pushPage(context, page);
  }

  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      minimum: const EdgeInsets.only(bottom: AppSpacing.m),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListRow(
            leading: const IconSquare(
              icon: LucideIcons.users,
              background: AppColors.violet100,
              foreground: AppColors.violet600,
            ),
            title: t.family.createGroup,
            subtitle: Some(t.family.createGroupHint),
            onTap: () => open(
              sheetContext,
              const CreateGroupPageRoute(isOnboarding: false),
            ),
          ),
          ListRow(
            leading: const IconSquare(
              icon: LucideIcons.keyRound,
              background: AppColors.apricotLight,
              foreground: AppColors.apricotDark,
            ),
            title: t.family.joinGroup,
            subtitle: Some(t.family.joinGroupHint),
            onTap: () => open(
              sheetContext,
              const JoinGroupPageRoute(isOnboarding: false),
            ),
          ),
        ],
      ),
    ),
  );
}
