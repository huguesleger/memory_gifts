import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

sealed class MyReservationStatus {
  const MyReservationStatus();
}

final class ToBuy extends MyReservationStatus {
  const ToBuy();
}

final class Bought extends MyReservationStatus {
  const Bought();
}

class MyReservation extends Equatable {
  const MyReservation({required this.status});

  final MyReservationStatus status;

  @override
  List<Object?> get props => [status.runtimeType];
}

class UpcomingBirthday extends Equatable {
  const UpcomingBirthday({
    required this.person,
    required this.daysLeft,
    required this.ideaCount,
    required this.availableIdeas,
    required this.myReservation,
  });

  final Person person;
  final int daysLeft;
  final int ideaCount;
  final int availableIdeas;
  final Option<MyReservation> myReservation;

  @override
  List<Object?> get props => [
    person,
    daysLeft,
    ideaCount,
    availableIdeas,
    myReservation,
  ];
}
