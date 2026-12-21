import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/detail_image.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/detail_square_button.dart';

class DetailHeader extends StatelessWidget {
  const DetailHeader({
    super.key,
    required this.imageUrl,
    required this.onMore,
    this.isLoading = false,
  });

  static const double _imageHeight = 300;

  final Option<String> imageUrl;
  final Option<VoidCallback> onMore;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final background = Theme.of(context).scaffoldBackgroundColor;
    final top = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: top + _imageHeight,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: AppColors.violet100,
              child: DetailImage(imageUrl: imageUrl, isLoading: isLoading),
            ),
          ),
          Positioned(
            top: top + AppSpacing.s,
            left: 20,
            right: 20,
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
          Positioned(
            left: 0,
            right: 0,
            bottom: -1,
            child: Container(
              height: AppRadius.hero,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.hero),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
