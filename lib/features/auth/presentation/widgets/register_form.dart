import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/widgets/form/app_password_field.dart';
import 'package:memory_gifts/features/auth/domain/rules/password_rule.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/email_field.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/first_name_field.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/password_rules.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key, required this.isLoading});

  final bool isLoading;

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();

  @override
  void dispose() {
    _firstName.dispose();
    _email.dispose();
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  Option<String> _validatePassword(String value) =>
      PasswordRule.allMetBy(value) ? const None() : Some(t.auth.rules.notMet);

  Option<String> _validateConfirmation(String _) =>
      _confirmation.text == _password.text
      ? const None()
      : Some(t.auth.passwordMismatch);

  bool _isValid() => Option.fromNullable(
    _formKey.currentState,
  ).map((form) => form.validate()).getOrElse(() => false);

  void _submit() => _isValid() && !widget.isLoading
      ? context.read<AuthCubit>().register(
          firstName: _firstName.text.trim(),
          email: _email.text.trim(),
          password: _password.text,
        )
      : null;

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: AutofillGroup(
      child: Column(
        children: [
          FirstNameField(controller: _firstName),
          const SizedBox(height: AppSpacing.m),
          EmailField(controller: _email),
          const SizedBox(height: AppSpacing.m),
          AppPasswordField(
            controller: _password,
            hint: t.auth.passwordHint,
            validate: _validatePassword,
            autofillHints: const [AutofillHints.newPassword],
            textInputAction: TextInputAction.next,
          ),
          PasswordRules(password: _password),
          const SizedBox(height: AppSpacing.m),
          AppPasswordField(
            controller: _confirmation,
            hint: t.auth.confirmPasswordHint,
            validate: _validateConfirmation,
            autofillHints: const [AutofillHints.newPassword],
            onSubmitted: Some(_submit),
          ),
          const SizedBox(height: AppSpacing.l),
          AppButton.primary(
            label: t.auth.register.submit,
            isLoading: widget.isLoading,
            onPressed: Some(_submit),
          ),
        ],
      ),
    ),
  );
}
