import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/auth/presentation/sign_in/sign_in_page_route.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_intro.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_switch_link.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/register_form.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/or_divider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key, required this.isLoading});

  final bool isLoading;

  @override
  Widget build(BuildContext context) => AuthScaffold(
    children: [
      AuthIntro(
        title: t.auth.register.title,
        subtitle: t.auth.register.subtitle,
      ),
      RegisterForm(isLoading: isLoading),
      OrDivider(label: t.auth.register.or),
      GoogleSignInButton(label: t.auth.register.google, enabled: !isLoading),
      AuthSwitchLink(
        question: t.auth.register.hasAccount,
        action: t.auth.register.toSignIn,
        onPressed: () => replacePage(context, const SignInPageRoute()),
      ),
    ],
  );
}
