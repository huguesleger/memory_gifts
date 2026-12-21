import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';

class JoinGroupButton extends StatelessWidget {
  const JoinGroupButton({
    super.key,
    required this.onTap,
    this.hasGroups = false,
  });

  final VoidCallback onTap;
  final bool hasGroups;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const DashedBorderPainter(
      color: AppColors.violet300,
      fill: Colors.transparent,
      radius: AppRadius.field,
    ),
    child: Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: onTap,
        child: SizedBox(
          height: 58,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                LucideIcons.plus,
                size: 20,
                color: AppColors.violet600,
              ),
              const SizedBox(width: AppSpacing.s),
              Text(
                hasGroups
                    ? t.family.joinOrCreateAnother
                    : t.family.joinOrCreate,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.violet600,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
