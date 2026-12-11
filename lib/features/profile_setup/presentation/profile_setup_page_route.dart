import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_state.dart';
import 'package:memory_gifts/features/profile_setup/presentation/profile_setup_screen.dart';

class ProfileSetupPageRoute extends StatelessWidget {
  const ProfileSetupPageRoute({super.key, required this.authUser});

  final AuthUser authUser;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (context) => ProfileSetupCubit(
          authUser: authUser,
          profileRepository: context.read<ProfileRepository>(),
          imagePicker: context.read<ImagePickerService>(),
        ),
        child: BlocConsumer<ProfileSetupCubit, ProfileSetupState>(
          listenWhen: (_, current) => current.status is ProfileSetupFailed,
          listener: (context, state) => switch (state.status) {
            ProfileSetupFailed(:final failure) => showFailure(context, failure),
            ProfileSetupEditing() || ProfileSetupSubmitting() => null,
          },
          builder: (context, state) => ProfileSetupScreen(state: state),
        ),
      );
}
