import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_intro.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/cubit/group_ready_state.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/widgets/group_code_card.dart';

class GroupReadyContent extends StatelessWidget {
  const GroupReadyContent({super.key, required this.uid, required this.state});

  final String uid;
  final GroupReadyState state;

  @override
  Widget build(BuildContext context) => switch (state) {
    GroupReadyLoading() => const Padding(
      padding: EdgeInsets.all(AppSpacing.xl),
      child: Center(child: AppLoader()),
    ),
    GroupReadyFailed(:final failure) => Text(
      failureMessage(failure),
      textAlign: TextAlign.center,
      style: GoogleFonts.inter(fontSize: 15, color: AppColors.error),
    ),
    GroupReadyLoaded(:final group) => Column(
      children: [
        SetupIntro(
          title: group.isAdmin(uid)
              ? t.groupSetup.ready.createdTitle
              : t.groupSetup.ready.joinedTitle,
          subtitle: _subtitle(group),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.l),
        GroupCodeCard(code: group.code),
        const SizedBox(height: AppSpacing.m),
        Text(
          t.groupSetup.ready.note,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(fontSize: 14, color: AppColors.ink2),
        ),
      ],
    ),
  };

  InlineSpan _subtitle(FamilyGroup group) {
    final name = TextSpan(
      text: group.name,
      style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.ink),
    );
    return group.isAdmin(uid)
        ? t.groupSetup.ready.created(name: name)
        : t.groupSetup.ready.joined(name: name);
  }
}
