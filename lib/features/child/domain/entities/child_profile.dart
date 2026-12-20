import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

class ChildProfile extends Equatable {
  const ChildProfile({
    required this.id,
    required this.displayName,
    required this.photoUrl,
    required this.birthday,
    required this.parentIds,
    required this.groupIds,
    this.usefulInfo = const UsefulInfo(),
  });

  final String id;
  final String displayName;
  final Option<String> photoUrl;
  final Option<Birthday> birthday;
  final List<String> parentIds;
  final List<String> groupIds;
  final UsefulInfo usefulInfo;

  @override
  List<Object?> get props => [
    id,
    displayName,
    photoUrl,
    birthday,
    parentIds,
    groupIds,
    usefulInfo,
  ];
}
