import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/open_gift_detail.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_actions.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_card_header.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_thumb.dart';

class ReservationCard extends StatelessWidget {
  const ReservationCard({
    super.key,
    required this.item,
    required this.index,
    required this.isPending,
    required this.onBought,
    required this.onGiven,
  });

  final ReservedItem item;
  final int index;
  final bool isPending;
  final VoidCallback onBought;
  final VoidCallback onGiven;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.cardBorder,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
    ),
    child: InkWell(
      borderRadius: AppRadius.cardBorder,
      onTap: () => openGiftDetail(context, item.gift.id),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m + 2),
        child: Column(
          spacing: AppSpacing.m,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.m - 2,
              children: [
                ReservationThumb(gift: item.gift, index: index),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      ReservationCardHeader(item: item),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        item.gift.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                        ),
                      ),
                      ...item.gift.price.match(
                        () => const <Widget>[],
                        (price) => [
                          Text(
                            priceLabel(price),
                            style: GoogleFonts.outfit(
                              fontSize: 19,
                              fontWeight: FontWeight.w600,
                              color: AppColors.violet700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (item.status is! ReservationGiven || item.gift.url.isSome())
              ReservationActions(
                item: item,
                isPending: isPending,
                onBought: onBought,
                onGiven: onGiven,
              ),
          ],
        ),
      ),
    ),
  );
}
