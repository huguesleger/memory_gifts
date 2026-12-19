import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

Option<DateTime> nextOccasionDate({
  required GiftOccasion occasion,
  required Option<Birthday> birthday,
  required DateTime today,
}) => switch (occasion) {
  BirthdayOccasion() => birthday.map(
    (b) => startOfDay(today).add(Duration(days: b.daysUntilNext(today))),
  ),
  ChristmasOccasion() => Some(_christmas(today)),
  OtherOccasion() => const None(),
};

DateTime startOfDay(DateTime date) =>
    DateTime.utc(date.year, date.month, date.day);

DateTime _christmas(DateTime today) {
  final thisYear = DateTime.utc(today.year, 12, 25);
  return thisYear.isBefore(startOfDay(today))
      ? DateTime.utc(today.year + 1, 12, 25)
      : thisYear;
}
