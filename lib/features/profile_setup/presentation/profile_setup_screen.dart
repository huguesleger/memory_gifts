import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_state.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/avatar_picker.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/birthday_field.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/birthday_reminder_note.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/profile_setup_header.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key, required this.state});

  final ProfileSetupState state;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: AppSpacing.paddingAll,
              children: [
                ProfileSetupHeader(state: state),
                const SizedBox(height: AppSpacing.xl),
                AvatarPicker(
                  photo: state.photo,
                  onPick: context.read<ProfileSetupCubit>().pickPhoto,
                ),
                const SizedBox(height: AppSpacing.xl),
                BirthdayField(
                  label: t.profileSetup.birthday,
                  birthday: state.birthday,
                  onPicked: context.read<ProfileSetupCubit>().updateBirthday,
                ),
                const SizedBox(height: AppSpacing.m),
                const BirthdayReminderNote(),
              ],
            ),
          ),
          Padding(
            padding: AppSpacing.paddingAll,
            child: AppButton.primary(
              label: t.profileSetup.submit,
              isLoading: state.isSubmitting,
              onPressed: Some(context.read<ProfileSetupCubit>().submit),
            ),
          ),
        ],
      ),
    ),
  );
}
