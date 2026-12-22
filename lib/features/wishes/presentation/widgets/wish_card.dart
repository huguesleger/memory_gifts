import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/open_gift_detail.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wish_card_image.dart';

class WishCard extends StatelessWidget {
  const WishCard({super.key, required this.gift, required this.index});

  final Gift gift;
  final int index;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.cardBorder,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => openGiftDetail(context, gift.id),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s + 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WishCardImage(gift: gift, index: index),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s,
                AppSpacing.m - 2,
                AppSpacing.s,
                AppSpacing.s,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    gift.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 17.5,
                      height: 1.3,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                  ...gift.price.match(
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
      ),
    ),
  );
}
