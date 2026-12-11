import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';

String failureMessage(Failure failure) => switch (failure) {
      NetworkFailure() => t.common.error.network,
      ValidationFailure(:final userMessage) => userMessage,
      AuthInvalidCredentialsFailure() => t.common.error.invalidCredentials,
      AuthInvalidEmailFailure() => t.common.error.invalidEmail,
      AuthEmailAlreadyInUseFailure() => t.common.error.emailAlreadyInUse,
      AuthWeakPasswordFailure() => t.common.error.weakPassword,
      AuthTooManyRequestsFailure() => t.common.error.tooManyRequests,
      AuthUserDisabledFailure() => t.common.error.userDisabled,
      AuthAccountExistsWithDifferentCredentialFailure() =>
        t.common.error.otherProvider,
      GiftAlreadyReservedFailure() => t.common.error.alreadyReserved,
      ServerFailure() ||
      PermissionFailure() ||
      SessionExpiredFailure() ||
      NotFoundFailure() ||
      UnexpectedFailure() ||
      AuthCancelledFailure() ||
      AuthProviderFailure() ||
      AuthEmailAlreadyVerifiedFailure() ||
      AuthEmailNotVerifiedFailure() ||
      AuthProfileMissingFailure() ||
      AuthNoEmailFailure() ||
      GiftNotReservedByMeFailure() =>
        t.common.error.generic,
    };
