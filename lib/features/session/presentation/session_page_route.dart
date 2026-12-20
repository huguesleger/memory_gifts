import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/group_setup/presentation/choice/group_choice_page_route.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/group_ready_page_route.dart';
import 'package:memory_gifts/features/profile_setup/presentation/profile_setup_page_route.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';
import 'package:memory_gifts/core/widgets/error/error_page.dart';
import 'package:memory_gifts/features/session/presentation/widgets/splash_screen.dart';
import 'package:memory_gifts/features/shell/presentation/shell_page_route.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/notifications_setup_page_route.dart';
import 'package:memory_gifts/features/onboarding/presentation/onboarding_page_route.dart';
import 'package:memory_gifts/features/welcome/presentation/welcome_page_route.dart';

class SessionPageRoute extends StatelessWidget {
  const SessionPageRoute({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<SessionCubit, SessionState>(
        listenWhen: (previous, current) =>
            previous.runtimeType != current.runtimeType,
        listener: (_, _) => popToRoot(),
        builder: (context, state) => switch (state) {
          SessionLoading() => const SplashScreen(),
          SessionNeedsOnboarding() => const OnboardingPageRoute(),
          SessionSignedOut() => const WelcomePageRoute(),
          SessionNeedsProfile(:final authUser) => ProfileSetupPageRoute(
            authUser: authUser,
          ),
          SessionNeedsGroup() => const GroupChoicePageRoute(),
          SessionGroupJoined(:final user) => GroupReadyPageRoute(user: user),
          SessionNeedsNotifications(:final user) => NotificationsSetupPageRoute(
            user: user,
          ),
          SessionReady(:final user) => ShellPageRoute(user: user),
          SessionFailed(:final failure) => ErrorPage(
            failure: failure,
            onRetry: context.read<SessionCubit>().retry,
          ),
        },
      );
}
