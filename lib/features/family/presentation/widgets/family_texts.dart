import 'package:memory_gifts/core/i18n/translations.g.dart';

String membersLabel(int count) =>
    count == 1 ? t.family.membersOne : t.family.membersMany(n: count);

String groupsLabel(int count) =>
    count == 1 ? t.family.groupsOne : t.family.groupsMany(n: count);

String activeLabel(int count) => switch (count) {
  0 => t.family.activeNone,
  1 => t.family.activeOne,
  _ => t.family.activeMany(n: count),
};
