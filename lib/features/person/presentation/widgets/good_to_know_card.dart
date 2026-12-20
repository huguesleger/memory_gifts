import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/widgets/good_to_know_sheet.dart';
import 'package:memory_gifts/features/person/presentation/widgets/good_to_know_summary.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/size_tiles.dart';

class GoodToKnowCard extends StatelessWidget {
  const GoodToKnowCard({super.key, required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final info = person.usefulInfo;
    final hasTags =
        info.colors.isNotEmpty ||
        info.allergies.isNotEmpty ||
        info.owned.isNotEmpty;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 12, 18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.cardBorder,
        border: Border.all(color: AppColors.violet100, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  t.usefulInfo.goodToKnow,
                  style: AppTypo.itemTitle.copyWith(fontSize: 18),
                ),
              ),
              TextButton(
                onPressed: () => showGoodToKnowSheet(
                  context,
                  name: person.displayName,
                  info: info,
                ),
                child: Text(
                  t.usefulInfo.seeAll,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.violet600,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.m - 2,
              children: [
                if (info.hasSizes) SizeTiles(info: info),
                if (hasTags) GoodToKnowSummary(info: info),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
