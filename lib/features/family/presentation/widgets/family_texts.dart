import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

String membersLabel(int count) =>
    count == 1 ? t.family.membersOne : t.family.membersMany(n: count);

String groupsLabel(int count) =>
    count == 1 ? t.family.groupsOne : t.family.groupsMany(n: count);

String activeLabel(int count) => switch (count) {
  0 => t.family.activeNone,
  1 => t.family.activeOne,
  _ => t.family.activeMany(n: count),
};

String childBirthdayLine(ChildProfile child, DateTime today) =>
    child.birthday.match(() => '', (birthday) {
      final date = birthdayDateLabel(birthday);
      final age = birthday.year
          .map(
            (year) =>
                today.year -
                year -
                (today.month < birthday.month ||
                        (today.month == birthday.month &&
                            today.day < birthday.day)
                    ? 1
                    : 0),
          )
          .filter((age) => age > 0);
      return age.match(
        () => t.family.birthdayLine(date: date),
        (n) => t.family.childAge(
          age: n == 1 ? t.birthdays.ageOne : t.birthdays.age(n: n),
          date: date,
        ),
      );
    });

String shortBirthdayLine(Birthday birthday) => t.family.shortBirthday(
  date:
      '${birthday.day == 1 ? '1er' : '${birthday.day}'} '
      '${t.birthdays.monthsShort[birthday.month - 1]}',
);
