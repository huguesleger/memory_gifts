import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/info_card.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({super.key, required this.note});

  final String note;

  @override
  Widget build(BuildContext context) => InfoCard(
    icon: LucideIcons.notepadText,
    iconBackground: AppColors.apricotLight,
    iconColor: AppColors.apricotDark,
    child: Text(
      '« $note »',
      style: GoogleFonts.inter(
        fontSize: 16.5,
        height: 1.4,
        color: AppColors.ink,
      ),
    ),
  );
}
