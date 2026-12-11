import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/forgot_password_page_route.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/email_password_form.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/google_sign_in_button.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key, required this.isLoading});

  final bool isLoading;

  @override
  Widget build(BuildContext context) => AuthScaffold(
        title: t.auth.signIn.title,
        child: Column(
          children: [
            EmailPasswordForm(
              submitLabel: t.auth.signIn.submit,
              isLoading: isLoading,
              passwordHints: const [AutofillHints.password],
              onSubmit: (email, password) => context
                  .read<AuthCubit>()
                  .signIn(email: email, password: password),
            ),
            TextButton(
              onPressed: () =>
                  pushPage(context, const ForgotPasswordPageRoute()),
              child: Text(t.auth.signIn.forgotPassword),
            ),
            GoogleSignInButton(enabled: !isLoading),
          ],
        ),
      );
}
