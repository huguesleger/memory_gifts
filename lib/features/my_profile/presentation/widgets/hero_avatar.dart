import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';

class HeroAvatar extends StatelessWidget {
  const HeroAvatar({super.key, required this.state, required this.onTap});

  static const double _size = 104;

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
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: t.myProfile.photoTitle,
    child: GestureDetector(
      onTap: onTap,
      child: SizedBox.square(
        dimension: _size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.5),
                  width: 3,
                ),
              ),
              child: CircleAvatar(
                radius: _size / 2,
                backgroundColor: PersonAvatar.colorsOf(state.uid).$1,
                foregroundImage: _image.toNullable(),
                child: Text(
                  _initial,
                  style: GoogleFonts.outfit(
                    fontSize: 42,
                    fontWeight: FontWeight.w600,
                    color: PersonAvatar.colorsOf(state.uid).$2,
                  ),
                ),
              ),
            ),
            Positioned(
              right: -2,
              bottom: 2,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.apricot,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.violet600, width: 3),
                ),
                child: const Icon(
                  LucideIcons.camera,
                  size: 16,
                  color: AppColors.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
