import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/buttons/app_primary_button.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_state.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/avatar_picker.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/birthday_fields.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/name_field.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/profile_setup_header.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key, required this.state});

  final ProfileSetupState state;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: ListView(
            padding: AppSpacing.paddingAll,
            children: [
              const ProfileSetupHeader(),
              const SizedBox(height: AppSpacing.l),
              AvatarPicker(photo: state.photo),
              const SizedBox(height: AppSpacing.l),
              NameField(initialValue: state.displayName),
              const SizedBox(height: AppSpacing.l),
              BirthdayFields(state: state),
              const SizedBox(height: AppSpacing.xl),
              AppPrimaryButton(
                label: t.profileSetup.submit,
                isLoading: state.status is ProfileSetupSubmitting,
                onPressed: context.read<ProfileSetupCubit>().submit,
              ),
            ],
          ),
        ),
      );
}
