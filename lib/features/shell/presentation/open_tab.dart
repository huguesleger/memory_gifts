import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

final appShellKey = GlobalKey();

Unit openTab(AppTab tab) {
  popToRoot();
  Option.fromNullable(
    appShellKey.currentContext,
  ).map((context) => context.read<ShellCubit>().select(tab));
  return unit;
}
