import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_shadow.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';
import 'package:memory_gifts/features/home/presentation/paste_link/paste_link_sheet.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';

class QuickNoteField extends StatelessWidget {
  const QuickNoteField({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> pasteLink() => showPasteLinkSheet(context).then(
      (link) => link.match(
        () => Future.value(),
        (value) => context.mounted
            ? openGiftForm(context, sharedLink: readShare(value, const None()))
            : Future.value(),
      ),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardBorder,
        boxShadow: AppShadow.floating,
      ),
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardBorder,
          side: const BorderSide(color: AppColors.violet100, width: 1.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => openGiftForm(context),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.s + 2),
                    child: Row(
                      children: [
                        const IconSquare(
                          icon: LucideIcons.pencil,
                          background: AppColors.violet100,
                          foreground: AppColors.violet600,
                        ),
                        const SizedBox(width: AppSpacing.m - 4),
                        Expanded(
                          child: Text(
                            t.home.quickNote,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              color: AppColors.ink2.withValues(alpha: 0.75),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const VerticalDivider(
                width: 1,
                thickness: 1.5,
                indent: 14,
                endIndent: 14,
                color: AppColors.violet100,
              ),
              TextButton.icon(
                onPressed: pasteLink,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.violet600,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
                  shape: const RoundedRectangleBorder(),
                  textStyle: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                icon: const Icon(LucideIcons.link, size: 20),
                label: Text(t.home.pasteLinkTitle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
