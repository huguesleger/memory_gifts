import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/register/register_page_route.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_intro.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_illustration.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_switch_link.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/email_password_form.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/forgot_password_link.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/or_divider.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key, required this.isLoading});

  final bool isLoading;

  @override
  Widget build(BuildContext context) => AuthScaffold(
    illustration: const Some(AuthIllustration.family()),
    children: [
      AuthIntro(title: t.auth.signIn.title, subtitle: t.auth.signIn.subtitle),
      EmailPasswordForm(
        submitLabel: t.auth.signIn.submit,
        isLoading: isLoading,
        passwordHints: const [AutofillHints.password],
        belowPassword: const Some(ForgotPasswordLink()),
        onSubmit: (email, password) =>
            context.read<AuthCubit>().signIn(email: email, password: password),
      ),
      OrDivider(label: t.auth.signIn.or),
      GoogleSignInButton(label: t.auth.signIn.google, enabled: !isLoading),
      AuthSwitchLink(
        question: t.auth.signIn.noAccount,
        action: t.auth.signIn.toRegister,
        onPressed: () => replacePage(context, const RegisterPageRoute()),
      ),
    ],
  );
}
