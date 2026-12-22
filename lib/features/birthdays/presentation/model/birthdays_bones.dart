import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_state.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/month_filter.dart';

final BirthdaysLoaded birthdaysBones = BirthdaysLoaded(
  entries: List.generate(
    5,
    (index) => PersonEntry(
      date: DateTime(2027, 1 + index * 2, 12),
      daysLeft: 20 + index * 60,
      person: bonePerson(index),
      isMe: false,
      ideaCount: 2,
      available: 2,
      reservedByMe: false,
    ),
  ),
  months: List.generate(12, (index) => MonthCount(month: index + 1, count: 1)),
  filter: const AllMonths(),
);
