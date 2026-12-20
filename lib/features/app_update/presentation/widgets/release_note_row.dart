import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';
import 'package:memory_gifts/features/app_update/presentation/widgets/note_style.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';

class ReleaseNoteRow extends StatelessWidget {
  const ReleaseNoteRow({super.key, required this.note});

  final ReleaseNote note;

  @override
  Widget build(BuildContext context) {
    final (icon, background, foreground) = noteStyle(note.icon);
    return Row(
      children: [
        IconSquare(icon: icon, background: background, foreground: foreground),
        const SizedBox(width: AppSpacing.m),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(note.title, style: AppTypo.itemTitle.copyWith(fontSize: 16)),
              if (note.subtitle.isNotEmpty)
                Text(note.subtitle, style: AppTypo.body.copyWith(fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }
}
