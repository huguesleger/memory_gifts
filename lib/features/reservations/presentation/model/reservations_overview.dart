import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

class ReservationsOverview extends Equatable {
  const ReservationsOverview({required this.items});

  final List<ReservedItem> items;

  bool get isEmpty => items.isEmpty;

  int count(ReservationFilter filter) => visible(filter).length;

  List<ReservedItem> visible(ReservationFilter filter) =>
      items.where((item) => item.matches(filter)).toList();

  List<ReservedItem> get toGiveNow =>
      items.where((item) => item.isToGiveNow).toList();

  @override
  List<Object?> get props => [items];
}
