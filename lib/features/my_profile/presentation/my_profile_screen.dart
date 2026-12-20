import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/email_field.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/my_profile_header.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/photo_options_sheet.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/profile_photo_editor.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/reminder_line.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/save_profile_bar.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_wording.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/useful_info_section.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/birthday_field.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({
    super.key,
    required this.state,
    required this.account,
  });

  final MyProfileState state;
  final Option<AuthUser> account;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyProfileCubit>();
    return Scaffold(
      backgroundColor: AppColors.violet50,
      body: SafeArea(
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(
            20,
            AppSpacing.s,
            20,
            AppSpacing.l,
          ),
          children: [
            const MyProfileHeader(),
            const SizedBox(height: AppSpacing.l),
            ProfilePhotoEditor(
              state: state,
              onTap: () => showPhotoOptionsSheet(
                context,
                canRemove: state.hasPhoto,
                onPick: cubit.pickPhoto,
                onRemove: cubit.removePhoto,
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            FormSection(
              label: t.myProfile.firstName,
              error: Option.of(
                t.myProfile.nameRequired,
              ).filter((_) => state.hasNameError),
              child: FormTextField(
                initialValue: state.displayName,
                hint: t.myProfile.firstNameHint,
                hasError: state.hasNameError,
                textCapitalization: TextCapitalization.words,
                onChanged: cubit.changeName,
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            BirthdayField(
              label: t.myProfile.birthday,
              birthday: state.birthday,
              onPicked: cubit.changeBirthday,
            ),
            const SizedBox(height: AppSpacing.m - 4),
            const ReminderLine(),
            ...account.match(
              () => const <Widget>[],
              (value) => [
                const SizedBox(height: AppSpacing.l),
                EmailField(account: value),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            UsefulInfoSection(
              info: state.usefulInfo,
              editor: cubit,
              wording: const OwnWording(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SaveProfileBar(
        isSaving: state.isSaving,
        onSave: cubit.save,
      ),
    );
  }
}
