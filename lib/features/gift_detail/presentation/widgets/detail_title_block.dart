import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/status_badge.dart';

class DetailTitleBlock extends StatelessWidget {
  const DetailTitleBlock({super.key, required this.view});

  final GiftDetailView view;

  @override
  Widget build(BuildContext context) {
    final muted = GoogleFonts.inter(fontSize: 16, color: AppColors.ink2);
    final details = [
      ...occasionLabel(view).match(() => const <String>[], (label) => [label]),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.m - 4,
          runSpacing: AppSpacing.s,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ...statusBadge(view.status).match(
              () => const <Widget>[],
              (badge) => [
                StatusBadge(
                  label: badge.$1,
                  background: badge.$2,
                  foreground: badge.$3,
                ),
              ],
            ),
            Text(originLabel(view), style: muted),
          ],
        ),
        const SizedBox(height: AppSpacing.m),
        Text(
          view.gift.title,
          style: GoogleFonts.outfit(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            height: 1.15,
            color: AppColors.ink,
          ),
        ),
        if (view.gift.price.isSome() || details.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s),
          Text.rich(
            TextSpan(
              children: [
                ...view.gift.price.match(
                  () => const <InlineSpan>[],
                  (price) => [
                    TextSpan(
                      text: priceLabel(price),
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    if (details.isNotEmpty) const TextSpan(text: '  ·  '),
                  ],
                ),
                TextSpan(text: details.join(' · ')),
              ],
            ),
            style: muted.copyWith(fontSize: 17),
          ),
        ],
        ...infoLabel(view).match(
          () => const <Widget>[],
          (info) => [
            const SizedBox(height: AppSpacing.m - 2),
            Row(
              children: [
                const Icon(
                  LucideIcons.calendar,
                  size: 18,
                  color: AppColors.ink2,
                ),
                const SizedBox(width: AppSpacing.s + 2),
                Expanded(
                  child: Text(info, style: muted.copyWith(fontSize: 15)),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
