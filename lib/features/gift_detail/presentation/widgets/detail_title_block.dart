import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/detail_identity.dart';

class DetailTitleBlock extends StatelessWidget {
  const DetailTitleBlock({super.key, required this.view});

  final GiftDetailView view;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      DetailIdentity(view: view),
      const SizedBox(height: AppSpacing.m),
      Text(
        view.gift.title,
        style: GoogleFonts.outfit(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          height: 1.15,
          color: AppColors.ink,
        ),
      ),
      const SizedBox(height: AppSpacing.s + 2),
      Row(
        spacing: AppSpacing.m - 4,
        children: [
          ...view.gift.price.match(
            () => const <Widget>[],
            (price) => [
              Text(
                priceLabel(price),
                style: AppTypo.number.copyWith(
                  fontSize: 26,
                  color: AppColors.violet600,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.violet100,
              borderRadius: AppRadius.chipBorder,
            ),
            child: Text(
              originChip(view),
              style: GoogleFonts.inter(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: AppColors.violet700,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
