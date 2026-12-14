import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/widgets/back_to_sign_in_link.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_intro.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/email_field.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key, required this.isSubmitting});

  final bool isSubmitting;

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  bool _isValid() => Option.fromNullable(
    _formKey.currentState,
  ).map((form) => form.validate()).getOrElse(() => false);

  void _submit() => _isValid() && !widget.isSubmitting
      ? context.read<ForgotPasswordCubit>().send(_email.text.trim())
      : null;

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthIntro(
          title: t.auth.forgotPassword.title,
          subtitle: t.auth.forgotPassword.message,
        ),
        EmailField(
          controller: _email,
          textInputAction: TextInputAction.done,
          onSubmitted: Some(_submit),
        ),
        const SizedBox(height: AppSpacing.l),
        AppButton.primary(
          label: t.auth.forgotPassword.submit,
          isLoading: widget.isSubmitting,
          onPressed: Some(_submit),
        ),
        const BackToSignInLink(),
      ],
    ),
  );
}
