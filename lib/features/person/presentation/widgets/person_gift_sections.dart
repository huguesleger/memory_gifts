import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_state.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_section.dart';

class PersonGiftSections extends StatelessWidget {
  const PersonGiftSections({super.key, required this.state});

  final PersonLoaded state;

  @override
  Widget build(BuildContext context) {
    final overview = state.overview;
    final sections = overview.isMe
        ? [(t.person.myWishes, overview.gifts)]
        : [
            (t.person.toTake, overview.available),
            (t.person.alreadyReserved, overview.reserved),
          ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.l + 4,
      children: [
        if (overview.gifts.isEmpty)
          Text(
            overview.isMe ? t.person.emptyMine : t.person.emptyIdeas,
            textAlign: TextAlign.center,
            style: AppTypo.body,
          ),
        for (final (title, gifts) in sections)
          if (gifts.isNotEmpty)
            GiftSection(
              title: title,
              gifts: gifts,
              isMe: overview.isMe,
              pendingIds: state.pendingIds,
            ),
      ],
    );
  }
}
