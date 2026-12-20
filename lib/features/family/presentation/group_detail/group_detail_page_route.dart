import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader_page.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_cubit.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/group_detail_screen.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/group_detail_message.dart';

class GroupDetailPageRoute extends StatelessWidget {
  const GroupDetailPageRoute({
    super.key,
    required this.groupId,
    required this.uid,
  });

  final String groupId;
  final String uid;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => GroupDetailCubit(
      groupId: groupId,
      uid: uid,
      groupRepository: context.read(),
      peopleRepository: context.read(),
    )..start(),
    child: BlocConsumer<GroupDetailCubit, GroupDetailState>(
      listener: (context, state) => switch (state) {
        GroupDetailLoaded(:final feedback) => feedback.map(
          (value) => switch (value) {
            GroupActionFailed(:final failure) => showFailure(context, failure),
            GroupRenamed() => showSuccess(context, t.family.group.renamed),
            CodeRegenerated() => showSuccess(
              context,
              t.family.group.regenerated,
            ),
            MemberPromoted(:final name) => showSuccess(
              context,
              t.family.group.promoted(name: name),
            ),
            MemberRemoved(:final name) => showSuccess(
              context,
              t.family.group.removed(name: name),
            ),
          },
        ),
        GroupDetailGone(hasLeft: true) => _leave(context),
        GroupDetailGone() ||
        GroupDetailLoading() ||
        GroupDetailFailed() => null,
      },
      builder: (context, state) => switch (state) {
        GroupDetailLoaded() => GroupDetailScreen(state: state, uid: uid),
        GroupDetailLoading() => const AppLoaderPage(),
        GroupDetailGone() ||
        GroupDetailFailed() => GroupDetailMessage(message: t.family.group.gone),
      },
    ),
  );

  void _leave(BuildContext context) {
    showSuccess(context, t.family.group.left);
    Navigator.of(context).pop();
  }
}
