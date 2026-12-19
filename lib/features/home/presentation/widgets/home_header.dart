import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.user});

  static const int _eveningHour = 18;

  final AppUser user;

  String get _firstName => user.displayName.trim().split(' ').first;

  String get _greeting => _firstName.isEmpty
      ? t.home.greetingAnonymous
      : DateTime.now().hour >= _eveningHour
      ? t.home.greetingEvening(name: _firstName)
      : t.home.greetingMorning(name: _firstName);

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_greeting, style: AppTypo.displayTitle.copyWith(fontSize: 26)),
            const SizedBox(height: AppSpacing.xs),
            Text(t.home.subtitle, style: AppTypo.body.copyWith(fontSize: 15)),
          ],
        ),
      ),
      IconButton(
        tooltip: t.home.notifications,
        // TODO: ouvrir le centre de notifications (hors V1).
        onPressed: () => showInfo(context, t.shell.comingSoon),
        style: IconButton.styleFrom(
          backgroundColor: AppColors.white,
          fixedSize: const Size.square(48),
        ),
        icon: const Icon(
          Icons.notifications_none_rounded,
          color: AppColors.ink,
        ),
      ),
      const SizedBox(width: AppSpacing.s),
      Semantics(
        button: true,
        label: t.home.profile,
        child: GestureDetector(
          onTap: () => context.read<ShellCubit>().select(const GroupsTab()),
          child: PersonAvatar(
            initial: _firstName.isEmpty ? '?' : _firstName[0].toUpperCase(),
            photoUrl: user.photoUrl,
            background: AppColors.violet600,
            foreground: AppColors.white,
          ),
        ),
      ),
    ],
  );
}
