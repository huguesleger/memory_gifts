import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class PhotoPreview extends StatelessWidget {
  const PhotoPreview({super.key, required this.bytes, required this.onRemove});

  final Uint8List bytes;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: AppRadius.cardBorder,
    child: Stack(
      children: [
        Image.memory(
          bytes,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned(
          top: AppSpacing.s + 2,
          right: AppSpacing.s + 2,
          child: Tooltip(
            message: t.giftForm.removePhoto,
            child: Material(
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.fieldBorder,
              ),
              child: InkWell(
                borderRadius: AppRadius.fieldBorder,
                onTap: onRemove,
                child: const SizedBox.square(
                  dimension: 40,
                  child: Icon(LucideIcons.x, size: 20, color: AppColors.ink),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
