import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, required this.enabled});

  final bool enabled;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(56),
      foregroundColor: AppColors.ink,
      backgroundColor: AppColors.white,
      textStyle: AppTypo.button,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
      shape: const StadiumBorder(),
    ),
    onPressed: enabled ? context.read<AuthCubit>().signInWithGoogle : null,
    icon: SvgPicture.asset('assets/icons/google_g.svg', width: 20),
    label: Text(t.auth.google),
  );
}
