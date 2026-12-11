import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/photo_source_sheet.dart';

class AvatarPicker extends StatelessWidget {
  const AvatarPicker({super.key, required this.photo});

  final Option<Uint8List> photo;

  @override
  Widget build(BuildContext context) => Center(
        child: GestureDetector(
          onTap: () => showPhotoSourceSheet(context),
          child: Column(
            children: [
              CircleAvatar(
                radius: 52,
                backgroundColor: AppColors.violet100,
                foregroundImage: photo
                    .map<ImageProvider>(MemoryImage.new)
                    .toNullable(),
                child: const Icon(
                  Icons.add_a_photo_outlined,
                  color: AppColors.violet600,
                  size: 32,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.profileSetup.photo,
                style: AppTypo.body.copyWith(color: AppColors.violet700),
              ),
            ],
          ),
        ),
      );
}
