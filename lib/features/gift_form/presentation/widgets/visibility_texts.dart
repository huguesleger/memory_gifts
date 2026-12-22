import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';

List<String> _groupNames(GiftFormReady form) => form.sharedGroups
    .where((g) => form.recipientId.isNone() || form.groupIds.contains(g.id))
    .map((g) => g.name)
    .toList();

String visibilityTitle(GiftFormReady form) => switch (form.mode) {
  GroupsMode() when form.recipientId.isNone() => t.giftForm.allGroups,
  GroupsMode() => switch (form.groupIds.length) {
    0 => t.giftForm.noGroup,
    final n when n == form.sharedGroups.length => t.giftForm.allGroups,
    1 => t.giftForm.someGroupsOne,
    final n => t.giftForm.someGroupsMany(n: n),
  },
  PrivateMode() => t.giftForm.privateTitle,
};

String visibilitySummary(GiftFormReady form) {
  final audience = switch (form.mode) {
    GroupsMode() => switch (_groupNames(form)) {
      [] => '',
      final names => '${names.join(', ')}.',
    },
    PrivateMode() => switch (form.invitedIds.length) {
      0 => t.giftForm.privateNone,
      1 => t.giftForm.privateOne,
      final n => t.giftForm.privateMany(n: n),
    },
  };
  final secret = form.recipient
      .filter((_) => !form.isWish)
      .map(
        (person) => t.giftForm.neverSeenBy(
          name: person.displayName.trim().split(' ').first,
        ),
      );
  return [
    if (audience.isNotEmpty) audience,
    ...secret.match(() => const <String>[], (text) => [text]),
  ].join(' ');
}
