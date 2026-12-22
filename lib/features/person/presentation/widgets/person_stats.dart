import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/person/presentation/model/person_overview.dart';
import 'package:memory_gifts/features/person/presentation/widgets/stat_tile.dart';

class PersonStats extends StatelessWidget {
  const PersonStats({super.key, required this.overview});

  final PersonOverview overview;

  Widget _days(int days) => StatTile(
    value: days == 0
        ? t.person.todayValue
        : '$days ${days == 1 ? t.person.dayOne : t.person.dayMany}',
    label: days == 0
        ? (overview.isMe ? t.person.todayMine : t.person.todayTheirs)
        : (overview.isMe ? t.person.beforeMine : t.person.beforeTheirs),
    valueColor: AppColors.apricot,
  );

  Widget get _gifts => overview.isMe
      ? StatTile(
          value: t.person.wishesCountMany(n: overview.gifts.length),
          label: t.person.wishesLabel,
        )
      : StatTile(
          value: t.person.reservedValue(
            reserved: overview.reservedCount,
            total: overview.gifts.length,
          ),
          label: overview.reservedCount > 1
              ? t.person.reservedLabelMany
              : t.person.reservedLabelOne,
        );

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m - 4,
      children: [
        ...overview.daysLeft.match(
          () => const <Widget>[],
          (days) => [Expanded(child: _days(days))],
        ),
        Expanded(child: _gifts),
      ],
    ),
  );
}
