import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_text_styles.dart';

class EmailSentHeading extends StatelessWidget {
  const EmailSentHeading({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.l + 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.mint,
                shape: BoxShape.circle,
              ),
              child: SizedBox.square(
                dimension: 44,
                child: Icon(LucideIcons.check, color: AppColors.mintDark),
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Text(
                t.auth.forgotPassword.sent.title,
                style: AuthTextStyles.title,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.m),
        Text.rich(
          TextSpan(
            style: AuthTextStyles.subtitle,
            children: [
              TextSpan(text: t.auth.forgotPassword.sent.messageStart),
              TextSpan(
                text: email,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              TextSpan(text: t.auth.forgotPassword.sent.messageEnd),
            ],
          ),
        ),
      ],
    ),
  );
}
