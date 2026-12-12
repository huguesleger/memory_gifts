import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class WelcomeIllustration extends StatelessWidget {
  const WelcomeIllustration({super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
        child: Center(
          child: Image.asset(
            'assets/illustrations/welcome_family.png',
            fit: BoxFit.contain,
            excludeFromSemantics: true,
          ),
        ),
      );
}
