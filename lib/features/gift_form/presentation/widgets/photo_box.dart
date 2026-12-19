import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/photo_preview.dart';

class PhotoBox extends StatelessWidget {
  const PhotoBox({super.key, required this.photo, required this.existingUrl});

  final Option<Uint8List> photo;
  final Option<String> existingUrl;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    final preview = photo
        .map<ImageProvider>(MemoryImage.new)
        .alt(() => existingUrl.map(CachedNetworkImageProvider.new));
    return preview.match(
      () => CustomPaint(
        painter: const DashedBorderPainter(
          color: AppColors.violet300,
          fill: Colors.transparent,
          radius: AppRadius.card,
        ),
        child: SizedBox(
          height: 128,
          child: Center(
            child: Wrap(
              spacing: AppSpacing.m - 4,
              runSpacing: AppSpacing.s,
              alignment: WrapAlignment.center,
              children: [
                AppButton.outlineAccent(
                  label: t.giftForm.takePhoto,
                  icon: const Some(Icon(LucideIcons.camera, size: 19)),
                  onPressed: Some(() => cubit.pickPhoto(const CameraSource())),
                ),
                AppButton.outlineAccent(
                  label: t.giftForm.gallery,
                  icon: const Some(Icon(LucideIcons.image, size: 19)),
                  onPressed: Some(() => cubit.pickPhoto(const GallerySource())),
                ),
              ],
            ),
          ),
        ),
      ),
      (image) => PhotoPreview(image: image, onRemove: cubit.removePhoto),
    );
  }
}
