import 'package:cloud_functions/cloud_functions.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';

class CloudFunction {
  static const String region = 'europe-west9';

  static TaskEither<Failure, Map<String, dynamic>> call(
    String name,
    Map<String, dynamic> data,
  ) =>
      TaskEither.tryCatch(
        () async => Map<String, dynamic>.from(
          (await FirebaseFunctions.instanceFor(region: region)
                  .httpsCallable(name)
                  .call(data))
              .data as Map,
        ),
        (error, _) => switch (error) {
          FirebaseFunctionsException(
            code: 'failed-precondition',
            :final message,
          ) =>
            ValidationFailure(
              Option.fromNullable(message).getOrElse(() => 'Erreur serveur'),
            ),
          Object() => mapError(error),
        },
      );
}
