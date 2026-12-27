import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class NextBirthdayAction extends StatelessWidget {
  const NextBirthdayAction({
    super.key,
    required this.birthday,
    required this.user,
  });

  final UpcomingBirthday birthday;
  final AppUser user;

  @override
  Widget build(BuildContext context) => birthday.ideaCount == 0
      ? AppButton.light(
          label: t.home.addIdea,
          isExpanded: false,
          onPressed: Some(
            () => openGiftForm(context, recipientId: Some(birthday.person.id)),
          ),
        )
      : AppButton.light(
          label: t.home.seeList,
          isExpanded: false,
          onPressed: Some(
            () => pushPage(
              context,
              PersonPageRoute(person: birthday.person, user: user),
            ),
          ),
        );
}
