import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class HeaderProfile extends StatelessWidget {
  const HeaderProfile({super.key, required this.user, required this.onEdit});

  final AppUser user;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final faded = AppColors.white.withValues(alpha: 0.8);
    return Row(
      spacing: AppSpacing.m - 4,
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white.withValues(alpha: 0.5),
          ),
          child: PersonAvatar(
            initial: user.displayName.trim().isEmpty
                ? '?'
                : user.displayName.trim().characters.first.toUpperCase(),
            photoUrl: user.photoUrl,
            size: 64,
            background: AppColors.apricot,
            foreground: AppColors.violet700,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                user.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
              ...user.birthday.match(
                () => const <Widget>[],
                (birthday) => [
                  Row(
                    spacing: AppSpacing.s - 2,
                    children: [
                      Icon(LucideIcons.calendar, size: 15, color: faded),
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            shortBirthdayLine(birthday),
                            maxLines: 1,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: faded,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        AppButton.light(
          label: t.family.myProfile,
          isExpanded: false,
          isCompact: true,
          icon: const Some(
            Icon(LucideIcons.pencil, size: 16, color: AppColors.violet700),
          ),
          onPressed: Some(onEdit),
        ),
      ],
    );
  }
}
