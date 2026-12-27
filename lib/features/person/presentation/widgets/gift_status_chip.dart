import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_status.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/tile_chip.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/model/person_texts.dart';

class GiftStatusChip extends StatelessWidget {
  const GiftStatusChip({super.key, required this.status});

  final GiftStatus status;

  @override
  Widget build(BuildContext context) => switch (status) {
    GiftAvailable() => TileChip.status(
      label: t.person.availableChip,
      status: const StatusAvailable(),
    ),
    GiftReservedByMe() => TileChip.status(
      label: t.person.reservedByMe,
      status: const StatusReservedByMe(),
    ),
    GiftReservedBy(:final name) => TileChip.status(
      label: name.isEmpty
          ? t.person.reservedAnonymous
          : t.person.reservedBy(name: firstName(name)),
      status: const StatusReserved(),
    ),
    GiftBought(:final byMe) => TileChip.status(
      label: byMe ? t.person.boughtByMe : t.person.boughtOther,
      status: const StatusBought(),
    ),
  };
}
