import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_status.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/home/presentation/widgets/days_chip.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_texts.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

class ReservationCardHeader extends StatelessWidget {
  const ReservationCardHeader({super.key, required this.item});

  final ReservedItem item;

  List<Widget> get _chip => switch (item.status) {
    ReservationGiven() => [
      DaysChip(
        label: t.reservations.givenBadge,
        background: const StatusBought().background,
        foreground: const StatusBought().foreground,
      ),
    ],
    ReservationReserved() || ReservationBought() => occasionChip(item).match(
      () => const <Widget>[],
      (label) => [
        DaysChip(
          label: label,
          background: deadlineOf(item).background,
          foreground: deadlineOf(item).foreground,
        ),
      ],
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s,
      children: [
        PersonAvatar(
          initial: item.recipient.match(() => '?', (p) => p.initial),
          photoUrl: item.recipient.flatMap((p) => p.photoUrl),
          size: 28,
          colors: PersonAvatar.colorsOf(item.gift.recipientId),
        ),
        Expanded(
          child: Text(
            forLabel(item),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(fontSize: 15, color: AppColors.ink2),
          ),
        ),
        ..._chip,
      ],
    );
  }
}
