import 'package:equatable/equatable.dart';

class ChristmasProgress extends Equatable {
  const ChristmasProgress({
    required this.daysLeft,
    required this.covered,
    required this.total,
  });

  final int daysLeft;
  final int covered;
  final int total;

  @override
  List<Object?> get props => [daysLeft, covered, total];
}
