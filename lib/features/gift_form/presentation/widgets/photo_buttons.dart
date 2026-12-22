import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';

class PhotoButtons extends StatelessWidget {
  const PhotoButtons({super.key, required this.onPick});

  final ValueChanged<PhotoSource> onPick;

  Widget _button(IconData icon, String label, PhotoSource source) => Expanded(
    child: CustomPaint(
      painter: const DashedBorderPainter(
        color: AppColors.violet300,
        fill: Colors.transparent,
        radius: AppRadius.field,
      ),
      child: InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: () => onPick(source),
        child: SizedBox(
          height: 58,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
              child: Row(
                spacing: AppSpacing.s + 2,
                children: [
                  Icon(icon, size: 20, color: AppColors.violet600),
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.violet600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.m - 4,
    children: [
      _button(LucideIcons.camera, t.giftForm.takePhoto, const CameraSource()),
      _button(LucideIcons.image, t.giftForm.gallery, const GallerySource()),
    ],
  );
}
