import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';

final NumberFormat _price = NumberFormat('#,##0.##', 'fr_FR');

String priceLabel(double price) => '${_price.format(price)} €';

String siteLabel(String url) {
  final display = url
      .replaceFirst(RegExp(r'^https?://'), '')
      .replaceFirst('www.', '');
  return Option.fromNullable(
        Uri.tryParse(url.contains('://') ? url : 'https://$url'),
      )
      .map((uri) => uri.host)
      .map((host) => host.replaceFirst('www.', ''))
      .filter((host) => host.isNotEmpty)
      .getOrElse(() => display);
}

String shortDate(DateTime date) =>
    '${date.day} ${t.giftDetail.monthsShort[date.month - 1]}';

String longDate(DateTime date) => t.home.dateOf(
  day: date.day == 1 ? '1er' : '${date.day}',
  month: t.profileSetup.months[date.month - 1].toLowerCase(),
);

String recipientLabel(GiftDetailView view) => switch (view.status) {
  DetailHidden() => t.giftDetail.forYou,
  DetailAvailable() ||
  DetailReservedByMe() ||
  DetailReservedBy() ||
  DetailBoughtByMe() ||
  DetailBoughtBy() ||
  DetailGiven() => t.giftDetail.forPerson(name: view.recipientName),
};

Option<String> occasionLine(GiftDetailView view) => view.gift.occasion.map(
  (occasion) => switch (occasion) {
    BirthdayOccasion() => view.occasionDate.match(
      () => t.giftDetail.birthdayOccasion,
      (date) => t.giftDetail.birthdayOn(date: longDate(date)),
    ),
    ChristmasOccasion() => t.giftDetail.christmasOccasion,
    OtherOccasion() => t.giftDetail.otherOccasion,
  },
);

String originChip(GiftDetailView view) =>
    switch ((view.gift.isWish, view.isAuthor)) {
      (true, true) => t.giftDetail.yourWish,
      (true, false) => t.giftDetail.wishOf(name: view.authorName),
      (false, true) => t.giftDetail.yourIdea,
      (false, false) => t.giftDetail.ideaOf(name: view.authorName),
    };

String noteTitle(GiftDetailView view) => view.isAuthor
    ? t.giftDetail.yourNote
    : t.giftDetail.noteOf(name: view.authorName);

Option<(String, bool)> statusMessage(GiftDetailView view) =>
    switch (view.status) {
      DetailReservedByMe(:final reservedAt) => Some((
        reservedAt.match(
          () => t.giftDetail.reservedNowMessage,
          (date) => t.giftDetail.reservedMessage(date: longDate(date)),
        ),
        true,
      )),
      DetailBoughtByMe() => Some((
        view.occasionDate.match(
          () => t.giftDetail.boughtByMe,
          (date) => t.giftDetail.givenAfter(date: longDate(date)),
        ),
        true,
      )),
      DetailReservedBy(:final name) => Some((
        t.giftDetail.reservedBy(name: name),
        false,
      )),
      DetailBoughtBy(:final name) => Some((
        t.giftDetail.boughtBy(name: name),
        false,
      )),
      DetailGiven() => Some((t.giftDetail.givenMessage, true)),
      DetailAvailable() || DetailHidden() => const None(),
    };

String visibilityLabel(GiftDetailView view) {
  final groups = switch (view.groupNames) {
    [] => '',
    [final only] => only,
    [...final rest, final last] =>
      '${rest.join(', ')} ${t.giftDetail.and} $last',
  };
  return switch ((view.gift.isWish, view.gift.visibility)) {
    (false, GroupsVisibility()) => t.giftDetail.secretGroups(
      name: view.recipientName,
      groups: groups,
    ),
    (false, PrivateVisibility()) => t.giftDetail.secretPrivate(
      name: view.recipientName,
    ),
    (true, GroupsVisibility()) => t.giftDetail.wishGroups(groups: groups),
    (true, PrivateVisibility()) => t.giftDetail.wishPrivate,
  };
}

int stepIndex(DetailStatus status) => switch (status) {
  DetailAvailable() || DetailHidden() => 0,
  DetailReservedByMe() || DetailReservedBy() => 1,
  DetailBoughtByMe() || DetailBoughtBy() => 2,
  DetailGiven() => 3,
};
