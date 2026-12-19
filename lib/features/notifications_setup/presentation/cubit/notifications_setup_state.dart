sealed class NotificationsSetupState {
  const NotificationsSetupState();
}

class NotificationsSetupIdle extends NotificationsSetupState {
  const NotificationsSetupIdle();
}

class NotificationsSetupRequesting extends NotificationsSetupState {
  const NotificationsSetupRequesting();
}

class NotificationsSetupDone extends NotificationsSetupState {
  const NotificationsSetupDone();
}
