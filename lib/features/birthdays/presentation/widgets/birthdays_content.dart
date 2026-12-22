import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_grid.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_section.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/christmas_tile.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/featured_birthday_card.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/person_birthday_tile.dart';

class BirthdaysContent extends StatelessWidget {
  const BirthdaysContent({
    super.key,
    required this.entries,
    required this.allEntries,
    required this.onOpen,
  });

  final List<BirthdayEntry> entries;
  final List<BirthdayEntry> allEntries;
  final ValueChanged<PersonEntry> onOpen;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final people = allEntries.whereType<PersonEntry>().toList();
    (Color, Color) colorsOf(PersonEntry entry) =>
        PersonAvatar.palette[people.indexOf(entry) %
            PersonAvatar.palette.length];
    final soon = entries.where(isSoon).toList();
    final later = entries.where((e) => !isSoon(e)).toList();
    final featured = soon
        .whereType<PersonEntry>()
        .where((e) => !e.isMe)
        .firstOption;
    Widget tile(BirthdayEntry entry) => switch (entry) {
      final PersonEntry person => PersonBirthdayTile(
        entry: person,
        colors: colorsOf(person),
        today: today,
        onTap: () => onOpen(person),
      ),
      final ChristmasEntry christmas => ChristmasTile(
        entry: christmas,
        today: today,
      ),
    };
    final soonTiles = soon
        .where((e) => featured.match(() => true, (f) => e != f))
        .map(tile)
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.xl,
      children: [
        if (entries.isEmpty) Text(t.birthdays.emptyMonth, style: AppTypo.body),
        if (soon.isNotEmpty)
          BirthdaySection(
            title: t.birthdays.soonTitle,
            hint: t.birthdays.soonHint,
            children: [
              ...featured.match(
                () => const <Widget>[],
                (entry) => [
                  FeaturedBirthdayCard(
                    entry: entry,
                    colors: colorsOf(entry),
                    today: today,
                    onTap: () => onOpen(entry),
                  ),
                  if (soonTiles.isNotEmpty)
                    const SizedBox(height: AppSpacing.m - 4),
                ],
              ),
              BirthdayGrid(tiles: soonTiles),
            ],
          ),
        if (later.isNotEmpty)
          BirthdaySection(
            title: t.birthdays.laterTitle,
            hint: laterHint(today),
            children: [BirthdayGrid(tiles: later.map(tile).toList())],
          ),
      ],
    );
  }
}
