import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

Person bonePerson(int index) => Person(
  id: 'bone-person-$index',
  kind: const AdultPerson(),
  displayName: 'Prénom Nom',
  photoUrl: const None(),
  birthday: const Some(Birthday(day: 12, month: 9, year: None())),
  groupNames: const ['Famille'],
);

Gift boneGift(int index, {GiftKind kind = const GiftIdea()}) => Gift(
  id: 'bone-gift-$index',
  kind: kind,
  title: 'Titre de l’idée cadeau',
  recipientId: 'bone-person-$index',
  authorId: 'bone-author',
  price: const Some(49),
  url: const Some('https://www.exemple.fr'),
  imageUrl: const None(),
  note: const None(),
  archived: false,
  occasion: const Some(BirthdayOccasion()),
  readerIds: const [],
  visibility: GroupsVisibility(const []),
);
