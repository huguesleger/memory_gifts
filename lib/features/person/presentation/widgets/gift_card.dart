import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_card_action.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_card_image.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_meta.dart';

class GiftCard extends StatelessWidget {
  const GiftCard({
    super.key,
    required this.item,
    required this.index,
    required this.isMe,
    required this.isPending,
  });

  final PersonGift item;
  final int index;
  final bool isMe;
  final bool isPending;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.cardBorder,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      // TODO: ouvrir le détail du cadeau.
      onTap: () => showInfo(context, t.shell.comingSoon),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s + 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GiftCardImage(item: item, index: index, isMe: isMe),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s,
                  AppSpacing.m - 4,
                  AppSpacing.s,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.gift.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypo.itemTitle.copyWith(
                        fontSize: 17,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    GiftMeta(gift: item.gift),
                  ],
                ),
              ),
            ),
            if (!isMe) GiftCardAction(item: item, isPending: isPending),
          ],
        ),
      ),
    ),
  );
}
