import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/family/presentation/child_form/child_form_screen.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class ChildFormPageRoute extends StatelessWidget {
  const ChildFormPageRoute({
    super.key,
    required this.user,
    required this.editing,
  });

  final AppUser user;
  final Option<ChildProfile> editing;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => ChildFormCubit(
      uid: user.uid,
      groupIds: user.groupIds,
      editing: editing,
      childRepository: context.read(),
      peopleRepository: context.read(),
      imagePicker: context.read(),
    )..start(),
    child: BlocConsumer<ChildFormCubit, ChildFormState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) => switch (state.status) {
        ChildFormFailed(:final failure) => showFailure(context, failure),
        ChildFormSaved(:final name) => _close(context, state, name),
        ChildFormDeleted(:final name) => _deleted(context, name),
        ChildFormEditing() || ChildFormSaving() || ChildFormDeleting() => null,
      },
      builder: (context, state) => ChildFormScreen(state: state, uid: user.uid),
    ),
  );

  void _deleted(BuildContext context, String name) {
    showSuccess(context, t.family.child.deleted(name: name));
    Navigator.of(context).pop();
  }

  void _close(BuildContext context, ChildFormState state, String name) {
    showSuccess(
      context,
      state.isEditing ? t.family.child.saved : t.family.child.added(name: name),
    );
    Navigator.of(context).pop();
  }
}
