import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/filter/filter_pill.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/group_filter.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';

class GroupFilters extends StatelessWidget {
  const GroupFilters({
    super.key,
    required this.groups,
    required this.selected,
    required this.peopleCount,
    required this.onSelect,
  });

  final List<FamilyGroup> groups;
  final GroupFilter selected;
  final int peopleCount;
  final ValueChanged<GroupFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    Widget pill(GroupFilter filter, String label) => FilterPill(
      label: label,
      isSelected: filter == selected,
      onTap: () => onSelect(filter),
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.paddingHorizontal,
      child: Row(
        spacing: AppSpacing.s + 2,
        children: [
          pill(const AllGroups(), t.birthdays.all(n: peopleCount)),
          if (groups.length > 1)
            for (final group in groups) pill(OneGroup(group.id), group.name),
        ],
      ),
    );
  }
}
