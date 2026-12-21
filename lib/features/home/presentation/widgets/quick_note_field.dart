import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';
import 'package:memory_gifts/features/home/presentation/paste_link/paste_link_sheet.dart';
import 'package:memory_gifts/features/home/presentation/widgets/quick_note_action.dart';

class QuickNoteField extends StatelessWidget {
  const QuickNoteField({super.key});

  @override
  Widget build(BuildContext context) {
    void open() => openGiftForm(context);
    Future<void> pasteLink() => showPasteLinkSheet(context).then(
      (link) => link.match(
        () => Future.value(),
        (value) => context.mounted
            ? openGiftForm(context, sharedLink: readShare(value, const None()))
            : Future.value(),
      ),
    );
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardBorder,
        side: const BorderSide(color: AppColors.violet100, width: 1.5),
      ),
      child: InkWell(
        onTap: open,
        borderRadius: AppRadius.cardBorder,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.m + 2,
            AppSpacing.s + 2,
            AppSpacing.s + 2,
            AppSpacing.s + 2,
          ),
          child: Row(
            children: [
              const Icon(
                LucideIcons.plus,
                size: 28,
                color: AppColors.violet600,
              ),
              const SizedBox(width: AppSpacing.m - 4),
              Expanded(
                child: Text(
                  t.home.quickNote,
                  style: GoogleFonts.inter(
                    fontSize: 17,
                    color: AppColors.ink2.withValues(alpha: 0.75),
                  ),
                ),
              ),
              QuickNoteAction(
                icon: LucideIcons.link,
                tooltip: t.home.addLink,
                onTap: pasteLink,
              ),
              const SizedBox(width: AppSpacing.m - 4),
              QuickNoteAction(
                icon: LucideIcons.camera,
                tooltip: t.home.addPhoto,
                onTap: open,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
