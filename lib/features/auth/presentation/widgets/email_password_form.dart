import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/buttons/app_primary_button.dart';
import 'package:memory_gifts/core/widgets/form/app_password_field.dart';
import 'package:memory_gifts/core/widgets/form/app_text_field.dart';
import 'package:memory_gifts/core/widgets/form/validators.dart';

class EmailPasswordForm extends StatefulWidget {
  const EmailPasswordForm({
    super.key,
    required this.submitLabel,
    required this.isLoading,
    required this.onSubmit,
    required this.passwordHints,
    this.belowPassword = const None(),
  });

  final String submitLabel;
  final bool isLoading;
  final void Function(String email, String password) onSubmit;
  final List<String> passwordHints;
  final Option<Widget> belowPassword;

  @override
  State<EmailPasswordForm> createState() => _EmailPasswordFormState();
}

class _EmailPasswordFormState extends State<EmailPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  bool _isValid() => Option.fromNullable(
    _formKey.currentState,
  ).map((form) => form.validate()).getOrElse(() => false);

  void _submit() => _isValid() && !widget.isLoading
      ? widget.onSubmit(_email.text.trim(), _password.text)
      : null;

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: AutofillGroup(
      child: Column(
        children: [
          AppTextField(
            controller: _email,
            label: t.auth.email,
            hint: Some(t.auth.emailHint),
            icon: const Some(Icons.mail_outline_rounded),
            validate: validateEmail,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
          ),
          const SizedBox(height: AppSpacing.m),
          AppPasswordField(
            controller: _password,
            label: t.auth.password,
            validate: validateRequired,
            autofillHints: widget.passwordHints,
            onSubmitted: Some(_submit),
          ),
          widget.belowPassword.getOrElse(
            () => const SizedBox(height: AppSpacing.l),
          ),
          AppPrimaryButton(
            label: widget.submitLabel,
            isLoading: widget.isLoading,
            onPressed: _submit,
          ),
        ],
      ),
    ),
  );
}
