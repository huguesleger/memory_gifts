import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

const int _daysPerMonth = 30;

String daysLeftLabel(int days) => switch (days) {
  0 => t.home.today,
  1 => t.home.tomorrow,
  _ when days <= _daysPerMonth => t.home.inDays(n: days),
  _ => t.home.inMonths(n: (days / _daysPerMonth).round()),
};

String birthdayDateLabel(Birthday birthday) => t.home.dateOf(
  day: birthday.day == 1 ? '1er' : '${birthday.day}',
  month: t.profileSetup.months[birthday.month - 1].toLowerCase(),
);

String availableIdeasLabel(int count) => switch (count) {
  0 => t.home.availableNone,
  1 => t.home.availableOne,
  _ => t.home.availableMany(n: count),
};

String shortIdeasLabel(int count) => switch (count) {
  0 => t.home.ideasNone,
  1 => t.home.ideasOne,
  _ => t.home.ideasMany(n: count),
};
