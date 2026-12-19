import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SecretBanner extends StatelessWidget {
  const SecretBanner({super.key, required this.name, required this.isWish});

  final String name;
  final bool isWish;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: 12),
    decoration: BoxDecoration(
      color: isWish ? AppColors.violet100 : AppColors.ink,
      borderRadius: AppRadius.fieldBorder,
    ),
    child: Row(
      children: [
        Icon(
          isWish ? LucideIcons.heart : LucideIcons.lock,
          size: 18,
          color: isWish ? AppColors.violet600 : AppColors.apricot,
        ),
        const SizedBox(width: AppSpacing.m - 4),
        Expanded(
          child: Text(
            isWish ? t.giftForm.wishNote : t.giftForm.secretIdea(name: name),
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isWish ? AppColors.violet700 : AppColors.white,
            ),
          ),
        ),
      ],
    ),
  );
}
