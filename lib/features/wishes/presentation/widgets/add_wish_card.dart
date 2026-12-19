import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';

class AddWishCard extends StatelessWidget {
  const AddWishCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: t.wishes.add,
    excludeSemantics: true,
    child: CustomPaint(
      painter: const DashedBorderPainter(
        color: AppColors.violet300,
        fill: Colors.transparent,
        radius: AppRadius.card,
      ),
      child: InkWell(
        borderRadius: AppRadius.cardBorder,
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.violet600,
                  borderRadius: AppRadius.fieldBorder,
                ),
                child: const Icon(
                  LucideIcons.plus,
                  size: 30,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.m - 2),
              Text(
                t.wishes.add,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.violet700,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
