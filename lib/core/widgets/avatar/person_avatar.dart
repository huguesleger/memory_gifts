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
    required this.colors,
    this.size = 48,
  });

  static const List<(Color, Color)> palette = [
    (AppColors.apricotLight, AppColors.apricotDark),
    (AppColors.pinkLight, AppColors.pinkDark),
    (AppColors.mint, AppColors.mintDark),
    (AppColors.violet100, AppColors.violet700),
  ];

  static (Color, Color) colorsOf(String personId) =>
      palette[personId.codeUnits.fold(
            0,
            (hash, unit) => (hash * 33 + unit) % 1000003,
          ) %
          palette.length];

  final String initial;
  final Option<String> photoUrl;
  final double size;
  final (Color, Color) colors;

  @override
  Widget build(BuildContext context) => Skeleton.replace(
    width: size,
    height: size,
    replacement: Bone.circle(size: size),
    child: CircleAvatar(
      radius: size / 2,
      backgroundColor: colors.$1,
      foregroundImage: photoUrl
          .map<ImageProvider>(CachedNetworkImageProvider.new)
          .toNullable(),
      child: Text(
        initial,
        style: GoogleFonts.outfit(
          fontSize: size * 0.42,
          fontWeight: FontWeight.w600,
          color: colors.$2,
        ),
      ),
    ),
  );
}
