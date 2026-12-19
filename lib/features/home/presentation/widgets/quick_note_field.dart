import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';

class QuickNoteField extends StatelessWidget {
  const QuickNoteField({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: ouvrir le formulaire d'ajout (texte, lien ou photo).
    void open() => showInfo(context, t.shell.comingSoon);
    return Material(
      color: AppColors.white,
      borderRadius: AppRadius.cardBorder,
      child: InkWell(
        onTap: open,
        borderRadius: AppRadius.cardBorder,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.m + 2,
            AppSpacing.s,
            AppSpacing.s,
            AppSpacing.s,
          ),
          child: Row(
            children: [
              const Icon(Icons.edit_outlined, color: AppColors.violet600),
              const SizedBox(width: AppSpacing.m - 4),
              Expanded(
                child: Text(
                  t.home.quickNote,
                  style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink2),
                ),
              ),
              _QuickAction(
                icon: Icons.link_rounded,
                tooltip: t.home.addLink,
                onTap: open,
              ),
              _QuickAction(
                icon: Icons.photo_camera_outlined,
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

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: AppSpacing.xs),
    child: IconButton(
      tooltip: tooltip,
      onPressed: onTap,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.violet50,
        fixedSize: const Size.square(44),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.fieldBorder),
      ),
      icon: Icon(icon, color: AppColors.violet600),
    ),
  );
}
