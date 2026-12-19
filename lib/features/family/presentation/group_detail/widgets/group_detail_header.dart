import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';

class GroupDetailHeader extends StatelessWidget {
  const GroupDetailHeader({super.key, required this.onRename});

  final Option<VoidCallback> onRename;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const BackSquareButton(),
      const Spacer(),
      ...onRename.match(
        () => const <Widget>[],
        (rename) => [
          TextButton(
            onPressed: rename,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.violet600,
              textStyle: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Text(t.family.group.rename),
          ),
        ],
      ),
    ],
  );
}
