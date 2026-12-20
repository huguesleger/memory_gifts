import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/widgets/skeleton/image_bone.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/widgets/origin_label.dart';

class GiftCardImage extends StatelessWidget {
  const GiftCardImage({
    super.key,
    required this.item,
    required this.index,
    required this.isMe,
  });

  static const List<int> _paletteOrder = [3, 0, 1, 2];

  final PersonGift item;
  final int index;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) =
        PersonAvatar.palette[_paletteOrder[index % _paletteOrder.length]];
    final placeholder = ColoredBox(
      color: background,
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.l + 4),
        child: Center(
          child: Icon(LucideIcons.gift, size: 40, color: foreground),
        ),
      ),
    );
    return ClipRRect(
      borderRadius: AppRadius.fieldBorder,
      child: SizedBox(
        height: 120,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            item.gift.imageUrl.match(
              () => placeholder,
              (url) => CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (_, _) => const ImageBone(),
                errorWidget: (_, _, _) => placeholder,
              ),
            ),
            Positioned(
              top: AppSpacing.s + 2,
              left: AppSpacing.s + 2,
              right: AppSpacing.s + 2,
              child: Align(
                alignment: Alignment.topLeft,
                child: OriginLabel(origin: item.origin, isMe: isMe),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
