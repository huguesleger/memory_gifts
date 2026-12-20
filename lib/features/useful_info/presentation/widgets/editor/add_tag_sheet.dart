import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';

Future<Option<String>> showAddTagSheet(
  BuildContext context, {
  required String title,
  required String hint,
}) => showModalBottomSheet<String>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  backgroundColor: AppColors.white,
  builder: (_) => _AddTagSheet(title: title, hint: hint),
).then(Option.fromNullable);

class _AddTagSheet extends StatefulWidget {
  const _AddTagSheet({required this.title, required this.hint});

  final String title;
  final String hint;

  @override
  State<_AddTagSheet> createState() => _AddTagSheetState();
}

class _AddTagSheetState extends State<_AddTagSheet> {
  String _value = '';

  void _submit() =>
      _value.trim().isEmpty ? null : Navigator.of(context).pop(_value.trim());

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      24,
      0,
      24,
      MediaQuery.viewInsetsOf(context).bottom + AppSpacing.l,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: AppTypo.sectionTitle.copyWith(fontSize: 22)),
        const SizedBox(height: AppSpacing.m),
        FormTextField(
          initialValue: '',
          hint: widget.hint,
          autofocus: true,
          onChanged: (value) => setState(() => _value = value),
        ),
        const SizedBox(height: AppSpacing.m),
        AppButton.primary(
          label: t.usefulInfo.add,
          onPressed: _value.trim().isEmpty ? const None() : Some(_submit),
        ),
      ],
    ),
  );
}
