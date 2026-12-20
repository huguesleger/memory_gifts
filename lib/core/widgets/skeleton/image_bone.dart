import 'package:flutter/material.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ImageBone extends StatelessWidget {
  const ImageBone({super.key});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, constraints) => AppSkeletonizer(
      enabled: true,
      child: Bone(width: constraints.maxWidth, height: constraints.maxHeight),
    ),
  );
}
