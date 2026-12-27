import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';
import 'package:memory_gifts/features/app_update/presentation/widgets/whats_new_card.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/name_tag.dart';

class UpdateView extends StatelessWidget {
  const UpdateView({
    super.key,
    required this.release,
    required this.isRequired,
    required this.onUpdate,
    required this.onLater,
  });

  final AppRelease release;
  final bool isRequired;
  final VoidCallback onUpdate;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet50,
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          AppSpacing.m,
          AppSpacing.page,
          AppSpacing.m,
        ),
        children: [
          Image.asset('assets/illustrations/app_update.png', height: 210),
          const SizedBox(height: AppSpacing.m),
          Center(
            child: NameTag(
              label: t.appUpdate.version(version: release.version),
              background: AppColors.violet100,
              foreground: AppColors.violet700,
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Text(
            isRequired ? t.appUpdate.requiredTitle : t.appUpdate.availableTitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: AppSpacing.s),
          Text(
            isRequired
                ? t.appUpdate.requiredMessage
                : t.appUpdate.availableMessage,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              height: 1.45,
              color: AppColors.ink2,
            ),
          ),
          if (release.notes.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.m + 4),
            WhatsNewCard(notes: release.notes),
          ],
        ],
      ),
    ),
    bottomNavigationBar: SafeArea(
      minimum: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.s,
        AppSpacing.page,
        AppSpacing.m,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s + 2,
        children: [
          AppButton.primary(
            label: t.appUpdate.update,
            icon: const Some(Icon(LucideIcons.download)),
            onPressed: Some(onUpdate),
          ),
          if (!isRequired)
            AppButton.ghost(label: t.appUpdate.later, onPressed: Some(onLater)),
        ],
      ),
    ),
  );
}
