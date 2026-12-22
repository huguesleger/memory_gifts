import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/widgets/skeleton/image_bone.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_texts.dart';
import 'package:memory_gifts/features/wishes/presentation/widgets/wish_link_button.dart';

class WishCardImage extends StatelessWidget {
  const WishCardImage({super.key, required this.gift, required this.index});

  static const List<int> _paletteOrder = [3, 0, 1, 2];

  final Gift gift;
  final int index;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) =
        PersonAvatar.palette[_paletteOrder[index % _paletteOrder.length]];
    final placeholder = ColoredBox(
      color: background,
      child: Center(child: Icon(LucideIcons.gift, size: 48, color: foreground)),
    );
    return ClipRRect(
      borderRadius: AppRadius.fieldBorder,
      child: SizedBox(
        height: 150,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            gift.imageUrl.match(
              () => placeholder,
              (url) => CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (_, _) => const ImageBone(),
                errorWidget: (_, _, _) => placeholder,
              ),
            ),
            ...gift.url.match(
              () => const <Widget>[],
              (url) => [
                Positioned(
                  top: AppSpacing.s + 2,
                  right: AppSpacing.s + 2,
                  child: WishLinkButton(url: url),
                ),
              ],
            ),
            ...gift.occasion.match(
              () => const <Widget>[],
              (occasion) => [
                Positioned(
                  top: AppSpacing.s + 2,
                  left: AppSpacing.s + 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s + 2,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: AppRadius.chipBorder,
                    ),
                    child: Text(
                      occasionName(occasion),
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.violet700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
