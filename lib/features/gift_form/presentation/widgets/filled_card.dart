import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/filled_texts.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/photo_thumb.dart';

class FilledCard extends StatelessWidget {
  const FilledCard({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.m),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: AppRadius.cardBorder,
      border: Border.all(color: AppColors.violet100, width: 1.5),
    ),
    child: Row(
      spacing: AppSpacing.m,
      children: [
        PhotoThumb(
          photo: form.photo,
          existingUrl: form.existingImageUrl,
          size: 80,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: AppSpacing.xs + 2,
                children: [
                  const Icon(
                    LucideIcons.check,
                    size: 16,
                    color: AppColors.mintDark,
                  ),
                  Text(
                    t.giftForm.filledFromLink,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.mintDark,
                    ),
                  ),
                ],
              ),
              Text(
                filledTitle(form.preview),
                style: GoogleFonts.inter(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              Text(
                filledHint(form.preview),
                style: GoogleFonts.inter(fontSize: 14.5, color: AppColors.ink2),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
