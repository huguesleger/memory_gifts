import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/tile_chip.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/model/person_texts.dart';

class GiftStatusChip extends StatelessWidget {
  const GiftStatusChip({super.key, required this.status});

  final GiftStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, background, foreground) = switch (status) {
      GiftAvailable() => (
        t.person.availableChip,
        AppColors.mint,
        AppColors.mintDark,
      ),
      GiftReservedByMe() => (
        t.person.reservedByMe,
        AppColors.violet100,
        AppColors.violet700,
      ),
      GiftReservedBy(:final name) => (
        name.isEmpty
            ? t.person.reservedAnonymous
            : t.person.reservedBy(name: firstName(name)),
        AppColors.apricotLight,
        AppColors.apricotDark,
      ),
      GiftBought(:final byMe) => (
        byMe ? t.person.boughtByMe : t.person.boughtOther,
        byMe ? AppColors.violet100 : AppColors.apricotLight,
        byMe ? AppColors.violet700 : AppColors.apricotDark,
      ),
    };
    return TileChip(
      label: label,
      background: background,
      foreground: foreground,
    );
  }
}
