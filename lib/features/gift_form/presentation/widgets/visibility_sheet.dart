import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/visibility_section.dart';

Future<void> showVisibilitySheet(BuildContext context) {
  final cubit = context.read<GiftFormCubit>();
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: AppColors.violet50,
    builder: (sheet) => BlocProvider.value(
      value: cubit,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            0,
            AppSpacing.page,
            20,
          ),
          child: BlocBuilder<GiftFormCubit, GiftFormState>(
            builder: (context, state) => switch (state) {
              final GiftFormReady form => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.l,
                children: [
                  VisibilitySection(form: form),
                  AppButton.primary(
                    label: t.usefulInfo.done,
                    onPressed: Some(() => Navigator.of(sheet).pop()),
                  ),
                ],
              ),
              GiftFormLoading() || GiftFormFailed() => const SizedBox.shrink(),
            },
          ),
        ),
      ),
    ),
  );
}
