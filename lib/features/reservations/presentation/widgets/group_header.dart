import 'package:fpdart/fpdart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/days_chip.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_group.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_texts.dart';

class GroupHeader extends StatelessWidget {
  const GroupHeader({super.key, required this.group, required this.index});

  final ReservationGroup group;
  final int index;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) =
        PersonAvatar.palette[index % PersonAvatar.palette.length];
    return Row(
      children: [
        PersonAvatar(
          initial: group.recipient.map((p) => p.initial).getOrElse(() => '?'),
          photoUrl: group.recipient.flatMap((p) => p.photoUrl),
          size: 52,
          background: background,
          foreground: foreground,
        ),
        const SizedBox(width: AppSpacing.m - 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                recipientName(group),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(
                    LucideIcons.calendar,
                    size: 16,
                    color: AppColors.ink2,
                  ),
                  const SizedBox(width: AppSpacing.s - 2),
                  Flexible(
                    child: Text(
                      occasionLine(group),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        color: AppColors.ink2,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        ...group.daysLeft.match(
          () => const <Widget>[],
          (days) => [
            const SizedBox(width: AppSpacing.s),
            DaysChip(
              label: daysLeftLabel(days),
              background: index == 0 ? AppColors.apricot : AppColors.violet100,
              foreground: index == 0 ? AppColors.ink : AppColors.violet700,
            ),
          ],
        ),
      ],
    );
  }
}
