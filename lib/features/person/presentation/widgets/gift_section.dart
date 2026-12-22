import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/model/person_texts.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_row.dart';

class GiftSection extends StatelessWidget {
  const GiftSection({
    super.key,
    required this.title,
    required this.gifts,
    required this.isMe,
    required this.pendingIds,
  });

  final String title;
  final List<PersonGift> gifts;
  final bool isMe;
  final Set<String> pendingIds;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.m - 2,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTypo.sectionTitle.copyWith(fontSize: 24),
            ),
          ),
          Text(
            countLabel(gifts.length, isWish: isMe),
            style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink2),
          ),
        ],
      ),
      Material(
        color: AppColors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardBorder,
          side: const BorderSide(color: AppColors.violet100, width: 1.5),
        ),
        child: Column(
          children: [
            for (final (index, item) in gifts.indexed) ...[
              if (index > 0)
                const Divider(
                  height: 1.5,
                  thickness: 1.5,
                  color: AppColors.violet100,
                ),
              GiftRow(
                item: item,
                index: index,
                isMe: isMe,
                isPending: pendingIds.contains(item.gift.id),
              ),
            ],
          ],
        ),
      ),
    ],
  );
}
