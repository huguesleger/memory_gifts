import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/gift_detail/presentation/gift_detail_page_route.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

Future<Unit> openNotificationTarget(AppUser user, NotificationTarget target) =>
    switch (target) {
      GiftTarget(:final giftId) => _push(
        GiftDetailPageRoute(giftId: giftId, user: user),
      ),
      PersonTarget(:final personId) => _openPerson(user, personId),
      NoTarget() => Future.value(unit),
    };

Future<Unit> _openPerson(AppUser user, String personId) =>
    Option.fromNullable(appNavigatorKey.currentContext).match(
      () => Future.value(unit),
      (context) => context
          .read<PeopleRepository>()
          .loadPeople(user.groupIds)
          .map(
            (people) => Option<Person>.fromNullable(
              people.where((person) => person.id == personId).firstOrNull,
            ),
          )
          .getOrElse((_) => const None())
          .run()
          .then(
            (person) => person.match(
              () => _info(t.notificationCenter.personGone),
              (found) => _push(PersonPageRoute(person: found, user: user)),
            ),
          ),
    );

Future<Unit> _push(Widget page) =>
    Option.fromNullable(appNavigatorKey.currentState).match(
      () => Future.value(unit),
      (navigator) => navigator
          .push(MaterialPageRoute<void>(builder: (_) => page))
          .then((_) => unit),
    );

Future<Unit> _info(String message) => Future.value(
  Option.fromNullable(appNavigatorKey.currentContext).match(() => unit, (
    context,
  ) {
    showInfo(context, message);
    return unit;
  }),
);
