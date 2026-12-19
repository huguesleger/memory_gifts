import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';

class PersonOverview {
  const PersonOverview({
    required this.person,
    required this.isMe,
    required this.gifts,
    required this.daysLeft,
  });

  final Person person;
  final bool isMe;
  final List<PersonGift> gifts;
  final Option<int> daysLeft;

  int get reservedCount =>
      gifts.where((gift) => gift.status is! GiftAvailable).length;
}
