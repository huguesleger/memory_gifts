import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/logo/app_logo.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_illustration.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.illustration,
    required this.canGoBack,
  });

  final Option<AuthIllustration> illustration;
  final bool canGoBack;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(
      top: AppSpacing.s,
      bottom: illustration.isSome() ? 0 : AppSpacing.xl + AppSpacing.s,
    ),
    child: Column(
      children: [
        SizedBox(
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              const AppLogo(tone: LogoWhite(), height: 30),
              ...canGoBack
                  ? const [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(left: AppSpacing.s),
                          child: BackButton(color: AppColors.white),
                        ),
                      ),
                    ]
                  : const <Widget>[],
            ],
          ),
        ),
        ...illustration.match(
          () => const <Widget>[],
          (illustration) => [
            const SizedBox(height: AppSpacing.xs),
            Align(
              alignment: Alignment.topCenter,
              heightFactor: illustration.visibleFraction,
              child: Image.asset(
                illustration.asset,
                height: illustration.height,
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
