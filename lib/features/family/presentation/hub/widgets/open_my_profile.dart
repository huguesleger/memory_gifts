import 'package:flutter/widgets.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/my_profile/presentation/my_profile_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

Future<void> openMyProfile(BuildContext context, {required AppUser user}) =>
    pushPage(context, MyProfilePageRoute(user: user));
