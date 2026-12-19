import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/open_gift_detail.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_details.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_badge.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_thumb.dart';

class ReservationRow extends StatelessWidget {
  const ReservationRow({super.key, required this.item, required this.index});

  final ReservedItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final gift = item.gift;
    final details = reservationDetails(gift);
    return InkWell(
      onTap: () => openGiftDetail(context, gift.id),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Row(
          children: [
            ReservationThumb(gift: gift, index: index),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gift.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: item.isBought ? AppColors.ink2 : AppColors.ink,
                    ),
                  ),
                  if (details.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text.rich(
                      TextSpan(children: details),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 15.5,
                        color: AppColors.ink2,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                ReservationBadge(isBought: item.isBought),
                const SizedBox(height: AppSpacing.m - 4),
                const Icon(
                  LucideIcons.chevronRight,
                  size: 20,
                  color: AppColors.violet300,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
