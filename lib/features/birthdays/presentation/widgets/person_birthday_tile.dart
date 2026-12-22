import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_tile_frame.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/name_tag.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/tile_chip.dart';

class PersonBirthdayTile extends StatelessWidget {
  const PersonBirthdayTile({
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
  Widget build(BuildContext context) => BirthdayTileFrame(
    entry: entry,
    accent: entry.isMe
        ? AppColors.violet300
        : isSoon(entry)
        ? colors.$2
        : AppColors.violet600,
    track: isSoon(entry) && !entry.isMe ? colors.$1 : AppColors.violet100,
    isDashed: entry.isMe,
    onTap: Some(onTap),
    avatar: PersonAvatar(
      initial: entry.person.initial,
      photoUrl: entry.person.photoUrl,
      size: 60,
      background: colors.$1,
      foreground: colors.$2,
    ),
    details: [
      Wrap(
        spacing: AppSpacing.s,
        runSpacing: AppSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            entry.isMe ? t.birthdays.me : entry.person.displayName,
            style: AppTypo.sectionTitle.copyWith(fontSize: 20),
          ),
          if (entry.person.isChild)
            NameTag(
              label: t.birthdays.child,
              background: AppColors.mint,
              foreground: AppColors.mintDark,
            ),
        ],
      ),
      Text(
        entryDate(entry.date, today),
        style: AppTypo.body.copyWith(fontSize: 15),
      ),
      const SizedBox(height: AppSpacing.m - 4),
      entry.isMe
          ? Row(
              spacing: AppSpacing.xs + 2,
              children: [
                const Icon(
                  LucideIcons.plus,
                  size: 18,
                  color: AppColors.violet600,
                ),
                Text(
                  t.birthdays.myList,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.violet600,
                  ),
                ),
              ],
            )
          : entry.reservedByMe
          ? TileChip(
              label: t.birthdays.reserved,
              icon: const Some(LucideIcons.check),
              background: AppColors.mint,
              foreground: AppColors.mintDark,
            )
          : TileChip(
              label: freeIdeasLabel(entry.available),
              background: entry.available > 0
                  ? AppColors.apricotLight
                  : AppColors.errorLight,
              foreground: entry.available > 0
                  ? AppColors.apricotDark
                  : AppColors.error,
            ),
    ],
  );
}
