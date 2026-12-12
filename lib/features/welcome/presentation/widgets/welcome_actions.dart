import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/auth/presentation/register/register_page_route.dart';
import 'package:memory_gifts/features/auth/presentation/sign_in/sign_in_page_route.dart';

class WelcomeActions extends StatelessWidget {
  const WelcomeActions({super.key});

  static const Size _size = Size.fromHeight(56);

  TextStyle get _label => AppTypo.button.copyWith(fontSize: 17);

  @override
  Widget build(BuildContext context) => Column(
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: _size,
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.violet700,
              textStyle: _label,
              shape: const StadiumBorder(),
            ),
            onPressed: () => pushPage(context, const SignInPageRoute()),
            child: Text(t.welcome.signIn),
          ),
          const SizedBox(height: AppSpacing.m),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: _size,
              foregroundColor: AppColors.white,
              textStyle: _label,
              side: const BorderSide(color: AppColors.white, width: 1.5),
              shape: const StadiumBorder(),
            ),
            onPressed: () => pushPage(context, const RegisterPageRoute()),
            child: Text(t.welcome.register),
          ),
        ],
      );
}
