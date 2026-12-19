import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift_draft.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

String occasionToJson(GiftOccasion occasion) => switch (occasion) {
  BirthdayOccasion() => 'birthday',
  ChristmasOccasion() => 'christmas',
  OtherOccasion() => 'other',
};

Map<String, dynamic> giftDraftToJson(
  GiftDraft draft, {
  Option<String> imageUrl = const None(),
}) => {
  'recipient': {
    'type': switch (draft.recipientKind) {
      AdultPerson() => 'user',
      ChildPerson() => 'child',
    },
    'id': draft.recipientId,
  },
  'title': draft.title,
  ..._entry('url', draft.url),
  ..._entry('price', draft.price),
  ..._entry('note', draft.note),
  ..._entry('imageUrl', imageUrl),
  ..._entry('occasion', draft.occasion.map(occasionToJson)),
  ...switch (draft.visibility) {
    GroupsVisibility(:final groupIds) => {
      'visibility': 'groups',
      'groupIds': groupIds,
      'invitedIds': const <String>[],
    },
    PrivateVisibility(:final invitedIds) => {
      'visibility': 'private',
      'groupIds': const <String>[],
      'invitedIds': invitedIds,
    },
  },
};

Map<String, Object> _entry(String key, Option<Object> value) =>
    value.match(() => const {}, (value) => {key: value});
