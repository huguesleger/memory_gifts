import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity.dart';
import 'package:memory_gifts/features/home/presentation/widgets/activity_row.dart';

class FamilyActivityScreen extends StatelessWidget {
  const FamilyActivityScreen({super.key, required this.activity});

  final List<FamilyActivity> activity;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Scaffold(
      backgroundColor: AppColors.violet50,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.s,
            AppSpacing.page,
            AppSpacing.xl,
          ),
          children: [
            Row(
              spacing: AppSpacing.m,
              children: [
                const BackSquareButton(),
                Expanded(
                  child: Text(t.home.familyTitle, style: AppTypo.displayTitle),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            CheckListCard(
              rows: [
                for (final item in activity)
                  ActivityRow(activity: item, now: now),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
