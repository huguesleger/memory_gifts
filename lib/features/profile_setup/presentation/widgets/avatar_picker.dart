import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/avatar_preview.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/photo_source_sheet.dart';

class AvatarPicker extends StatelessWidget {
  const AvatarPicker({super.key, required this.photo, required this.onPick});

  final Option<Uint8List> photo;
  final ValueChanged<PhotoSource> onPick;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      GestureDetector(
        onTap: () => showPhotoSourceSheet(context, onPick: onPick),
        child: AvatarPreview(photo: photo),
      ),
      TextButton(
        onPressed: () => showPhotoSourceSheet(context, onPick: onPick),
        style: TextButton.styleFrom(
          foregroundColor: AppColors.violet600,
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Text(
          photo.isSome() ? t.profileSetup.changePhoto : t.profileSetup.photo,
        ),
      ),
    ],
  );
}
