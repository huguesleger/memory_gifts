import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/home/presentation/widgets/home_greeting.dart';
import 'package:memory_gifts/features/home/presentation/widgets/notification_bell.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.user});

  final AppUser user;

  String get _initial => user.displayName.trim().isEmpty
      ? '?'
      : String.fromCharCode(user.displayName.trim().runes.first).toUpperCase();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: HomeGreeting(user: user)),
      const SizedBox(width: AppSpacing.s),
      NotificationBell(user: user),
      const SizedBox(width: AppSpacing.m - 4),
      Semantics(
        button: true,
        label: t.home.profile,
        child: GestureDetector(
          onTap: () => context.read<ShellCubit>().select(const GroupsTab()),
          child: PersonAvatar(
            initial: _initial,
            photoUrl: user.photoUrl,
            size: 52,
            background: AppColors.pinkLight,
            foreground: AppColors.pinkDark,
          ),
        ),
      ),
    ],
  );
}
