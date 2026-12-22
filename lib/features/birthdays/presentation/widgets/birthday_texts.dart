import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';

const int soonDays = 60;
const double _daysPerMonth = 30.4;
const int _daysPerYear = 365;

String _capitalized(String text) =>
    text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);

String _weekdayDate(DateTime date, DateTime today) {
  final weekday = t.birthdays.weekdays[date.weekday - 1];
  final day = date.day == 1 ? '1er' : '${date.day}';
  return date.month == today.month && date.year == today.year
      ? t.birthdays.dateThisMonth(weekday: weekday, day: day)
      : t.birthdays.date(
          weekday: weekday,
          day: day,
          month: t.birthdays.monthsShort[date.month - 1],
        );
}

String entryDate(DateTime date, DateTime today) =>
    _capitalized(_weekdayDate(date, today));

String featuredDate(BirthdayEntry entry, DateTime today) =>
    switch (entry.daysLeft) {
      0 => t.birthdays.today,
      1 => t.birthdays.soonDate(
        when: t.birthdays.tomorrow,
        date: _weekdayDate(entry.date, today),
      ),
      _ => entryDate(entry.date, today),
    };

bool isSoon(BirthdayEntry entry) => entry.daysLeft <= soonDays;

int countdownValue(BirthdayEntry entry) => isSoon(entry)
    ? entry.daysLeft
    : (entry.daysLeft / _daysPerMonth).round().clamp(1, 12);

String countdownUnit(BirthdayEntry entry) => isSoon(entry)
    ? (entry.daysLeft <= 1 ? t.birthdays.dayOne : t.birthdays.dayMany)
    : t.birthdays.months;

double countdownProgress(BirthdayEntry entry) =>
    (1 - entry.daysLeft / _daysPerYear).clamp(0.04, 1.0);

String laterHint(DateTime today) => t.birthdays.laterHint(
  month: t.profileSetup.months[today.month - 1].toLowerCase(),
  year: today.year + 1,
);

String freeIdeasLabel(int count) => switch (count) {
  0 => t.birthdays.noIdea,
  1 => t.birthdays.freeOne,
  final n => t.birthdays.freeMany(n: n),
};

String coveredLabel(ChristmasEntry entry) => entry.covered > 1
    ? t.birthdays.coveredMany(covered: entry.covered, total: entry.total)
    : t.birthdays.coveredOne(covered: entry.covered, total: entry.total);
