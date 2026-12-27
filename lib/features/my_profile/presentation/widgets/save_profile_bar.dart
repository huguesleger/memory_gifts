import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SaveProfileBar extends StatelessWidget {
  const SaveProfileBar({
    super.key,
    required this.isSaving,
    required this.onSave,
  });

  final bool isSaving;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => SafeArea(
    minimum: const EdgeInsets.fromLTRB(
      AppSpacing.page,
      AppSpacing.s,
      AppSpacing.page,
      AppSpacing.m,
    ),
    child: AppButton.primary(
      label: t.myProfile.save,
      isLoading: isSaving,
      onPressed: isSaving ? const None() : Some(onSave),
    ),
  );
}
