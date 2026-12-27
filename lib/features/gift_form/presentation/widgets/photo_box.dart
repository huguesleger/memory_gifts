import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/photo_buttons.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/photo_thumb.dart';

class PhotoBox extends StatelessWidget {
  const PhotoBox({super.key, required this.form});

  final GiftFormReady form;

  void _change(BuildContext context, GiftFormCubit cubit) =>
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        backgroundColor: AppColors.white,
        builder: (sheet) {
          void run(VoidCallback action) {
            Navigator.of(sheet).pop();
            action();
          }

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                0,
                AppSpacing.page,
                20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.m - 4,
                children: [
                  PhotoButtons(
                    onPick: (source) => run(() => cubit.pickPhoto(source)),
                  ),
                  AppButton.outlineDanger(
                    label: t.giftForm.removePhoto,
                    icon: const Some(Icon(LucideIcons.trash2, size: 19)),
                    onPressed: Some(() => run(cubit.removePhoto)),
                  ),
                ],
              ),
            ),
          );
        },
      );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    final hasPhoto = form.photo.isSome() || form.existingImageUrl.isSome();
    return !hasPhoto
        ? PhotoButtons(onPick: cubit.pickPhoto)
        : Container(
            padding: const EdgeInsets.all(AppSpacing.m - 4),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.cardBorder,
              border: Border.all(color: AppColors.violet100, width: 1.5),
            ),
            child: Row(
              spacing: AppSpacing.m,
              children: [
                PhotoThumb(
                  photo: form.photo,
                  existingUrl: form.existingImageUrl,
                ),
                Expanded(
                  child: Text(
                    form.isSitePhoto
                        ? t.giftForm.sitePhoto
                        : t.giftForm.yourPhoto,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: AppColors.ink2,
                    ),
                  ),
                ),
                AppButton.tonal(
                  label: t.giftForm.change,
                  icon: const Some(Icon(LucideIcons.image, size: 19)),
                  isExpanded: false,
                  onPressed: Some(() => _change(context, cubit)),
                ),
              ],
            ),
          );
  }
}
