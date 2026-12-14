import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/widgets/email_sent_content.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/widgets/forgot_password_form.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_illustration.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_scaffold.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key, required this.state});

  final ForgotPasswordState state;

  @override
  Widget build(BuildContext context) => AuthScaffold(
    illustration: const Some(AuthIllustration.forgotPassword()),
    canGoBack: true,
    children: [
      switch (state) {
        ForgotPasswordEditing(:final isSubmitting) => ForgotPasswordForm(
          isSubmitting: isSubmitting,
        ),
        final ForgotPasswordSent sent => EmailSentContent(state: sent),
      },
    ],
  );
}
