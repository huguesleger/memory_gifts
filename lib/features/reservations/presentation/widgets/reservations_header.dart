import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class ReservationsHeader extends StatelessWidget {
  const ReservationsHeader({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        t.reservations.title,
        style: AppTypo.displayTitle.copyWith(fontSize: 32),
      ),
      const SizedBox(height: 4),
      Text(t.reservations.subtitle, style: AppTypo.body.copyWith(fontSize: 16)),
    ],
  );
}
