import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PersonAvatar extends StatelessWidget {
  const PersonAvatar({
    super.key,
    required this.initial,
    required this.photoUrl,
    this.size = 48,
    this.background = AppColors.violet100,
    this.foreground = AppColors.violet700,
  });

  static const List<(Color, Color)> palette = [
    (AppColors.apricotLight, AppColors.apricotDark),
    (AppColors.pinkLight, AppColors.pinkDark),
    (AppColors.mint, AppColors.mintDark),
    (AppColors.violet100, AppColors.violet700),
  ];

  final String initial;
  final Option<String> photoUrl;
  final double size;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Skeleton.replace(
    width: size,
    height: size,
    replacement: Bone.circle(size: size),
    child: CircleAvatar(
      radius: size / 2,
      backgroundColor: background,
      foregroundImage: photoUrl
          .map<ImageProvider>(CachedNetworkImageProvider.new)
          .toNullable(),
      child: Text(
        initial,
        style: GoogleFonts.outfit(
          fontSize: size * 0.42,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
    ),
  );
}
