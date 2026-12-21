import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

sealed class FamilyActivity extends Equatable {
  const FamilyActivity({required this.actor, required this.at});

  final Person actor;
  final DateTime at;

  @override
  List<Object?> get props => [actor, at];
}

final class ReservedActivity extends FamilyActivity {
  const ReservedActivity({
    required super.actor,
    required super.at,
    required this.recipient,
  });

  final Person recipient;

  @override
  List<Object?> get props => [...super.props, recipient];
}

final class WishesAddedActivity extends FamilyActivity {
  const WishesAddedActivity({
    required super.actor,
    required super.at,
    required this.count,
  });

  final int count;

  @override
  List<Object?> get props => [...super.props, count];
}

final class IdeasAddedActivity extends FamilyActivity {
  const IdeasAddedActivity({
    required super.actor,
    required super.at,
    required this.recipient,
    required this.count,
  });

  final Person recipient;
  final int count;

  @override
  List<Object?> get props => [...super.props, recipient, count];
}
