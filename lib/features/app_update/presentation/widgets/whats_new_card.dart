import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';
import 'package:memory_gifts/features/app_update/presentation/widgets/release_note_row.dart';

class WhatsNewCard extends StatelessWidget {
  const WhatsNewCard({super.key, required this.notes});

  final List<ReleaseNote> notes;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: AppRadius.cardBorder,
      border: Border.all(color: AppColors.violet100, width: 1.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.appUpdate.whatsNew,
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.ink2.withValues(alpha: 0.75),
          ),
        ),
        for (final note in notes) ...[
          const SizedBox(height: AppSpacing.s + 4),
          ReleaseNoteRow(note: note),
        ],
      ],
    ),
  );
}
