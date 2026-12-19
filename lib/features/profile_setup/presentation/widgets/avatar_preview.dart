import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';

class AvatarPreview extends StatelessWidget {
  const AvatarPreview({super.key, required this.photo});

  static const double _size = 120;

  final Option<Uint8List> photo;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: _size,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: photo.match(
            () => const CustomPaint(
              painter: DashedBorderPainter(
                color: AppColors.violet300,
                fill: AppColors.violet100,
                radius: _size / 2,
                strokeWidth: 3,
                dash: 9,
                gap: 7,
              ),
              child: Icon(
                LucideIcons.user,
                size: 64,
                color: AppColors.violet300,
              ),
            ),
            (bytes) => CircleAvatar(backgroundImage: MemoryImage(bytes)),
          ),
        ),
        Positioned(
          right: -4,
          bottom: 0,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.violet600,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.violet50, width: 3),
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
