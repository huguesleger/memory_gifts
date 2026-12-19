import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/sheet_option_row.dart';

Future<void> showPhotoOptionsSheet(
  BuildContext context, {
  required bool canRemove,
  required ValueChanged<PhotoSource> onPick,
  required VoidCallback onRemove,
}) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  backgroundColor: AppColors.white,
  builder: (sheetContext) {
    void then(VoidCallback action) {
      Navigator.of(sheetContext).pop();
      action();
    }

    const divider = Divider(height: 1, color: AppColors.violet100);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, AppSpacing.m),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.myProfile.photoTitle,
              style: AppTypo.sectionTitle.copyWith(fontSize: 24),
            ),
            const SizedBox(height: AppSpacing.m),
            SheetOptionRow(
              icon: LucideIcons.camera,
              label: t.myProfile.takePhoto,
              onTap: () => then(() => onPick(const CameraSource())),
            ),
            divider,
            SheetOptionRow(
              icon: LucideIcons.image,
              label: t.myProfile.gallery,
              onTap: () => then(() => onPick(const GallerySource())),
            ),
            if (canRemove) ...[
              divider,
              SheetOptionRow(
                icon: LucideIcons.trash2,
                label: t.myProfile.removePhoto,
                isDanger: true,
                onTap: () => then(onRemove),
              ),
            ],
          ],
        ),
      ),
    );
  },
);
