import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/home/presentation/home_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/widgets/app_bottom_bar.dart';
import 'package:memory_gifts/features/shell/presentation/widgets/groups_placeholder.dart';
import 'package:memory_gifts/features/shell/presentation/widgets/tab_placeholder.dart';

class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key, required this.user, required this.tab});

  final AppUser user;
  final AppTab tab;

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: true,
    body: IndexedStack(
      index: switch (tab) {
        HomeTab() => 0,
        ReservationsTab() => 1,
        WishesTab() => 2,
        GroupsTab() => 3,
      },
      children: [
        HomePageRoute(user: user),
        TabPlaceholder(
          icon: LucideIcons.gift,
          title: t.shell.reservationsTitle,
          message: t.shell.reservationsMessage,
        ),
        TabPlaceholder(
          icon: LucideIcons.heart,
          title: t.shell.wishesTitle,
          message: t.shell.wishesMessage,
        ),
        const GroupsPlaceholder(),
      ],
    ),
    bottomNavigationBar: AppBottomBar(tab: tab),
  );
}
