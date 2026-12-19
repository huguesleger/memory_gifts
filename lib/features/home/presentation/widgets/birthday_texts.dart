import 'package:memory_gifts/core/i18n/translations.g.dart';

String daysLeftLabel(int days) => switch (days) {
  0 => t.home.today,
  1 => t.home.tomorrow,
  _ => t.home.inDays(n: days),
};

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
