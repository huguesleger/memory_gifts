import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';

class HighlightCard extends StatelessWidget {
  const HighlightCard({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.date,
    required this.title,
    required this.subtitle,
    required this.footer,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String date;
  final String title;
  final String subtitle;
  final Widget footer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.cardBorder,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
    ),
    child: InkWell(
      borderRadius: AppRadius.cardBorder,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m + 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconSquare(
                  icon: icon,
                  background: iconBackground,
                  foreground: iconColor,
                ),
                const Spacer(),
                Text(
                  date,
                  style: GoogleFonts.inter(fontSize: 14, color: AppColors.ink2),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            Text(title, style: AppTypo.sectionTitle.copyWith(fontSize: 17)),
            const SizedBox(height: 2),
            Text(subtitle, style: AppTypo.body.copyWith(fontSize: 14)),
            const SizedBox(height: AppSpacing.m - 4),
            const Spacer(),
            footer,
          ],
        ),
      ),
    ),
  );
}
