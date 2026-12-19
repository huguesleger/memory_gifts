import 'package:memory_gifts/core/failures/failure.dart';

sealed class FormSubmission {
  const FormSubmission();
}

final class Editing extends FormSubmission {
  const Editing();
}

final class Saving extends FormSubmission {
  const Saving();
}

final class Saved extends FormSubmission {
  const Saved();
}

final class SaveFailed extends FormSubmission {
  const SaveFailed(this.failure);

  final Failure failure;
}
