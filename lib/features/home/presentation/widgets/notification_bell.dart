import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_cubit.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_state.dart';
import 'package:memory_gifts/features/notification_center/presentation/notification_center_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class NotificationBell extends StatelessWidget {
  const NotificationBell({
    super.key,
    required this.user,
    this.isOnColor = false,
  });

  final AppUser user;
  final bool isOnColor;

  @override
  Widget build(BuildContext context) => BlocBuilder<InboxCubit, InboxState>(
    builder: (context, state) => SquareIconButton(
      icon: LucideIcons.bell,
      tooltip: t.home.notifications,
      showBadge: state.unreadCount > 0,
      background: isOnColor
          ? AppColors.white.withValues(alpha: 0.16)
          : AppColors.white,
      foreground: isOnColor ? AppColors.white : AppColors.ink,
      border: isOnColor ? Colors.transparent : AppColors.violet100,
      onTap: () => pushPage(
        context,
        NotificationCenterPageRoute(
          user: user,
          cubit: context.read<InboxCubit>(),
        ),
      ),
    ),
  );
}
