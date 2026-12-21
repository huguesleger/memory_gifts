import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/next_admin_choices.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

Future<void> showNextAdminSheet(
  BuildContext context, {
  required List<Person> candidates,
  required ValueChanged<Person> onConfirm,
}) {
  final selected = ValueNotifier<Option<Person>>(const None());
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      minimum: const EdgeInsets.fromLTRB(24, 0, 24, AppSpacing.m),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            t.family.group.nextAdminTitle,
            style: AppTypo.displayTitle.copyWith(fontSize: 24),
          ),
          const SizedBox(height: AppSpacing.s),
          Text(
            t.family.group.nextAdminBody,
            style: AppTypo.body.copyWith(fontSize: 16, height: 1.45),
          ),
          const SizedBox(height: AppSpacing.l),
          ValueListenableBuilder(
            valueListenable: selected,
            builder: (_, choice, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NextAdminChoices(
                  candidates: candidates,
                  selected: choice,
                  onSelect: (person) => selected.value = Some(person),
                ),
                const SizedBox(height: AppSpacing.l),
                AppButton.danger(
                  label: t.family.group.leaveConfirm,
                  onPressed: choice.map(
                    (person) => () {
                      Navigator.of(sheetContext).pop();
                      onConfirm(person);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ).whenComplete(selected.dispose);
}
