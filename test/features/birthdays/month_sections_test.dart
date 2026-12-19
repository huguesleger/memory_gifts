import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthdays_sources.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/group_filter.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

Person _person(String id, int day, int month, {int? year}) => Person(
  id: id,
  kind: const AdultPerson(),
  displayName: id,
  photoUrl: const None(),
  birthday: Some(
    Birthday(day: day, month: month, year: Option.fromNullable(year)),
  ),
  groupNames: const [],
);

Gift _gift(String id, String recipient, List<String> groups) => Gift(
  id: id,
  kind: const GiftIdea(),
  title: id,
  recipientId: recipient,
  authorId: 'camille',
  price: const None(),
  url: const None(),
  imageUrl: const None(),
  note: const None(),
  archived: false,
  occasion: const None(),
  readerIds: const [],
  visibility: GroupsVisibility(groups),
);

final _circle = Circle(
  groups: const [
    FamilyGroup(
      id: 'martin',
      name: 'Famille Martin',
      code: 'A',
      adminIds: [],
      memberIds: ['camille', 'ludmila', 'mamie'],
      childIds: [],
    ),
    FamilyGroup(
      id: 'ludmila',
      name: 'Famille de Ludmila',
      code: 'B',
      adminIds: [],
      memberIds: ['camille', 'ludmila', 'papi'],
      childIds: [],
    ),
  ],
  people: [
    _person('camille', 1, 9, year: 1991),
    _person('ludmila', 22, 12, year: 1991),
    _person('mamie', 3, 2, year: 1955),
    _person('papi', 19, 7),
  ],
);

List<MonthSection> _sections(GroupFilter filter) => monthSections(
  circle: _circle,
  gifts: [
    _gift('g1', 'ludmila', ['martin']),
    _gift('g2', 'ludmila', ['martin']),
    _gift('g3', 'papi', ['ludmila']),
  ],
  reservedIds: {'g2'},
  filter: filter,
  uid: 'camille',
  today: DateTime(2026, 12, 10),
);

void main() {
  test('trie sur 12 mois, Noël inclus, groupé par mois', () {
    final sections = _sections(const AllGroups());
    expect(sections.map((s) => s.month), [12, 2, 7, 9]);
    expect(sections.first.entries.first, isA<PersonEntry>());
    expect(sections.first.entries.last, isA<ChristmasEntry>());
  });

  test('compte idées dispo, réservées et âge', () {
    final ludmila =
        _sections(const AllGroups()).first.entries.first as PersonEntry;
    expect(ludmila.daysLeft, 12);
    expect(ludmila.age, const Some(35));
    expect(ludmila.available, 1);
    expect(ludmila.reserved, 1);
  });

  test('le filtre groupe ne garde que ses membres', () {
    final names = _sections(
      const OneGroup('martin'),
    ).expand((s) => s.entries).whereType<PersonEntry>().map((e) => e.person.id);
    expect(names, ['ludmila', 'mamie', 'camille']);
  });
}
