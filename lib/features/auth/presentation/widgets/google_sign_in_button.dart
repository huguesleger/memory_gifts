import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({
    super.key,
    required this.label,
    required this.enabled,
  });

  final String label;
  final bool enabled;

  @override
  Widget build(BuildContext context) => AppButton.outline(
    label: label,
    icon: Some(SvgPicture.asset('assets/icons/google_g.svg', width: 22)),
    onPressed: enabled
        ? Some(context.read<AuthCubit>().signInWithGoogle)
        : const None(),
  );
}
