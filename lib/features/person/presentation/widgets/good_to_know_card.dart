import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/widgets/good_to_know_chips.dart';
import 'package:memory_gifts/features/person/presentation/widgets/good_to_know_sheet.dart';

class GoodToKnowCard extends StatelessWidget {
  const GoodToKnowCard({super.key, required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(20, 14, 10, 20),
    decoration: BoxDecoration(
      color: AppColors.apricotLight.withValues(alpha: 0.7),
      borderRadius: AppRadius.cardBorder,
      border: Border.all(color: AppColors.apricotLight, width: 1.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s + 2,
      children: [
        Row(
          spacing: AppSpacing.m - 4,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.apricot,
                borderRadius: AppRadius.chipBorder,
              ),
              child: const Icon(
                LucideIcons.lightbulb,
                size: 20,
                color: AppColors.ink,
              ),
            ),
            Expanded(
              child: Text(
                t.usefulInfo.goodToKnow,
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
            TextButton(
              onPressed: () => showGoodToKnowSheet(
                context,
                name: person.displayName,
                info: person.usefulInfo,
              ),
              child: Text(
                t.usefulInfo.seeAll,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.apricotDark,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GoodToKnowChips(info: person.usefulInfo),
        ),
      ],
    ),
  );
}
