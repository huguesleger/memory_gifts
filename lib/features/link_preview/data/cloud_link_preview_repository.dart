import 'dart:convert';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/firebase/cloud_function.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/link_preview.dart';
import 'package:memory_gifts/features/link_preview/domain/repository/link_preview_repository.dart';

class CloudLinkPreviewRepository extends LinkPreviewRepository {
  static const Duration _timeout = Duration(seconds: 10);

  @override
  TaskEither<Failure, LinkPreview> preview(String url) =>
      TaskEither<Failure, Map<String, dynamic>>(
        () => CloudFunction.call('previewLink', {'url': url}).run().timeout(
          _timeout,
          onTimeout: () =>
              const Left(NetworkFailure('Aperçu trop long à charger')),
        ),
      ).map(
        (json) => LinkPreview(
          url: json['url'] is String ? json['url'] as String : url,
          title: _string(json['title']),
          price: Option.fromNullable(
            json['price'],
          ).flatMap((v) => v is num ? Some(v.toDouble()) : const None()),
          image: _string(
            json['image'],
          ).flatMap((encoded) => Option.tryCatch(() => base64Decode(encoded))),
        ),
      );
}

Option<String> _string(Object? value) =>
    value is String && value.trim().isNotEmpty ? Some(value) : const None();
