import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity.dart';
import 'package:memory_gifts/features/home/presentation/widgets/activity_row.dart';

class FamilyActivitySection extends StatelessWidget {
  const FamilyActivitySection({
    super.key,
    required this.activity,
    required this.isLoading,
  });

  final List<FamilyActivity> activity;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final palette = PersonAvatar.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                t.home.familyTitle,
                style: AppTypo.sectionTitle.copyWith(fontSize: 22),
              ),
            ),
            TextButton(
              // TODO: ouvrir la page de toute l'activité de la famille
              onPressed: () {},
              child: Text(
                t.home.seeAll,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.violet600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s),
        AppSkeletonizer(
          enabled: isLoading,
          child: CheckListCard(
            rows: activity.isEmpty
                ? [
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.l - 4),
                      child: Text(
                        t.home.familyEmpty,
                        style: AppTypo.body.copyWith(fontSize: 15),
                      ),
                    ),
                  ]
                : [
                    for (final (index, item) in activity.indexed)
                      ActivityRow(
                        activity: item,
                        colors: palette[index % palette.length],
                        now: now,
                      ),
                  ],
          ),
        ),
      ],
    );
  }
}
