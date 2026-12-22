import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/month_filter.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/month_chip.dart';

class MonthFilters extends StatelessWidget {
  const MonthFilters({
    super.key,
    required this.months,
    required this.selected,
    required this.onSelect,
  });

  final List<MonthCount> months;
  final MonthFilter selected;
  final ValueChanged<MonthFilter> onSelect;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 76,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.paddingHorizontal,
      children: [
        MonthChip(
          label: t.birthdays.all,
          dots: 0,
          isSelected: selected == const AllMonths(),
          onTap: () => onSelect(const AllMonths()),
        ),
        for (final month in months) ...[
          const SizedBox(width: AppSpacing.s + 2),
          MonthChip(
            label: t.birthdays.monthsChip[month.month - 1],
            dots: month.count,
            isMuted: month.count == 0,
            isSelected: selected == OneMonth(month.month),
            onTap: () => onSelect(OneMonth(month.month)),
          ),
        ],
      ],
    ),
  );
}
