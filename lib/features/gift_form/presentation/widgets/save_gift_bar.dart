import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/form_submission.dart';

class SaveGiftBar extends StatelessWidget {
  const SaveGiftBar({
    super.key,
    required this.isWish,
    required this.isEditing,
    required this.submission,
    this.canSubmit = true,
  });

  final bool isWish;
  final bool isEditing;
  final FormSubmission submission;
  final bool canSubmit;

  @override
  Widget build(BuildContext context) {
    final isSaving = switch (submission) {
      Saving() || Saved() => true,
      Editing() || SaveFailed() => false,
    };
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.s,
        AppSpacing.page,
        AppSpacing.m,
      ),
      child: AppButton.primary(
        label: isEditing
            ? t.giftForm.saveChanges
            : isWish
            ? t.giftForm.saveWish
            : t.giftForm.saveIdea,
        isLoading: isSaving,
        onPressed: isSaving || !canSubmit
            ? const None()
            : Some(context.read<GiftFormCubit>().submit),
      ),
    );
  }
}
