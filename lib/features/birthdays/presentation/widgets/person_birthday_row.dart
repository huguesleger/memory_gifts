import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/entry_trailing.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/name_tag.dart';

class PersonBirthdayRow extends StatelessWidget {
  const PersonBirthdayRow({
    super.key,
    required this.entry,
    required this.colors,
    required this.onTap,
  });

  final PersonEntry entry;
  final (Color, Color) colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Row(
        children: [
          PersonAvatar(
            initial: entry.person.initial,
            photoUrl: entry.person.photoUrl,
            size: 46,
            background: colors.$1,
            foreground: colors.$2,
          ),
          const SizedBox(width: AppSpacing.m - 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: AppSpacing.s,
                  children: [
                    Flexible(
                      child: Text(
                        entry.person.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypo.itemTitle.copyWith(fontSize: 17),
                      ),
                    ),
                    if (entry.isMe)
                      NameTag(
                        label: t.birthdays.me,
                        background: AppColors.violet100,
                        foreground: AppColors.violet700,
                      ),
                    if (entry.person.isChild)
                      NameTag(
                        label: t.birthdays.child,
                        background: AppColors.mint,
                        foreground: AppColors.mintDark,
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  personDetail(entry),
                  style: AppTypo.body.copyWith(fontSize: 14.5),
                ),
                const SizedBox(height: 2),
                Text(
                  personCounts(entry),
                  style: AppTypo.body.copyWith(
                    fontSize: 14,
                    color: AppColors.ink2.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s),
          EntryTrailing(daysLeft: entry.daysLeft),
        ],
      ),
    ),
  );
}
