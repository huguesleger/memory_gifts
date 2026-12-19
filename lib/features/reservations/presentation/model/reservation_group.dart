import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

class ReservationGroup extends Equatable {
  const ReservationGroup({
    required this.recipient,
    required this.occasion,
    required this.date,
    required this.daysLeft,
    required this.items,
  });

  final Option<Person> recipient;
  final Option<GiftOccasion> occasion;
  final Option<DateTime> date;
  final Option<int> daysLeft;
  final List<ReservedItem> items;

  ReservationGroup only(ReservationFilter filter) => ReservationGroup(
    recipient: recipient,
    occasion: occasion,
    date: date,
    daysLeft: daysLeft,
    items: items.where((item) => item.matches(filter)).toList(),
  );

  @override
  List<Object?> get props => [recipient, occasion, date, daysLeft, items];
}
