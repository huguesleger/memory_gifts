import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/welcome/presentation/widgets/welcome_actions.dart';
import 'package:memory_gifts/features/welcome/presentation/widgets/welcome_background.dart';
import 'package:memory_gifts/features/welcome/presentation/widgets/welcome_header.dart';
import 'package:memory_gifts/features/welcome/presentation/widgets/welcome_illustration.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        backgroundColor: AppColors.violet600,
        body: WelcomeBackground(
          child: SafeArea(
            child: Padding(
              padding: AppSpacing.paddingAll,
              child: Column(
                children: [
                  SizedBox(height: AppSpacing.l),
                  WelcomeHeader(),
                  Expanded(child: WelcomeIllustration()),
                  WelcomeActions(),
                ],
              ),
            ),
          ),
        ),
      );
}
