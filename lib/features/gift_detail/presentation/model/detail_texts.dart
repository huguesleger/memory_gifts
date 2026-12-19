import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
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

Option<(String, Color, Color)> statusBadge(DetailStatus status) =>
    switch (status) {
      DetailAvailable() => Some((
        t.giftDetail.available,
        AppColors.mint,
        AppColors.mintDark,
      )),
      DetailReservedByMe() => Some((
        t.giftDetail.reservedByMe,
        AppColors.apricotLight,
        AppColors.apricotDark,
      )),
      DetailReservedBy(:final name) => Some((
        t.giftDetail.reservedBy(name: name),
        AppColors.apricotLight,
        AppColors.apricotDark,
      )),
      DetailBoughtByMe() => Some((
        t.giftDetail.boughtByMe,
        AppColors.violet100,
        AppColors.violet700,
      )),
      DetailBoughtBy(:final name) => Some((
        t.giftDetail.boughtBy(name: name),
        AppColors.violet100,
        AppColors.violet700,
      )),
      DetailGiven() => Some((
        t.giftDetail.given,
        AppColors.pinkLight,
        AppColors.pinkDark,
      )),
      DetailHidden() => const None(),
    };

String originLabel(GiftDetailView view) {
  final origin = switch ((view.gift.isWish, view.isAuthor)) {
    (true, true) => t.giftDetail.yourWish,
    (true, false) => t.giftDetail.wishOf(name: view.authorName),
    (false, true) => t.giftDetail.yourIdea,
    (false, false) => t.giftDetail.ideaOf(name: view.authorName),
  };
  return view.gift.isWish
      ? origin
      : '$origin · ${t.giftDetail.forName(name: view.recipientName)}';
}

Option<String> occasionLabel(GiftDetailView view) => view.gift.occasion.map(
  (occasion) => [
    switch (occasion) {
      BirthdayOccasion() => t.giftDetail.birthday,
      ChristmasOccasion() => t.giftDetail.christmas,
      OtherOccasion() => t.giftDetail.other,
    },
    ...view.occasionDate.match(
      () => const <String>[],
      (date) => [shortDate(date)],
    ),
  ].join(' · '),
);

Option<String> infoLabel(GiftDetailView view) => switch (view.status) {
  DetailReservedByMe(:final reservedAt) => Some(
    reservedAt.match(
      () => t.giftDetail.reservedNow,
      (date) => t.giftDetail.reservedOn(date: longDate(date)),
    ),
  ),
  DetailBoughtByMe() => view.occasionDate.map(
    (date) => t.giftDetail.givenAfter(date: longDate(date)),
  ),
  DetailAvailable() ||
  DetailReservedBy() ||
  DetailBoughtBy() ||
  DetailGiven() ||
  DetailHidden() => const None(),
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
