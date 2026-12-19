import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

Future<void> showMemberSheet(
  BuildContext context, {
  required Person member,
  required bool isAdmin,
  required VoidCallback onPromote,
  required VoidCallback onRemove,
}) {
  VoidCallback close(BuildContext sheetContext, VoidCallback action) => () {
    Navigator.of(sheetContext).pop();
    action();
  };

  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      minimum: const EdgeInsets.fromLTRB(24, 0, 24, AppSpacing.m),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            member.displayName,
            style: AppTypo.sectionTitle.copyWith(fontSize: 22),
          ),
          const SizedBox(height: AppSpacing.l),
          if (!isAdmin) ...[
            AppButton.outline(
              label: t.family.group.makeAdmin,
              icon: const Some(Icon(LucideIcons.crown, size: 20)),
              onPressed: Some(close(sheetContext, onPromote)),
            ),
            const SizedBox(height: AppSpacing.m - 4),
          ],
          AppButton.outlineDanger(
            label: t.family.group.removeMember,
            icon: const Some(Icon(LucideIcons.userMinus, size: 20)),
            onPressed: Some(close(sheetContext, onRemove)),
          ),
        ],
      ),
    ),
  );
}
