import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_state.dart';

class BirthdayPickerActions extends StatelessWidget {
  const BirthdayPickerActions({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<BirthdayPickerCubit, BirthdayPickerState>(
        builder: (context, state) => Row(
          children: [
            Expanded(
              flex: 5,
              child: AppButton.tonal(
                label: t.profileSetup.cancel,
                onPressed: Some(() => Navigator.of(context).pop()),
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              flex: 7,
              child: AppButton.primary(
                label: t.profileSetup.confirm,
                onPressed: state.selected.map(
                  (date) =>
                      () => Navigator.of(context).pop(date),
                ),
              ),
            ),
          ],
        ),
      );
}
