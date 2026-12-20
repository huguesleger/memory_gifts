import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

sealed class PersonKind {
  const PersonKind();
}

final class AdultPerson extends PersonKind {
  const AdultPerson();
}

final class ChildPerson extends PersonKind {
  const ChildPerson();
}

class Person extends Equatable {
  const Person({
    required this.id,
    required this.kind,
    required this.displayName,
    required this.photoUrl,
    required this.birthday,
    required this.groupNames,
    this.parentIds = const [],
    this.usefulInfo = const UsefulInfo(),
  });

  final String id;
  final PersonKind kind;
  final String displayName;
  final Option<String> photoUrl;
  final Option<Birthday> birthday;
  final List<String> groupNames;
  final List<String> parentIds;
  final UsefulInfo usefulInfo;

  bool get isChild => kind is ChildPerson;

  String get initial => displayName.trim().isEmpty
      ? '?'
      : String.fromCharCode(displayName.trim().runes.first).toUpperCase();

  @override
  List<Object?> get props => [
    id,
    kind,
    displayName,
    photoUrl,
    birthday,
    groupNames,
    parentIds,
    usefulInfo,
  ];
}
