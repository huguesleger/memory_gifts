import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_group.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

class ReservationsOverview extends Equatable {
  const ReservationsOverview({required this.groups});

  final List<ReservationGroup> groups;

  Iterable<ReservedItem> get _items => groups.expand((group) => group.items);

  bool get isEmpty => groups.isEmpty;

  int count(ReservationFilter filter) =>
      _items.where((item) => item.matches(filter)).length;

  List<ReservationGroup> visible(ReservationFilter filter) => groups
      .map((group) => group.only(filter))
      .where((group) => group.items.isNotEmpty)
      .toList();

  @override
  List<Object?> get props => [groups];
}
