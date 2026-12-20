import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

final FamilyGroup boneGroup = FamilyGroup(
  id: 'bone-group',
  name: 'Nom du groupe',
  code: 'ABC123',
  adminIds: const [],
  memberIds: List.generate(4, (index) => 'bone-person-$index'),
  childIds: const [],
);

final FamilyOverview familyBones = FamilyOverview(
  groups: [
    GroupSummary(group: boneGroup, members: List.generate(4, bonePerson)),
  ],
  children: const [
    ChildSummary(
      child: ChildProfile(
        id: 'bone-child',
        displayName: 'Prénom',
        photoUrl: None(),
        birthday: Some(Birthday(day: 12, month: 9, year: Some(2020))),
        parentIds: [],
        groupIds: ['bone-group'],
      ),
      otherParents: [],
    ),
  ],
  adults: const [],
);
