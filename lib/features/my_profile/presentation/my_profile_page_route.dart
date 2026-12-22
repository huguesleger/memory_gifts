import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/my_profile_screen.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class MyProfilePageRoute extends StatelessWidget {
  const MyProfilePageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => MyProfileCubit(
      user: user,
      profileRepository: context.read(),
      imagePicker: context.read(),
    ),
    child: BlocConsumer<MyProfileCubit, MyProfileState>(
      listenWhen: (previous, current) =>
          previous.status.runtimeType != current.status.runtimeType ||
          previous.status != current.status,
      listener: (context, state) => switch (state.status) {
        ProfileSaved() => _close(context),
        InfoSaved() => showSuccess(context, t.myProfile.infoSaved),
        ProfileSaveFailed(:final failure) => showFailure(context, failure),
        ProfileEditing() || ProfileSaving() || InfoSaving() => null,
      },
      builder: (context, state) => MyProfileScreen(
        state: state,
        account: context.read<AuthRepository>().currentUser(),
      ),
    ),
  );

  void _close(BuildContext context) {
    showSuccess(context, t.myProfile.saved);
    Navigator.of(context).pop();
  }
}
