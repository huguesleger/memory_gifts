import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_wording.dart';

class UsefulInfoHeader extends StatelessWidget {
  const UsefulInfoHeader({super.key, required this.wording});

  final UsefulInfoWording wording;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              wording.title,
              style: AppTypo.sectionTitle.copyWith(fontSize: 22),
            ),
          ),
          const Icon(LucideIcons.eye, size: 18, color: AppColors.ink2),
          const SizedBox(width: AppSpacing.xs + 2),
          Text(
            t.usefulInfo.visibleToFamily,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.ink2,
            ),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.xs + 2),
      Text(
        wording.subtitle,
        style: AppTypo.body.copyWith(fontSize: 15, height: 1.45),
      ),
    ],
  );
}
