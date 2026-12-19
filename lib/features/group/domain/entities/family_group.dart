import 'package:equatable/equatable.dart';

class FamilyGroup extends Equatable {
  const FamilyGroup({
    required this.id,
    required this.name,
    required this.code,
    required this.adminIds,
    required this.memberIds,
    required this.childIds,
  });

  final String id;
  final String name;
  final String code;
  final List<String> adminIds;
  final List<String> memberIds;
  final List<String> childIds;

  bool isAdmin(String uid) => adminIds.contains(uid);

  @override
  List<Object?> get props => [id, name, code, adminIds, memberIds, childIds];
}
