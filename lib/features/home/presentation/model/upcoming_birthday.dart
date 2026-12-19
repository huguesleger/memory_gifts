import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class UpcomingBirthday extends Equatable {
  const UpcomingBirthday({
    required this.person,
    required this.daysLeft,
    required this.isMe,
    required this.availableIdeas,
  });

  final Person person;
  final int daysLeft;
  final bool isMe;
  final Option<int> availableIdeas;

  @override
  List<Object?> get props => [person, daysLeft, isMe, availableIdeas];
}
