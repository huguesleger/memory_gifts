import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/cubit/group_ready_state.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:share_plus/share_plus.dart';

class GroupReadyActions extends StatelessWidget {
  const GroupReadyActions({super.key, required this.state});

  final GroupReadyState state;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AppButton.primary(
        label: t.groupSetup.ready.share,
        icon: const Some(Icon(LucideIcons.share, size: 22)),
        onPressed: switch (state) {
          GroupReadyLoaded(:final group) => Some(() => _share(group)),
          GroupReadyLoading() || GroupReadyFailed() => const None(),
        },
      ),
      const SizedBox(height: AppSpacing.m),
      AppButton.tonal(
        label: t.groupSetup.ready.done,
        onPressed: Some(context.read<SessionCubit>().finishGroupSetup),
      ),
    ],
  );

  Future<ShareResult> _share(FamilyGroup group) => SharePlus.instance.share(
    ShareParams(
      text: t.groupSetup.ready.shareMessage(name: group.name, code: group.code),
    ),
  );
}
