import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/photo_source_sheet.dart';

class ChildPhotoPicker extends StatelessWidget {
  const ChildPhotoPicker({super.key, required this.state});

  static const double _size = 112;

  final ChildFormState state;

  @override
  Widget build(BuildContext context) {
    final image = state.photo.match<Option<ImageProvider>>(
      () => state.existingPhotoUrl.map(NetworkImage.new),
      (bytes) => Some(MemoryImage(bytes)),
    );
    void pick() => showPhotoSourceSheet(
      context,
      onPick: context.read<ChildFormCubit>().pickPhoto,
    );
    return Column(
      children: [
        GestureDetector(
          onTap: pick,
          child: SizedBox.square(
            dimension: _size,
            child: image.match(
              () => const CustomPaint(
                painter: DashedBorderPainter(
                  color: AppColors.violet300,
                  fill: AppColors.violet100,
                  radius: _size / 2,
                  strokeWidth: 2.5,
                  dash: 8,
                  gap: 6,
                ),
                child: Icon(
                  LucideIcons.camera,
                  size: 36,
                  color: AppColors.violet600,
                ),
              ),
              (provider) => CircleAvatar(backgroundImage: provider),
            ),
          ),
        ),
        TextButton(
          onPressed: pick,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.violet600,
            textStyle: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          child: Text(
            image.isSome()
                ? t.family.child.changePhoto
                : t.family.child.addPhoto,
          ),
        ),
      ],
    );
  }
}
