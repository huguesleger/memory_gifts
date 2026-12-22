import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class PhotoThumb extends StatelessWidget {
  const PhotoThumb({
    super.key,
    required this.photo,
    required this.existingUrl,
    this.size = 72,
  });

  final Option<Uint8List> photo;
  final Option<String> existingUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final image = photo
        .map<ImageProvider>(MemoryImage.new)
        .alt(() => existingUrl.map(CachedNetworkImageProvider.new));
    return ClipRRect(
      borderRadius: AppRadius.fieldBorder,
      child: SizedBox.square(
        dimension: size,
        child: image.match(
          () => const ColoredBox(
            color: AppColors.violet100,
            child: Icon(LucideIcons.gift, color: AppColors.violet600),
          ),
          (provider) => Image(image: provider, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
