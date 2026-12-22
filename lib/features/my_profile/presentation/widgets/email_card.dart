import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';

class EmailCard extends StatelessWidget {
  const EmailCard({super.key, required this.account});

  final AuthUser account;

  @override
  Widget build(BuildContext context) => FormSection(
    label: t.myProfile.email,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.violet100.withValues(alpha: 0.7),
        borderRadius: AppRadius.fieldBorder,
      ),
      child: Row(
        spacing: AppSpacing.m - 4,
        children: [
          switch (account.signInMethod) {
            GoogleSignInMethod() => SvgPicture.asset(
              'assets/icons/google_g.svg',
              width: 22,
            ),
            PasswordSignInMethod() => const Icon(
              LucideIcons.mail,
              size: 22,
              color: AppColors.ink2,
            ),
          },
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  switch (account.signInMethod) {
                    GoogleSignInMethod() => t.myProfile.googleConnected,
                    PasswordSignInMethod() => t.myProfile.emailConnected,
                  },
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  account.email.getOrElse(() => ''),
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(fontSize: 15, color: AppColors.ink2),
                ),
              ],
            ),
          ),
          const Icon(LucideIcons.lock, size: 20, color: AppColors.ink2),
        ],
      ),
    ),
  );
}
