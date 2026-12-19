import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/detail_square_button.dart';

class DetailHeader extends StatelessWidget {
  const DetailHeader({super.key, required this.imageUrl, required this.onMore});

  final Option<String> imageUrl;
  final Option<VoidCallback> onMore;

  @override
  Widget build(BuildContext context) {
    final background = Theme.of(context).scaffoldBackgroundColor;
    const placeholder = Icon(
      LucideIcons.gift,
      size: 96,
      color: AppColors.violet600,
    );
    return ColoredBox(
      color: AppColors.violet100,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, AppSpacing.s, 20, 0),
              child: Row(
                children: [
                  DetailSquareButton(
                    icon: LucideIcons.chevronLeft,
                    tooltip: t.giftDetail.back,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  ...onMore.match(
                    () => const <Widget>[],
                    (open) => [
                      DetailSquareButton(
                        icon: LucideIcons.ellipsis,
                        tooltip: t.giftDetail.more,
                        onTap: open,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 190,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: AppSpacing.m,
                ),
                child: imageUrl.match(
                  () => const Center(child: placeholder),
                  (url) => ClipRRect(
                    borderRadius: AppRadius.fieldBorder,
                    child: CachedNetworkImage(
                      imageUrl: url,
                      fit: BoxFit.contain,
                      placeholder: (_, _) => const Center(child: placeholder),
                      errorWidget: (_, _, _) =>
                          const Center(child: placeholder),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              height: AppRadius.hero,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.hero),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
