import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

Future<void> showRenameSheet(
  BuildContext context, {
  required String current,
  required ValueChanged<String> onSave,
}) {
  final controller = TextEditingController(text: current);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        MediaQuery.viewInsetsOf(sheetContext).bottom + AppSpacing.l,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.family.group.renameTitle,
            style: AppTypo.sectionTitle.copyWith(fontSize: 22),
          ),
          const SizedBox(height: AppSpacing.m),
          TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(hintText: t.family.group.renameHint),
          ),
          const SizedBox(height: AppSpacing.l),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (_, value, _) => AppButton.primary(
              label: t.family.group.save,
              onPressed:
                  value.text.trim().isEmpty || value.text.trim() == current
                  ? const None()
                  : Some(() {
                      Navigator.of(sheetContext).pop();
                      onSave(value.text.trim());
                    }),
            ),
          ),
        ],
      ),
    ),
  ).whenComplete(controller.dispose);
}
