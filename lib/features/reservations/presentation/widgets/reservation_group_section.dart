import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_group.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/group_header.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_row.dart';

class ReservationGroupSection extends StatelessWidget {
  const ReservationGroupSection({
    super.key,
    required this.group,
    required this.index,
  });

  final ReservationGroup group;
  final int index;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      GroupHeader(group: group, index: index),
      const SizedBox(height: AppSpacing.m - 2),
      Material(
        color: AppColors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardBorder,
          side: const BorderSide(color: AppColors.violet100, width: 1.5),
        ),
        child: Column(
          children: [
            for (final (row, item) in group.items.indexed) ...[
              if (row > 0)
                const Divider(
                  height: 1.5,
                  thickness: 1.5,
                  indent: AppSpacing.m + 4,
                  endIndent: AppSpacing.m + 4,
                  color: AppColors.violet100,
                ),
              ReservationRow(item: item, index: row),
            ],
          ],
        ),
      ),
    ],
  );
}
