import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/email_card.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/reminder_line.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/birthday_field.dart';

class AccountTabView extends StatelessWidget {
  const AccountTabView({super.key, required this.state, required this.account});

  final MyProfileState state;
  final Option<AuthUser> account;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyProfileCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
            EmailCard(account: value),
          ],
        ),
      ],
    );
  }
}
