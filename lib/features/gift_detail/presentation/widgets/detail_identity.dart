import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';

class DetailIdentity extends StatelessWidget {
  const DetailIdentity({super.key, required this.view});

  final GiftDetailView view;

  @override
  Widget build(BuildContext context) {
    final name = view.recipientName.trim();
    return Row(
      spacing: AppSpacing.m - 4,
      children: [
        PersonAvatar(
          initial: name.isEmpty ? '?' : name.characters.first.toUpperCase(),
          photoUrl: view.recipientPhoto,
          size: 34,
          background: AppColors.mint,
          foreground: AppColors.mintDark,
        ),
        Flexible(
          child: Text.rich(
            TextSpan(
              text: recipientLabel(view),
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
              children: occasionLine(view).match(
                () => const <InlineSpan>[],
                (line) => [
                  TextSpan(
                    text: '   $line',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.ink2,
                    ),
                  ),
                ],
              ),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
