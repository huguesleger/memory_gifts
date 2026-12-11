import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class Birthday extends Equatable {
  const Birthday({required this.day, required this.month, required this.year});

  final int day;
  final int month;
  final Option<int> year;

  @override
  List<Object?> get props => [day, month, year];
}
