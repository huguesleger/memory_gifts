import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

Person _bonePerson(int index) => Person(
  id: 'bone-$index',
  kind: const AdultPerson(),
  displayName: 'Prénom',
  photoUrl: const None(),
  birthday: const Some(Birthday(day: 12, month: 9, year: None())),
  groupNames: const [],
);

UpcomingBirthday _boneBirthday(int index) => UpcomingBirthday(
  person: _bonePerson(index),
  daysLeft: 40,
  ideaCount: 2,
  availableIdeas: 2,
  myReservation: const None(),
);

final HomeOverview homeBones = HomeOverview(
  next: Some(_boneBirthday(0)),
  upcoming: List.generate(3, _boneBirthday),
  christmas: const None(),
  withoutIdea: const None(),
  reservationCount: 1,
  toBuyCount: 1,
  wishCount: 1,
  activity: List.generate(
    3,
    (index) => WishesAddedActivity(
      actor: _bonePerson(index),
      at: DateTime(2026),
      count: 2,
    ),
  ),
);
