import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';

class SplashRemover extends StatelessWidget {
  const SplashRemover({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocListener<SessionCubit, SessionState>(
        listenWhen: (_, current) => current is! SessionLoading,
        listener: (_, _) => FlutterNativeSplash.remove(),
        child: child,
      );
}
