sealed class NotificationPermission {
  const NotificationPermission();
}

final class NotificationGranted extends NotificationPermission {
  const NotificationGranted();
}

final class NotificationDenied extends NotificationPermission {
  const NotificationDenied();
}
