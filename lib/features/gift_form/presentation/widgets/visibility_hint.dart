import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';

String visibilityHint(GiftFormReady form) {
  final name = form.recipient.match(
    () => '',
    (person) => person.displayName.trim().split(' ').first,
  );
  final isMine = form.isWish || form.recipientId.isNone();
  return switch (form.mode) {
    PrivateMode() when form.invitees.isEmpty => t.giftForm.nobodyToInvite,
    GroupsMode() =>
      isMine
          ? t.giftForm.groupsDefaultMine
          : t.giftForm.groupsDefault(name: name),
    PrivateMode() =>
      isMine ? t.giftForm.privateHintMine : t.giftForm.privateHint(name: name),
  };
}
