import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/widgets/skeleton/image_bone.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';

class ReservationThumb extends StatelessWidget {
  const ReservationThumb({super.key, required this.gift, required this.index});

  static const List<int> _paletteOrder = [3, 0, 1, 2];

  final Gift gift;
  final int index;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) =
        PersonAvatar.palette[_paletteOrder[index % _paletteOrder.length]];
    final placeholder = ColoredBox(
      color: background,
      child: Icon(LucideIcons.gift, size: 28, color: foreground),
    );
    return ClipRRect(
      borderRadius: AppRadius.fieldBorder,
      child: SizedBox.square(
        dimension: 64,
        child: gift.imageUrl.match(
          () => placeholder,
          (url) => CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            placeholder: (_, _) => const ImageBone(),
            errorWidget: (_, _, _) => placeholder,
          ),
        ),
      ),
    );
  }
}
