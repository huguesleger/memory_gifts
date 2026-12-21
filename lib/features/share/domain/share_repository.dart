import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/share/domain/shared_text.dart';

abstract class ShareRepository {
  Task<Option<SharedText>> takeSharedText();

  Stream<Unit> get shareReceived;
}
