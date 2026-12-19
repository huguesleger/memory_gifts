import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';

Future<void> showDeleteSheet(
  BuildContext context, {
  required Gift gift,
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
            LucideIcons.trash2,
            size: 28,
            color: AppColors.error,
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        Text(
          gift.isWish
              ? t.giftDetail.deleteWishTitle
              : t.giftDetail.deleteIdeaTitle,
          style: GoogleFonts.outfit(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        Text(
          t.giftDetail.deleteBody(title: gift.title),
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.45,
            color: AppColors.ink2,
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        AppButton.danger(
          label: t.giftDetail.delete,
          onPressed: Some(() {
            Navigator.of(sheetContext).pop();
            onConfirm();
          }),
        ),
        const SizedBox(height: AppSpacing.m - 4),
        AppButton.tonal(
          label: t.giftDetail.cancel,
          onPressed: Some(() => Navigator.of(sheetContext).pop()),
        ),
      ],
    ),
  ),
);
