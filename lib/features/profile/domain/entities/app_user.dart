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
  });

  final String uid;
  final String displayName;
  final Option<String> photoUrl;
  final Option<Birthday> birthday;
  final List<String> groupIds;
  final bool remindersEnabled;

  @override
  List<Object?> get props => [
    uid,
    displayName,
    photoUrl,
    birthday,
    groupIds,
    remindersEnabled,
  ];
}
