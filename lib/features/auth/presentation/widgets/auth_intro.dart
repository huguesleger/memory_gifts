import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_text_styles.dart';

class AuthIntro extends StatelessWidget {
  const AuthIntro({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.l + 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: AuthTextStyles.title),
        const SizedBox(height: AppSpacing.s + 2),
        Text(subtitle, style: AuthTextStyles.subtitle),
      ],
    ),
  );
}
