import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';

class FeaturedBirthdayCard extends StatelessWidget {
  const FeaturedBirthdayCard({
    super.key,
    required this.entry,
    required this.colors,
    required this.today,
    required this.onTap,
  });

  final PersonEntry entry;
  final (Color, Color) colors;
  final DateTime today;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.violet600,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.heroBorder),
    child: InkWell(
      borderRadius: AppRadius.heroBorder,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.apricot, width: 4),
              ),
              child: PersonAvatar(
                initial: entry.person.initial,
                photoUrl: entry.person.photoUrl,
                size: 72,
                background: colors.$1,
                foreground: colors.$2,
              ),
            ),
            const SizedBox(width: AppSpacing.l - 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    featuredDate(entry, today),
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.apricot,
                    ),
                  ),
                  Text(
                    entry.person.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                  Text(
                    entry.reservedByMe
                        ? t.birthdays.featuredReserved
                        : entry.available == 0
                        ? t.birthdays.featuredNone
                        : freeIdeasLabel(entry.available),
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      color: AppColors.white.withValues(alpha: 0.82),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, color: AppColors.white),
          ],
        ),
      ),
    ),
  );
}
