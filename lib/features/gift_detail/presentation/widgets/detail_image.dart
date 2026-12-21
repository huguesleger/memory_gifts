import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/skeleton/image_bone.dart';

class DetailImage extends StatelessWidget {
  const DetailImage({
    super.key,
    required this.imageUrl,
    required this.isLoading,
  });

  static const Widget _placeholder = Center(
    child: Icon(LucideIcons.gift, size: 96, color: AppColors.violet600),
  );

  final Option<String> imageUrl;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => isLoading
      ? const ImageBone()
      : imageUrl.match(
          () => _placeholder,
          (url) => CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            placeholder: (_, _) => const ImageBone(),
            errorWidget: (_, _, _) => _placeholder,
          ),
        );
}
