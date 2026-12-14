import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/auth/presentation/register/register_page_route.dart';
import 'package:memory_gifts/features/auth/presentation/sign_in/sign_in_page_route.dart';

class WelcomeActions extends StatelessWidget {
  const WelcomeActions({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AppButton.light(
        label: t.welcome.signIn,
        onPressed: Some(() => pushPage(context, const SignInPageRoute())),
      ),
      const SizedBox(height: AppSpacing.m),
      AppButton.outlineLight(
        label: t.welcome.register,
        onPressed: Some(() => pushPage(context, const RegisterPageRoute())),
      ),
    ],
  );
}
