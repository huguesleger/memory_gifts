import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';

String firstName(String name) => name.trim().split(' ').first;

Option<String> birthdayLine(Person person, DateTime today) =>
    person.birthday.map((birthday) {
      final days = birthday.daysUntilNext(today);
      final next = DateTime(today.year, today.month, today.day + days);
      final date = [
        t.birthdays.weekdays[next.weekday - 1],
        birthday.day == 1 ? '1er' : '${birthday.day}',
        t.profileSetup.months[birthday.month - 1].toLowerCase(),
      ].join(' ');
      return birthday.year
          .map((year) => next.year - year)
          .filter((age) => age > 0)
          .match(
            () => t.person.birthdayOn(date: date),
            (age) => t.person.birthdayAge(
              age: age == 1 ? t.birthdays.ageOne : t.birthdays.age(n: age),
              date: date,
            ),
          );
    });

String countLabel(int n, {required bool isWish}) => isWish
    ? (n == 1 ? t.person.wishesCountOne : t.person.wishesCountMany(n: n))
    : (n == 1 ? t.person.ideasCountOne : t.person.ideasCountMany(n: n));

String originLabel(GiftOrigin origin, {required bool isMe}) => switch (origin) {
  OriginWish() => isMe ? t.person.originMyWishLower : t.person.originWishLower,
  OriginMine() => t.person.originMineLower,
  OriginOther(:final name) => t.person.originOfLower(name: firstName(name)),
};

String giftSubtitle(PersonGift item, {required bool isMe}) => [
  ...item.gift.price.match(() => const <String>[], (p) => [priceLabel(p)]),
  originLabel(item.origin, isMe: isMe),
].join(', ');
