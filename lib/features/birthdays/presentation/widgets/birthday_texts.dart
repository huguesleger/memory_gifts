import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';

String entryDate(DateTime date) => t.birthdays.date(
  weekday: t.birthdays.weekdaysShort[date.weekday - 1],
  day: date.day == 1 ? '1er' : '${date.day}',
  month: t.birthdays.monthsShort[date.month - 1],
);

String monthTitle(int month) => t.profileSetup.months[month - 1].toUpperCase();

String personDetail(PersonEntry entry) => [
  entryDate(entry.date),
  ...entry.age
      .filter((age) => age > 0)
      .map((age) => age == 1 ? t.birthdays.ageOne : t.birthdays.age(n: age))
      .match(() => const <String>[], (label) => [label]),
].join(' · ');

String personCounts(PersonEntry entry) => entry.isMe
    ? switch (entry.wishes) {
        0 => t.birthdays.wishesNone,
        1 => t.birthdays.wishesOne,
        _ => t.birthdays.wishesMany(n: entry.wishes),
      }
    : [
        if (entry.available > 0 || entry.reserved == 0)
          entry.available == 0
              ? t.home.availableNone
              : shortIdeasLabel(entry.available),
        if (entry.reserved == 1) t.birthdays.reservedOne,
        if (entry.reserved > 1) t.birthdays.reservedMany(n: entry.reserved),
      ].join(' · ');
