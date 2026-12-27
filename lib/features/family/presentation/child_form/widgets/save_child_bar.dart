import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';

class SaveChildBar extends StatelessWidget {
  const SaveChildBar({super.key, required this.state});

  final ChildFormState state;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.violet50,
    child: SafeArea(
      minimum: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.s,
        AppSpacing.page,
        AppSpacing.m,
      ),
      child: AppButton.primary(
        label: state.isEditing
            ? t.family.child.save
            : state.name.trim().isEmpty
            ? t.family.child.submit
            : t.family.child.submitNamed(name: state.name.trim()),
        isLoading: state.isSaving,
        onPressed: state.canSubmit && !state.isBusy
            ? Some(context.read<ChildFormCubit>().submit)
            : const None(),
      ),
    ),
  );
}
