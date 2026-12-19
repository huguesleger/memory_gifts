import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key, required this.account});

  final AuthUser account;

  @override
  Widget build(BuildContext context) => FormSection(
    label: t.myProfile.email,
    tag: Some(t.myProfile.readOnly),
    hint: Some(switch (account.signInMethod) {
      GoogleSignInMethod() => t.myProfile.googleAccount,
      PasswordSignInMethod() => t.myProfile.passwordAccount,
    }),
    child: Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: AppColors.violet50,
        borderRadius: AppRadius.fieldBorder,
        border: Border.all(color: AppColors.violet100, width: 1.5),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.mail, size: 22, color: AppColors.ink2),
          const SizedBox(width: AppSpacing.m - 4),
          Expanded(
            child: Text(
              account.email.getOrElse(() => ''),
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink2),
            ),
          ),
          const Icon(LucideIcons.lock, size: 20, color: AppColors.violet300),
        ],
      ),
    ),
  );
}
