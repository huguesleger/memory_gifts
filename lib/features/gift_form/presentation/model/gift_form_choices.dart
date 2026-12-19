import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift_draft.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

extension GiftFormChoices on GiftFormReady {
  bool get isEditing => editingId.isSome();

  List<Person> get others =>
      circle.people
          .where((person) => person.id != uid)
          .where((person) => !isEditing || Some(person.id) == recipientId)
          .toList()
        ..sort((a, b) => a.displayName.compareTo(b.displayName));

  bool get isWish => recipientId == Some(uid);

  Option<Person> get recipient => recipientId.flatMap(
    (id) => Option.fromNullable(
      circle.people.where((person) => person.id == id).firstOrNull,
    ),
  );

  List<FamilyGroup> get sharedGroups => recipientId.match(
    () => circle.groups,
    (id) => id == uid ? circle.groups : circle.groupsOf(id),
  );

  List<Person> get invitees => others
      .where(
        (person) =>
            person.kind is AdultPerson && Some(person.id) != recipientId,
      )
      .toList();

  Option<double> get parsedPrice => Option.fromNullable(
    double.tryParse(price.replaceAll(' ', '').replaceAll(',', '.')),
  ).filter((value) => value >= 0);

  bool get hasRecipientError => showErrors && recipientId.isNone();

  bool get hasTitleError => showErrors && title.trim().isEmpty;

  bool get hasPriceError =>
      showErrors && price.trim().isNotEmpty && parsedPrice.isNone();

  bool get hasGroupsError =>
      showErrors && mode is GroupsMode && groupIds.isEmpty;

  Option<GiftDraft> get draft => recipient
      .filter((_) => title.trim().isNotEmpty)
      .filter((_) => price.trim().isEmpty || parsedPrice.isSome())
      .filter((_) => mode is PrivateMode || groupIds.isNotEmpty)
      .map(
        (person) => GiftDraft(
          recipientId: person.id,
          recipientKind: person.kind,
          title: title.trim(),
          url: _optional(url),
          price: parsedPrice,
          note: _optional(note),
          occasion: occasion,
          visibility: switch (mode) {
            GroupsMode() => GroupsVisibility(groupIds.toList()),
            PrivateMode() => PrivateVisibility(invitedIds.toList()),
          },
          photo: photo,
        ),
      );

  bool isOccasion(GiftOccasion candidate) => occasion.match(
    () => false,
    (selected) => selected.runtimeType == candidate.runtimeType,
  );
}

Option<String> _optional(String value) =>
    Option.of(value.trim()).filter((text) => text.isNotEmpty);
