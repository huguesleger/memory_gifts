import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

class AppUser extends Equatable {
  const AppUser({
    required this.uid,
    required this.displayName,
    required this.photoUrl,
    required this.birthday,
    required this.groupIds,
    required this.remindersEnabled,
    required this.reservationAlertsEnabled,
    required this.newMemberAlertsEnabled,
  });

  final String uid;
  final String displayName;
  final Option<String> photoUrl;
  final Option<Birthday> birthday;
  final List<String> groupIds;
  final bool remindersEnabled;
  final bool reservationAlertsEnabled;
  final bool newMemberAlertsEnabled;

  @override
  List<Object?> get props => [
    uid,
    displayName,
    photoUrl,
    birthday,
    groupIds,
    remindersEnabled,
    reservationAlertsEnabled,
    newMemberAlertsEnabled,
  ];
}
