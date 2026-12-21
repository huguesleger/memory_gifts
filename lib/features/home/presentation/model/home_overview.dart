import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/home/presentation/model/christmas_progress.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';

class HomeOverview extends Equatable {
  const HomeOverview({
    required this.next,
    required this.upcoming,
    required this.christmas,
    required this.withoutIdea,
    required this.reservationCount,
    required this.toBuyCount,
    required this.wishCount,
    required this.activity,
  });

  final Option<UpcomingBirthday> next;
  final List<UpcomingBirthday> upcoming;
  final Option<ChristmasProgress> christmas;
  final Option<UpcomingBirthday> withoutIdea;
  final int reservationCount;
  final int toBuyCount;
  final int wishCount;
  final List<FamilyActivity> activity;

  @override
  List<Object?> get props => [
    next,
    upcoming,
    christmas,
    withoutIdea,
    reservationCount,
    toBuyCount,
    wishCount,
    activity,
  ];
}
