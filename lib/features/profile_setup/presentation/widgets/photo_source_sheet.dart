import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';

Future<void> showPhotoSourceSheet(BuildContext context) {
  final cubit = context.read<ProfileSetupCubit>();
  void pick(BuildContext sheetContext, PhotoSource source) {
    Navigator.of(sheetContext).pop();
    cubit.pickPhoto(source);
  }

  return showModalBottomSheet<void>(
    context: context,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(LucideIcons.camera),
            title: Text(t.profileSetup.camera),
            onTap: () => pick(sheetContext, const CameraSource()),
          ),
          ListTile(
            leading: const Icon(LucideIcons.images),
            title: Text(t.profileSetup.gallery),
            onTap: () => pick(sheetContext, const GallerySource()),
          ),
        ],
      ),
    ),
  );
}
