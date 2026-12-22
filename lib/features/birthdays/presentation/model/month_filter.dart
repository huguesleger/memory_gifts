import 'package:equatable/equatable.dart';

sealed class MonthFilter extends Equatable {
  const MonthFilter();

  @override
  List<Object?> get props => [];
}

final class AllMonths extends MonthFilter {
  const AllMonths();
}

final class OneMonth extends MonthFilter {
  const OneMonth(this.month);

  final int month;

  @override
  List<Object?> get props => [month];
}
