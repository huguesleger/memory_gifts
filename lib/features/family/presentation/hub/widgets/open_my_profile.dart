import 'package:flutter/widgets.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

Future<void> openMyProfile(
  BuildContext context, {
  required AppUser user,
  required List<String> groupNames,
}) => pushPage(
  context,
  PersonPageRoute(
    user: user,
    person: Person(
      id: user.uid,
      kind: const AdultPerson(),
      displayName: user.displayName,
      photoUrl: user.photoUrl,
      birthday: user.birthday,
      groupNames: groupNames,
    ),
  ),
);
