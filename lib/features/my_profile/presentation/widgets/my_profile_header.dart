import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';

class MyProfileHeader extends StatelessWidget {
  const MyProfileHeader({super.key});

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      const Align(alignment: Alignment.centerLeft, child: BackSquareButton()),
      Text(
        t.myProfile.title,
        style: AppTypo.sectionTitle.copyWith(fontSize: 22),
      ),
    ],
  );
}
