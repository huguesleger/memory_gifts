import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

final HomeOverview homeBones = HomeOverview(
  upcoming: List.generate(
    3,
    (index) => UpcomingBirthday(
      person: Person(
        id: 'bone-$index',
        kind: const AdultPerson(),
        displayName: 'Prénom',
        photoUrl: const None(),
        birthday: const Some(Birthday(day: 12, month: 9, year: None())),
        groupNames: const [],
      ),
      daysLeft: 40,
      isMe: false,
      availableIdeas: const Some(2),
    ),
  ),
  reservationCount: 12,
  wishCount: 12,
);
