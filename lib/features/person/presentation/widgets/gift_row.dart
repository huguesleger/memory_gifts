import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/open_gift_detail.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_cubit.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/model/person_texts.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_status_chip.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_thumb.dart';

class GiftRow extends StatelessWidget {
  const GiftRow({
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

  bool get _isTakenByOther => switch (item.status) {
    GiftReservedBy() => true,
    GiftBought(:final byMe) => !byMe,
    GiftAvailable() || GiftReservedByMe() => false,
  };

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => openGiftDetail(context, item.gift.id),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.m + 2),
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Opacity(
            opacity: _isTakenByOther ? 0.6 : 1,
            child: GiftThumb(gift: item.gift, index: index),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  item.gift.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                    color: _isTakenByOther ? AppColors.ink2 : AppColors.ink,
                  ),
                ),
                Text(
                  giftSubtitle(item, isMe: isMe),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(fontSize: 15, color: AppColors.ink2),
                ),
                if (!isMe) ...[
                  const SizedBox(height: AppSpacing.s - 2),
                  GiftStatusChip(status: item.status),
                ],
              ],
            ),
          ),
          switch (item.status) {
            GiftAvailable() when !isMe => AppButton.tonal(
              label: isPending ? '…' : t.person.take,
              isExpanded: false,
              onPressed: isPending
                  ? const None()
                  : Some(() => context.read<PersonCubit>().reserve(item.gift)),
            ),
            GiftAvailable() ||
            GiftReservedByMe() ||
            GiftReservedBy() ||
            GiftBought() => const Icon(
              LucideIcons.chevronRight,
              color: AppColors.violet300,
            ),
          },
        ],
      ),
    ),
  );
}
