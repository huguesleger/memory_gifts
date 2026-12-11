import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/email_password_form.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/google_sign_in_button.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key, required this.isLoading});

  final bool isLoading;

  @override
  Widget build(BuildContext context) => AuthScaffold(
        title: t.auth.register.title,
        child: Column(
          children: [
            EmailPasswordForm(
              submitLabel: t.auth.register.submit,
              isLoading: isLoading,
              passwordHints: const [AutofillHints.newPassword],
              onSubmit: (email, password) => context
                  .read<AuthCubit>()
                  .register(email: email, password: password),
            ),
            GoogleSignInButton(enabled: !isLoading),
          ],
        ),
      );
}
