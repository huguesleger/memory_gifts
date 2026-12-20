import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/person/presentation/model/person_overview.dart';
import 'package:memory_gifts/features/person/presentation/widgets/countdown_days.dart';

class CountdownCard extends StatelessWidget {
  const CountdownCard({super.key, required this.overview});

  final PersonOverview overview;

  int get _total => overview.gifts.length;

  String get _summary => overview.isMe
      ? t.person.wishSummary(
          n: _total,
          wishes: _total > 1 ? t.person.wishMany : t.person.wishOne,
        )
      : t.person.reservedSummary(
          reserved: overview.reservedCount,
          gifts: overview.reservedCount > 1
              ? t.person.giftMany
              : t.person.giftOne,
          total: _total,
          ideas: _total > 1 ? t.person.ideaMany : t.person.ideaOne,
        );

  String get _title => overview.daysLeft.match(
    () => t.person.ideasFor(name: overview.person.displayName),
    (days) => days == 0
        ? t.person.today
        : overview.isMe
        ? t.person.beforeMyBirthday
        : t.person.beforeTheirBirthday,
  );

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.l - 4,
      vertical: AppSpacing.l - 4,
    ),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: AppRadius.cardBorder,
      border: Border.all(color: AppColors.violet100, width: 1.5),
      boxShadow: [
        BoxShadow(
          color: AppColors.violet600.withValues(alpha: 0.06),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: IntrinsicHeight(
      child: Row(
        children: [
          ...overview.daysLeft.match(
            () => const <Widget>[],
            (days) => [Skeleton.keep(child: CountdownDays(days: days))],
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(_title, style: AppTypo.itemTitle.copyWith(fontSize: 18)),
                if (!overview.isMe && _total > 0) ...[
                  const SizedBox(height: AppSpacing.s + 2),
                  ClipRRect(
                    borderRadius: AppRadius.pillBorder,
                    child: LinearProgressIndicator(
                      value: overview.reservedCount / _total,
                      minHeight: 10,
                      color: AppColors.apricot,
                      backgroundColor: AppColors.violet100,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.s + 2),
                Text(_summary, style: AppTypo.body.copyWith(fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
