import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';

class ChildGroupsCard extends StatelessWidget {
  const ChildGroupsCard({
    super.key,
    required this.groups,
    required this.selected,
  });

  final List<FamilyGroup> groups;
  final List<String> selected;

  @override
  Widget build(BuildContext context) => FormSection(
    label: t.family.child.groupsTitle,
    child: CheckListCard(
      rows: [
        for (final group in groups)
          CheckRow(
            title: group.name,
            subtitle: membersLabel(
              group.memberIds.length + group.childIds.length,
            ),
            isChecked: selected.contains(group.id),
            onTap: () => context.read<ChildFormCubit>().toggleGroup(group.id),
          ),
      ],
    ),
  );
}
