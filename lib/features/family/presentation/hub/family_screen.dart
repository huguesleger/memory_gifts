import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/family/presentation/hub/cubit/family_cubit.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/family_body.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/family_header.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({
    super.key,
    required this.user,
    required this.overview,
    this.isLoading = false,
  });

  static const double _bottomBarSpace = 120;

  final AppUser user;
  final FamilyOverview overview;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: ColoredBox(
      color: AppColors.violet50,
      child: RefreshIndicator(
        onRefresh: context.read<FamilyCubit>().refreshPeople,
        child: ListView(
          padding: const EdgeInsets.only(bottom: _bottomBarSpace),
          children: [
            FamilyHeader(user: user),
            FamilyBody(user: user, overview: overview, isLoading: isLoading),
          ],
        ),
      ),
    ),
  );
}
