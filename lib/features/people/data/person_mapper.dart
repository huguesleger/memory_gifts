import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/capitalized.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/data/app_user_mapper.dart';
import 'package:memory_gifts/features/profile/data/useful_info_mapper.dart';

Person personFromJson(
  String id,
  PersonKind kind,
  Map<String, dynamic> json,
  List<String> groupNames,
) => Person(
  id: id,
  kind: kind,
  displayName: switch (json['displayName']) {
    final String name => capitalized(name),
    _ => '',
  },
  photoUrl: switch (json['photoUrl']) {
    final String url => Some(url),
    _ => const None(),
  },
  birthday: birthdayFromJson(json),
  groupNames: groupNames,
  parentIds: switch (json['parentIds']) {
    final List<dynamic> ids => ids.whereType<String>().toList(),
    _ => const [],
  },
  usefulInfo: usefulInfoFromJson(json),
);
