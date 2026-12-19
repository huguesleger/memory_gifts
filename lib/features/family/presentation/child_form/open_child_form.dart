import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/family/presentation/child_form/child_form_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

Future<void> openChildForm(
  BuildContext context, {
  required AppUser user,
  required Option<ChildProfile> editing,
}) => pushPage(context, ChildFormPageRoute(user: user, editing: editing));
