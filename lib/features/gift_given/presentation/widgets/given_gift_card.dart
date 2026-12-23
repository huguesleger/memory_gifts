import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_texts.dart';

class GivenGiftCard extends StatelessWidget {
  const GivenGiftCard({super.key, required this.given});

  final GivenGift given;

  static const Widget _icon = Center(
    child: Icon(LucideIcons.gift, size: 26, color: AppColors.violet600),
  );

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.m),
    decoration: BoxDecoration(
      color: AppColors.white.withValues(alpha: 0.12),
      borderRadius: AppRadius.cardBorder,
    ),
    child: Row(
      spacing: AppSpacing.m,
      children: [
        Container(
          width: 56,
          height: 56,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.fieldBorder,
          ),
          child: given.imageUrl.match(
            () => _icon,
            (url) => CachedNetworkImage(
              imageUrl: url,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => _icon,
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                given.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
              Text(
                givenTimeline(given),
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.violet100,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
