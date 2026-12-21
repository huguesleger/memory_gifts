import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview_builder.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class HomeSources {
  const HomeSources({
    this.people = const None(),
    this.gifts = const None(),
    this.reservations = const None(),
  });

  final Option<List<Person>> people;
  final Option<List<Gift>> gifts;
  final Option<List<Reservation>> reservations;

  HomeSources copyWith({
    Option<List<Person>>? people,
    Option<List<Gift>>? gifts,
    Option<List<Reservation>>? reservations,
  }) => HomeSources(
    people: people ?? this.people,
    gifts: gifts ?? this.gifts,
    reservations: reservations ?? this.reservations,
  );

  Option<HomeOverview> overview({
    required String uid,
    required DateTime today,
  }) => people.flatMap(
    (people) => gifts.flatMap(
      (gifts) => reservations.map(
        (reservations) => _overview(people, gifts, reservations, uid, today),
      ),
    ),
  );

  static HomeOverview _overview(
    List<Person> people,
    List<Gift> gifts,
    List<Reservation> reservations,
    String uid,
    DateTime today,
  ) => buildHomeOverview(
    people: people,
    gifts: gifts,
    reservations: reservations,
    uid: uid,
    today: today,
  );
}
