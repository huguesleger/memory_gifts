import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/buttons/app_primary_button.dart';
import 'package:memory_gifts/core/widgets/form/app_text_field.dart';
import 'package:memory_gifts/core/widgets/form/validators.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_scaffold.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key, required this.isLoading});

  final bool isLoading;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  bool _isValid() => Option.fromNullable(_formKey.currentState)
      .map((form) => form.validate())
      .getOrElse(() => false);

  void _submit() => _isValid()
      ? context.read<AuthCubit>().sendPasswordReset(email: _email.text.trim())
      : null;

  @override
  Widget build(BuildContext context) => AuthScaffold(
        title: t.auth.forgotPassword.title,
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(t.auth.forgotPassword.message, style: AppTypo.body),
              const SizedBox(height: AppSpacing.l),
              AppTextField(
                controller: _email,
                label: t.auth.email,
                validate: validateEmail,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: AppSpacing.l),
              AppPrimaryButton(
                label: t.auth.forgotPassword.submit,
                isLoading: widget.isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      );
}
