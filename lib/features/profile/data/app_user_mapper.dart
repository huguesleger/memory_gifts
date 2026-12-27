import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/capitalized.dart';
import 'package:memory_gifts/features/profile/data/useful_info_mapper.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

Option<T> _read<T>(Map<String, dynamic> json, String key) =>
    switch (json[key]) {
      final T value => Some(value),
      _ => const None(),
    };

Option<Birthday> birthdayFromJson(Map<String, dynamic> json) =>
    _read<Map<String, dynamic>>(json, 'birthday').flatMap(
      (raw) => _read<int>(raw, 'day').flatMap(
        (day) => _read<int>(raw, 'month').map(
          (month) =>
              Birthday(day: day, month: month, year: _read<int>(raw, 'year')),
        ),
      ),
    );

AppUser appUserFromJson(String uid, Map<String, dynamic> json) => AppUser(
  uid: uid,
  displayName: _read<String>(
    json,
    'displayName',
  ).map(capitalized).getOrElse(() => ''),
  photoUrl: _read<String>(json, 'photoUrl'),
  birthday: birthdayFromJson(json),
  groupIds: _read<List<dynamic>>(
    json,
    'groupIds',
  ).map((ids) => ids.whereType<String>().toList()).getOrElse(() => const []),
  remindersEnabled: _read<bool>(json, 'remindersEnabled').getOrElse(() => true),
  reservationAlertsEnabled: _read<bool>(
    json,
    'reservationAlertsEnabled',
  ).getOrElse(() => true),
  newMemberAlertsEnabled: _read<bool>(
    json,
    'newMemberAlertsEnabled',
  ).getOrElse(() => false),
  usefulInfo: usefulInfoFromJson(json),
);

Map<String, dynamic> birthdayToJson(Birthday birthday) => {
  'day': birthday.day,
  'month': birthday.month,
  ...birthday.year.match(() => {}, (year) => {'year': year}),
};
