import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_state.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/group_filter.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_bones.dart';

final BirthdaysLoaded birthdaysBones = BirthdaysLoaded(
  groups: [boneGroup],
  filter: const AllGroups(),
  peopleCount: 4,
  sections: List.generate(
    2,
    (section) => MonthSection(
      month: 9 + section,
      entries: List.generate(
        2,
        (entry) => PersonEntry(
          date: DateTime(2027, 9 + section, 12),
          daysLeft: 40,
          person: bonePerson(section * 2 + entry),
          isMe: false,
          age: const Some(30),
          available: 2,
          reserved: 1,
          wishes: 1,
        ),
      ),
    ),
  ),
);
