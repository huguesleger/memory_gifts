import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SkeletonEffect {
  static const minimumDuration = Duration(milliseconds: 400);

  static const shimmer = ShimmerEffect(
    baseColor: AppColors.violet100,
    highlightColor: AppColors.violet50,
    duration: Duration(milliseconds: 900),
  );
}
