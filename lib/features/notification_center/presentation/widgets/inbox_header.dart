import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/notification_settings_page_route.dart';

class InboxHeader extends StatelessWidget {
  const InboxHeader({super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const BackSquareButton(),
      SquareIconButton(
        icon: LucideIcons.settings,
        tooltip: t.notificationCenter.settings,
        onTap: () => pushPage(context, const NotificationSettingsPageRoute()),
      ),
    ],
  );
}
