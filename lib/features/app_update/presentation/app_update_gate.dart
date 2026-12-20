import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/app_update/domain/entities/update_status.dart';
import 'package:memory_gifts/features/app_update/presentation/cubit/app_update_cubit.dart';
import 'package:memory_gifts/features/app_update/presentation/cubit/app_update_state.dart';
import 'package:memory_gifts/features/app_update/presentation/widgets/update_view.dart';

class AppUpdateGate extends StatelessWidget {
  const AppUpdateGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<AppUpdateCubit, AppUpdateState>(
        listenWhen: (_, current) => current.openFailed,
        listener: (context, _) => showInfo(context, t.appUpdate.openFailed),
        builder: (context, state) {
          final cubit = context.read<AppUpdateCubit>();
          return Stack(
            children: [
              child,
              ...switch (state.status) {
                UpToDate() => const <Widget>[],
                OptionalUpdate(:final release) => [
                  UpdateView(
                    release: release,
                    isRequired: false,
                    onUpdate: cubit.update,
                    onLater: cubit.later,
                  ),
                ],
                RequiredUpdate(:final release) => [
                  UpdateView(
                    release: release,
                    isRequired: true,
                    onUpdate: cubit.update,
                    onLater: cubit.later,
                  ),
                ],
              },
            ],
          );
        },
      );
}
