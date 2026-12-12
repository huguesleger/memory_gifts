import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/forgot_password_page_route.dart';

class ForgotPasswordLink extends StatelessWidget {
  const ForgotPasswordLink({super.key});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerRight,
    child: TextButton(
      onPressed: () => pushPage(context, const ForgotPasswordPageRoute()),
      style: TextButton.styleFrom(foregroundColor: AppColors.violet700),
      child: Text(
        t.auth.signIn.forgotPassword,
        style: AppTypo.button.copyWith(fontSize: 14),
      ),
    ),
  );
}
