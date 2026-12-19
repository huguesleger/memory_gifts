import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/christmas_card.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/person_birthday_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';

class MonthSectionView extends StatelessWidget {
  const MonthSectionView({
    super.key,
    required this.section,
    required this.colorsOf,
    required this.onOpen,
  });

  final MonthSection section;
  final (Color, Color) Function(PersonEntry entry) colorsOf;
  final ValueChanged<PersonEntry> onOpen;

  List<List<BirthdayEntry>> get _blocks => section.entries.fold(
    const [],
    (blocks, entry) =>
        entry is PersonEntry &&
            blocks.isNotEmpty &&
            blocks.last.last is PersonEntry
        ? [
            ...blocks.take(blocks.length - 1),
            [...blocks.last, entry],
          ]
        : [
            ...blocks,
            [entry],
          ],
  );

  Widget _block(List<BirthdayEntry> block) => switch (block.first) {
    final ChristmasEntry christmas => ChristmasCard(entry: christmas),
    PersonEntry() => CheckListCard(
      rows: [
        for (final entry in block.whereType<PersonEntry>())
          PersonBirthdayRow(
            entry: entry,
            colors: colorsOf(entry),
            onTap: () => onOpen(entry),
          ),
      ],
    ),
  };

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 2, bottom: AppSpacing.m - 4),
        child: Text(
          monthTitle(section.month),
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
            color: AppColors.ink2.withValues(alpha: 0.8),
          ),
        ),
      ),
      for (final (index, block) in _blocks.indexed) ...[
        if (index > 0) const SizedBox(height: AppSpacing.m),
        _block(block),
      ],
    ],
  );
}

(Color, Color) paletteAt(int index) =>
    PersonAvatar.palette[index % PersonAvatar.palette.length];
