import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';

class BackSquareButton extends StatelessWidget {
  const BackSquareButton({super.key});

  @override
  Widget build(BuildContext context) => SquareIconButton(
    icon: LucideIcons.chevronLeft,
    tooltip: t.common.back,
    onTap: () => Navigator.of(context).maybePop(),
  );
}
