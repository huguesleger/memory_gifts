import 'package:memory_gifts/features/app_update/domain/entities/update_status.dart';

class AppUpdateState {
  const AppUpdateState({
    this.status = const UpToDate(),
    this.openFailed = false,
  });

  final UpdateStatus status;
  final bool openFailed;
}
