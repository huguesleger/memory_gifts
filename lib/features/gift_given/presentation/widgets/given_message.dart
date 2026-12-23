import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_texts.dart';

class GivenMessage extends StatelessWidget {
  const GivenMessage({super.key, required this.given});

  final GivenGift given;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.apricot,
          borderRadius: AppRadius.chipBorder,
        ),
        child: Text(
          givenChip(given),
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.m),
      Text(
        t.giftGiven.title,
        textAlign: TextAlign.center,
        style: GoogleFonts.outfit(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ),
      ),
      const SizedBox(height: AppSpacing.s),
      Text(
        givenMessage(given),
        textAlign: TextAlign.center,
        style: GoogleFonts.inter(
          fontSize: 16,
          height: 1.4,
          color: AppColors.violet100,
        ),
      ),
    ],
  );
}
