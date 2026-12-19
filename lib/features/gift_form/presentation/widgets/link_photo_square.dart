import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/remove_badge.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/photo_source_sheet.dart';

class LinkPhotoSquare extends StatelessWidget {
  const LinkPhotoSquare({super.key, required this.form});

  static const double size = 136;

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    final placeholder = Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardBorder,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.violet100, AppColors.violet50],
        ),
      ),
      child: const Icon(
        LucideIcons.image,
        size: 30,
        color: AppColors.violet300,
      ),
    );
    return SizedBox.square(
      dimension: size,
      child: form.preview.isLoading
          ? placeholder
          : form.photo.match(
              () => Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: AppRadius.cardBorder,
                  onTap: () =>
                      showPhotoSourceSheet(context, onPick: cubit.pickPhoto),
                  child: CustomPaint(
                    painter: const DashedBorderPainter(
                      color: AppColors.violet300,
                      fill: Colors.transparent,
                      radius: AppRadius.card,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          LucideIcons.camera,
                          color: AppColors.violet600,
                        ),
                        const SizedBox(height: AppSpacing.s),
                        Text(
                          t.giftForm.photo,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.violet700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              (bytes) => Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: AppRadius.cardBorder,
                      child: ColoredBox(
                        color: AppColors.white,
                        child: Image.memory(bytes, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                  Positioned(
                    top: -10,
                    right: -10,
                    child: RemoveBadge(onTap: cubit.removePhoto),
                  ),
                ],
              ),
            ),
    );
  }
}
