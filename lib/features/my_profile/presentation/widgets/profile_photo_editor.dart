import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/profile_avatar.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';

class ProfilePhotoEditor extends StatelessWidget {
  const ProfilePhotoEditor({
    super.key,
    required this.state,
    required this.onTap,
  });

  final MyProfileState state;
  final VoidCallback onTap;

  String get _initial => state.displayName.trim().isEmpty
      ? '?'
      : String.fromCharCode(state.displayName.trim().runes.first).toUpperCase();

  Option<ImageProvider> get _image => switch (state.photo) {
    NewPhoto(:final bytes) => Some(MemoryImage(bytes)),
    RemovePhoto() => const None(),
    KeepPhoto() => state.currentPhotoUrl.map<ImageProvider>(
      CachedNetworkImageProvider.new,
    ),
  };

  @override
  Widget build(BuildContext context) => Column(
    children: [
      GestureDetector(
        onTap: onTap,
        child: ProfileAvatar(initial: _initial, image: _image),
      ),
      const SizedBox(height: AppSpacing.s),
      TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(foregroundColor: AppColors.violet600),
        child: Text(
          state.hasPhoto ? t.myProfile.changePhoto : t.myProfile.addPhoto,
          style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}
