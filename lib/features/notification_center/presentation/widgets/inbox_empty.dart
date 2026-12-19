import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/notification_settings_page_route.dart';

class InboxEmpty extends StatelessWidget {
  const InboxEmpty({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.m,
      AppSpacing.l,
      AppSpacing.m,
      AppSpacing.xl,
    ),
    child: Column(
      children: [
        Image.asset('assets/illustrations/notifications_bell.png', height: 260),
        const SizedBox(height: AppSpacing.l + 4),
        Text(
          t.notificationCenter.emptyTitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: AppSpacing.s + 2),
        Text(
          t.notificationCenter.emptyMessage,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.5,
            color: AppColors.ink2,
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        AppButton.tonal(
          label: t.notificationCenter.emptyAction,
          isExpanded: false,
          onPressed: Some(
            () => pushPage(context, const NotificationSettingsPageRoute()),
          ),
        ),
      ],
    ),
  );
}
