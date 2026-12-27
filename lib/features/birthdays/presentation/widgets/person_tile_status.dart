import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_status.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/tile_chip.dart';

class PersonTileStatus extends StatelessWidget {
  const PersonTileStatus({super.key, required this.entry});

  final PersonEntry entry;

  @override
  Widget build(BuildContext context) => entry.isMe
      ? Row(
          spacing: AppSpacing.xs + 2,
          children: [
            const Icon(LucideIcons.plus, size: 18, color: AppColors.violet600),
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
      ? TileChip.status(
          label: t.birthdays.reserved,
          status: const StatusReservedByMe(),
        )
      : TileChip.status(
          label: freeIdeasLabel(entry.available),
          status: entry.available > 0
              ? const StatusAvailable()
              : const StatusNoIdea(),
        );
}
