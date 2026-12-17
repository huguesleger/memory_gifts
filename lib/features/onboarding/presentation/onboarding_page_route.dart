import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:memory_gifts/features/onboarding/presentation/onboarding_screen.dart';

class OnboardingPageRoute extends StatelessWidget {
  const OnboardingPageRoute({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => OnboardingCubit(
      onboardingRepository: context.read<OnboardingRepository>(),
    ),
    child: const OnboardingScreen(),
  );
}
