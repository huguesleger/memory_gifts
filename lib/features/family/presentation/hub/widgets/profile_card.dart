import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/family/presentation/widgets/tap_card.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.user, required this.onTap});

  final AppUser user;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => TapCard(
    onTap: onTap,
    child: Row(
      children: [
        PersonAvatar(
          initial: user.displayName.trim().isEmpty
              ? '?'
              : user.displayName.trim().characters.first.toUpperCase(),
          photoUrl: user.photoUrl,
          size: 60,
          background: AppColors.apricot,
          foreground: AppColors.violet700,
        ),
        const SizedBox(width: AppSpacing.m),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(
                    LucideIcons.calendar,
                    size: 16,
                    color: AppColors.ink2,
                  ),
                  const SizedBox(width: AppSpacing.s - 2),
                  Expanded(
                    child: Text(
                      user.birthday.match(
                        () => t.family.myProfile,
                        (birthday) => t.family.profileLine(
                          date: birthdayDateLabel(birthday),
                        ),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        color: AppColors.ink2,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Icon(LucideIcons.chevronRight, color: AppColors.violet300),
      ],
    ),
  );
}
