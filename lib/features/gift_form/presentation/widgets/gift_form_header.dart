import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class GiftFormHeader extends StatelessWidget {
  const GiftFormHeader({
    super.key,
    required this.isWish,
    required this.isEditing,
  });

  static const double _buttonSize = 48;

  final bool isWish;
  final bool isEditing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.page,
      AppSpacing.s,
      AppSpacing.page,
      AppSpacing.s,
    ),
    child: Row(
      children: [
        Tooltip(
          message: t.giftForm.close,
          child: Material(
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.fieldBorder,
              side: const BorderSide(color: AppColors.violet100, width: 1.5),
            ),
            child: InkWell(
              borderRadius: AppRadius.fieldBorder,
              onTap: () => Navigator.of(context).pop(),
              child: const SizedBox.square(
                dimension: _buttonSize,
                child: Icon(LucideIcons.x, color: AppColors.ink),
              ),
            ),
          ),
        ),
        Expanded(
          child: Text(
            switch ((isEditing, isWish)) {
              (true, true) => t.giftForm.editWish,
              (true, false) => t.giftForm.editIdea,
              (false, true) => t.giftForm.newWish,
              (false, false) => t.giftForm.newIdea,
            },
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
        ),
        const SizedBox(width: _buttonSize),
      ],
    ),
  );
}
