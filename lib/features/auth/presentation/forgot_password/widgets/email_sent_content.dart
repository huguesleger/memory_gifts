import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/widgets/back_to_sign_in_link.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/widgets/email_sent_heading.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/widgets/resend_email_button.dart';

class EmailSentContent extends StatelessWidget {
  const EmailSentContent({super.key, required this.state});

  final ForgotPasswordSent state;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      EmailSentHeading(email: state.email),
      ResendEmailButton(state: state),
      const SizedBox(height: AppSpacing.l),
      Text(
        t.auth.forgotPassword.sent.spam,
        textAlign: TextAlign.center,
        style: AppTypo.body.copyWith(fontSize: 15),
      ),
      const BackToSignInLink(),
    ],
  );
}
