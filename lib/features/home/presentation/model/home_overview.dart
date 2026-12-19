import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';

class HomeOverview extends Equatable {
  const HomeOverview({
    required this.upcoming,
    required this.reservationCount,
    required this.wishCount,
  });

  final List<UpcomingBirthday> upcoming;
  final int reservationCount;
  final int wishCount;

  Option<UpcomingBirthday> get next => upcoming.firstOption;

  @override
  List<Object?> get props => [upcoming, reservationCount, wishCount];
}
