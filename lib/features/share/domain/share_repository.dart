import 'package:fpdart/fpdart.dart';

abstract class ShareRepository {
  Task<Option<String>> takeSharedText();

  Stream<Unit> get shareReceived;
}
