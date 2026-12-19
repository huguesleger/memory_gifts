import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

Future<void> showLeaveSheet(
  BuildContext context, {
  required String groupName,
  required VoidCallback onConfirm,
}) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  builder: (sheetContext) => SafeArea(
    minimum: const EdgeInsets.fromLTRB(24, 0, 24, AppSpacing.m),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.pinkLight,
            borderRadius: AppRadius.cardBorder,
          ),
          child: const Icon(
            LucideIcons.logOut,
            size: 28,
            color: AppColors.error,
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        Text(
          t.family.group.leaveTitle(name: groupName),
          style: AppTypo.displayTitle.copyWith(fontSize: 24),
        ),
        const SizedBox(height: AppSpacing.s),
        Text(
          t.family.group.leaveBody,
          style: AppTypo.body.copyWith(fontSize: 16, height: 1.45),
        ),
        const SizedBox(height: AppSpacing.l),
        AppButton.danger(
          label: t.family.group.leaveConfirm,
          onPressed: Some(() {
            Navigator.of(sheetContext).pop();
            onConfirm();
          }),
        ),
        const SizedBox(height: AppSpacing.m - 4),
        AppButton.tonal(
          label: t.family.group.cancel,
          onPressed: Some(() => Navigator.of(sheetContext).pop()),
        ),
      ],
    ),
  ),
);
