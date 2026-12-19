import 'dart:async';

import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/share/domain/share_repository.dart';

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
  Task<Option<String>> takeSharedText() => Task(
    () => _channel
        .invokeMethod<String>('takeSharedText')
        .then<Option<String>>(Option.fromNullable)
        .catchError((Object _) => Option<String>.none()),
  );

  @override
  Stream<Unit> get shareReceived => _received.stream;
}
