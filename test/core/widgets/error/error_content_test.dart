import 'package:flutter_test/flutter_test.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/widgets/error/error_content.dart';

void main() {
  test('network and unexpected failures offer a retry', () {
    expect(const NetworkFailure('x').errorContent.action, isA<RetryAction>());
    expect(
      const UnexpectedFailure('x').errorContent.action,
      isA<RetryAction>(),
    );
  });

  test('an expired session offers to reconnect', () {
    expect(
      const SessionExpiredFailure('x').errorContent.action,
      isA<ReconnectAction>(),
    );
  });

  test('missing or forbidden content offers no action', () {
    expect(const NotFoundFailure('x').errorContent.action, isA<NoAction>());
    expect(const PermissionFailure('x').errorContent.action, isA<NoAction>());
  });
}
