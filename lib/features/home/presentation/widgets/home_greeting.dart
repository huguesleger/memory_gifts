import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class HomeGreeting extends StatelessWidget {
  const HomeGreeting({super.key, required this.user});

  static const int _eveningHour = 18;

  final AppUser user;

  String get _firstName => user.displayName.trim().split(' ').first;

  String get _greeting => _firstName.isEmpty
      ? t.home.greetingAnonymous
      : DateTime.now().hour >= _eveningHour
      ? t.home.greetingEvening(name: _firstName)
      : t.home.greetingMorning(name: _firstName);

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        _greeting,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypo.displayTitle.copyWith(fontSize: 26),
      ),
      const SizedBox(height: 2),
      Text(t.home.title, style: AppTypo.body.copyWith(fontSize: 15)),
    ],
  );
}
