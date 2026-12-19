import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.initial, required this.image});

  static const double _size = 148;

  final String initial;
  final Option<ImageProvider> image;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: _size,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 6),
            boxShadow: [
              BoxShadow(
                color: AppColors.violet600.withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: _size / 2,
            backgroundColor: AppColors.pinkLight,
            foregroundImage: image.toNullable(),
            child: Text(
              initial,
              style: GoogleFonts.outfit(
                fontSize: 60,
                fontWeight: FontWeight.w600,
                color: AppColors.pinkDark,
              ),
            ),
          ),
        ),
        Positioned(
          right: 2,
          bottom: 8,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.violet600,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 3),
            ),
            child: const Icon(
              LucideIcons.camera,
              size: 20,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    ),
  );
}
