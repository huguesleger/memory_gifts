import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/capitalized.dart';
import 'package:memory_gifts/features/child/domain/entities/child_draft.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/profile/data/app_user_mapper.dart';
import 'package:memory_gifts/features/profile/data/useful_info_mapper.dart';

List<String> _strings(Object? value) => switch (value) {
  final List<dynamic> ids => ids.whereType<String>().toList(),
  _ => const [],
};

ChildProfile childFromJson(String id, Map<String, dynamic> json) =>
    ChildProfile(
      id: id,
      displayName: switch (json['displayName']) {
        final String name => capitalized(name),
        _ => '',
      },
      photoUrl: switch (json['photoUrl']) {
        final String url => Some(url),
        _ => const None(),
      },
      birthday: birthdayFromJson(json),
      parentIds: _strings(json['parentIds']),
      groupIds: _strings(json['groupIds']),
      usefulInfo: usefulInfoFromJson(json),
    );

Map<String, dynamic> childDraftToJson(ChildDraft draft) => {
  'displayName': draft.displayName,
  'birthday': birthdayToJson(draft.birthday),
  'parentIds': draft.parentIds,
  'groupIds': draft.groupIds,
  'usefulInfo': usefulInfoToJson(draft.usefulInfo),
};
