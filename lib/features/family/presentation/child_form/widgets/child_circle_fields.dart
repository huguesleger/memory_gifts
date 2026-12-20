import 'package:flutter/material.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';
import 'package:memory_gifts/features/family/presentation/child_form/widgets/child_groups_card.dart';
import 'package:memory_gifts/features/family/presentation/child_form/widgets/other_parent_picker.dart';

class ChildCircleFields extends StatelessWidget {
  const ChildCircleFields({super.key, required this.state, required this.uid});

  final ChildFormState state;
  final String uid;

  @override
  Widget build(BuildContext context) => state.circle.match(
    () => const Padding(
      padding: EdgeInsets.all(AppSpacing.xl),
      child: Center(child: AppLoader()),
    ),
    (circle) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.l),
        OtherParentPicker(
          adults: circle.people
              .where((p) => !p.isChild && p.id != uid)
              .toList(),
          selected: state.otherParentId,
        ),
        const SizedBox(height: AppSpacing.l),
        ChildGroupsCard(groups: circle.groups, selected: state.groupIds),
      ],
    ),
  );
}
