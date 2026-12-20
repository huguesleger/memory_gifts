import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';

sealed class ErrorAction {
  const ErrorAction();
}

class RetryAction extends ErrorAction {
  const RetryAction();
}

class ReconnectAction extends ErrorAction {
  const ReconnectAction();
}

class NoAction extends ErrorAction {
  const NoAction();
}

class ErrorContent {
  const ErrorContent({
    required this.title,
    required this.message,
    required this.action,
  });

  final String title;
  final String message;
  final ErrorAction action;
}

extension FailureErrorContent on Failure {
  ErrorContent get errorContent => switch (this) {
    NetworkFailure() => ErrorContent(
      title: t.common.errorPage.network.title,
      message: t.common.errorPage.network.message,
      action: const RetryAction(),
    ),
    PermissionFailure() => ErrorContent(
      title: t.common.errorPage.permission.title,
      message: t.common.errorPage.permission.message,
      action: const NoAction(),
    ),
    SessionExpiredFailure() => ErrorContent(
      title: t.common.errorPage.session.title,
      message: t.common.errorPage.session.message,
      action: const ReconnectAction(),
    ),
    NotFoundFailure() => ErrorContent(
      title: t.common.errorPage.notFound.title,
      message: t.common.errorPage.notFound.message,
      action: const NoAction(),
    ),
    ServerFailure() ||
    UnexpectedFailure() ||
    ValidationFailure() ||
    AuthFailure() ||
    GiftFailure() => ErrorContent(
      title: t.common.errorPage.generic.title,
      message: t.common.errorPage.generic.message,
      action: const RetryAction(),
    ),
  };
}
