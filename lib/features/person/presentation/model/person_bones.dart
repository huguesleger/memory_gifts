import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/model/person_overview.dart';

PersonOverview personBones({required Person person, required String uid}) =>
    PersonOverview(
      person: person,
      isMe: person.id == uid,
      gifts: List.generate(
        4,
        (index) => PersonGift(
          gift: boneGift(index),
          status: const GiftAvailable(),
          origin: const OriginOther('Prénom'),
        ),
      ),
      daysLeft: person.birthday.map(
        (birthday) => birthday.daysUntilNext(DateTime.now()),
      ),
    );
