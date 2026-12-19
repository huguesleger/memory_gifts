import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class ReservationBadge extends StatelessWidget {
  const ReservationBadge({super.key, required this.isBought});

  final bool isBought;

  @override
  Widget build(BuildContext context) {
    final foreground = isBought ? AppColors.violet700 : AppColors.apricotDark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isBought ? AppColors.violet100 : AppColors.apricotLight,
        borderRadius: AppRadius.chipBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isBought) ...[
            Icon(LucideIcons.check, size: 15, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            isBought ? t.reservations.boughtBadge : t.reservations.toBuyBadge,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
