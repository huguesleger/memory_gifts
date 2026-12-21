import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/share/domain/share_repository.dart';
import 'package:memory_gifts/features/share/domain/shared_text.dart';

class PlatformShareRepository extends ShareRepository {
  PlatformShareRepository() {
    _channel.setMethodCallHandler(
      (call) async => call.method == 'shareReceived'
          ? _received.add(unit)
          : throw MissingPluginException(call.method),
    );
  }

  static const MethodChannel _channel = MethodChannel(
    'fr.app.memorygifts/share',
  );

  final StreamController<Unit> _received = StreamController.broadcast();

  @override
  Task<Option<SharedText>> takeSharedText() => Task(
    () => _channel
        .invokeMapMethod<String, String>('takeSharedText')
        .then(
          (share) => Option.fromNullable(share).flatMap(
            (values) => Option.fromNullable(values['text']).map(
              (text) => SharedText(
                text: text,
                subject: Option.fromNullable(values['subject']),
              ),
            ),
          ),
        )
        .catchError((Object _) => Option<SharedText>.none()),
  );

  @override
  Stream<Unit> get shareReceived => _received.stream;
}
