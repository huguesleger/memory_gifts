import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class MemberStack extends StatelessWidget {
  const MemberStack({super.key, required this.members, required this.count});

  static const int _visible = 4;
  static const double _size = 38;
  static const double _step = 26;

  final List<Person> members;
  final int count;

  @override
  Widget build(BuildContext context) {
    final shown = members.take(_visible).toList();
    final extra = count - shown.length;
    final slots = shown.length + (extra > 0 ? 1 : 0);
    return SizedBox(
      width: slots == 0 ? 0 : _step * (slots - 1) + _size,
      height: _size,
      child: Stack(
        children: [
          for (final (index, person) in shown.indexed)
            Positioned(
              left: index * _step,
              child: _ring(
                PersonAvatar(
                  initial: person.initial,
                  photoUrl: person.photoUrl,
                  size: _size - 4,
                  background: PersonAvatar.palette[index % 4].$1,
                  foreground: PersonAvatar.palette[index % 4].$2,
                ),
              ),
            ),
          if (extra > 0)
            Positioned(
              left: shown.length * _step,
              child: _ring(
                CircleAvatar(
                  radius: (_size - 4) / 2,
                  backgroundColor: AppColors.violet100,
                  child: Text(
                    '+$extra',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.violet700,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _ring(Widget child) => Container(
    padding: const EdgeInsets.all(2),
    decoration: const BoxDecoration(
      color: AppColors.white,
      shape: BoxShape.circle,
    ),
    child: child,
  );
}
