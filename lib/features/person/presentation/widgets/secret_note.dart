import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/model/person_texts.dart';

class SecretNote extends StatelessWidget {
  const SecretNote({super.key, required this.person, required this.isMe});

  final Person person;
  final bool isMe;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(
        isMe ? LucideIcons.heart : LucideIcons.lock,
        size: 20,
        color: AppColors.violet600,
      ),
      const SizedBox(width: AppSpacing.m - 4),
      Expanded(
        child: Text(
          isMe
              ? t.person.mine
              : t.person.secret(name: firstName(person.displayName)),
          style: GoogleFonts.inter(
            fontSize: 15.5,
            fontWeight: FontWeight.w500,
            color: AppColors.violet600,
          ),
        ),
      ),
    ],
  );
}
