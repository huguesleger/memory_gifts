import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class Birthday extends Equatable {
  const Birthday({required this.day, required this.month, required this.year});

  final int day;
  final int month;
  final Option<int> year;

  int daysUntilNext(DateTime today) {
    final start = DateTime.utc(today.year, today.month, today.day);
    final thisYear = DateTime.utc(today.year, month, day);
    return (thisYear.isBefore(start)
            ? DateTime.utc(today.year + 1, month, day)
            : thisYear)
        .difference(start)
        .inDays;
  }

  @override
  List<Object?> get props => [day, month, year];
}
