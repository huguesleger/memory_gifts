import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, required this.enabled});

  final bool enabled;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          const SizedBox(height: AppSpacing.m),
          Text(t.auth.or),
          const SizedBox(height: AppSpacing.m),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                backgroundColor: AppColors.white,
                side: const BorderSide(color: AppColors.violet100),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: const StadiumBorder(),
              ),
              onPressed:
                  enabled ? context.read<AuthCubit>().signInWithGoogle : null,
              icon: const Icon(Icons.g_mobiledata_rounded, size: 30),
              label: Text(t.auth.google),
            ),
          ),
        ],
      );
}
