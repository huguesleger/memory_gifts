import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class HeaderProfile extends StatelessWidget {
  const HeaderProfile({super.key, required this.user, required this.onEdit});

  final AppUser user;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.white.withValues(alpha: 0.7),
        ),
        child: PersonAvatar(
          initial: user.displayName.trim().isEmpty
              ? '?'
              : user.displayName.trim().characters.first.toUpperCase(),
          photoUrl: user.photoUrl,
          size: 78,
          background: AppColors.apricot,
          foreground: AppColors.violet700,
        ),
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
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              ),
            ),
            ...user.birthday.match(
              () => const <Widget>[],
              (birthday) => [
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(
                      LucideIcons.calendar,
                      size: 16,
                      color: AppColors.white.withValues(alpha: 0.8),
                    ),
                    const SizedBox(width: AppSpacing.s - 2),
                    Expanded(
                      child: Text(
                        t.family.birthdayLine(
                          date: birthdayDateLabel(birthday),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          color: AppColors.white.withValues(alpha: 0.8),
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
      const SizedBox(width: AppSpacing.s),
      SquareIconButton(
        icon: LucideIcons.pencil,
        tooltip: t.family.editProfile,
        foreground: AppColors.violet600,
        border: Colors.transparent,
        onTap: onEdit,
      ),
    ],
  );
}
